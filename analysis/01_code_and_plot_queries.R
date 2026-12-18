# =============================================================================
# 01_code_and_plot_queries.R
# Proyecto: Dengue vaccine information needs, U.S. vs Argentina
# Autora: Marina L. Fernández
#
# Qué hace este script:
#   1. Lee las consultas descargadas de Google Trends.
#   2. Les asigna un código automático con reglas de palabras clave (borrador).
#   3. Usa tu código manual cuando lo completaste (tu validación manda).
#   4. Resume cuántas consultas y cuánto interés hay en cada código.
#   5. Guarda la tabla codificada y un gráfico.
#

# =============================================================================

# --- 0. Paquetes ---------------------------------------------------------------
# Si no los tenés: install.packages(c("dplyr", "readr", "stringr", "ggplot2"))
library(dplyr)    # manipular tablas
library(readr)    # leer y guardar CSV
library(stringr)  # buscar palabras dentro del texto
library(ggplot2)  # gráficos

# Buscar la carpeta del proyecto: sube carpeta por carpeta hasta
setwd("C:/Users/marin/Documents/Consultoria/Dengue US vs Argentina")

# encontrar "codebook.md". Así funciona aunque R esté en una subcarpeta.
while (!file.exists("codebook.md")) {
  if (dirname(getwd()) == getwd()) stop("No encuentro codebook.md: usá setwd() con la carpeta del proyecto.")
  setwd("..")
}
cat("Carpeta del proyecto:", getwd(), "\n")

dir.create("figures", showWarnings = FALSE)


# --- 1. Leer los datos ---------------------------------------------------------
# Cada fila es una consulta; "search interest" va de 0 a 100 (relativo).
queries <- read_csv("data/raw/vacuna_dengue/top_queries_US_5y_2026-12-18.csv",
                    show_col_types = FALSE) |>
  rename(search_interest = `search interest`,
         change          = `increase percent`) |>
  mutate(audience = "Spanish (US)",
         query    = str_to_lower(query))

print(queries)   # mirá la tabla antes de seguir


# --- 2. Codificación automática (borrador) ------------------------------------
# case_when() revisa las reglas EN ORDEN y se queda con la primera que coincide.
# Por eso las reglas más específicas van primero (LOCATION antes que GENERIC).
# Las expresiones entre comillas son patrones: "hay|existe" = "hay" O "existe".
code_query <- function(q) {
  case_when(
    str_detect(q, "mpox|pneumococcal|\\bapi\\b|\\bpdf\\b")                        ~ "NOISE",
    str_detect(q, "argentina|caba|brasil|brazil|peru|colombia|florida") ~ "LOCATION",
    str_detect(q, "^hay |^existe |is there")                          ~ "EXISTENCE",
    str_detect(q, "adult|dosis|dose|edad|age")                        ~ "ELIGIBILITY",
    str_detect(q, "qdenga|takeda|fda|available|aprobad")              ~ "AVAILABILITY",
    str_detect(q, "segur|safe|riesgo|risk|side effect|efecto")        ~ "SAFETY",
    str_detect(q, "^que es|^qué es|what is|sintoma|symptom")          ~ "DISEASE",
    str_detect(q, "vacuna|vaccine")                                   ~ "GENERIC",
    TRUE                                                              ~ "UNCODED"
  )
}

queries <- queries |> mutate(code_auto = code_query(query))


# --- 3. Tu validación manual manda -------------------------------------------
# Si en data/coded/queries_coding.csv completaste la columna "code",
# ese código reemplaza al automático. Si la dejaste vacía, queda el automático.
manual <- read_csv("data/coded/queries_coding.csv", show_col_types = FALSE) |>
  mutate(query = str_to_lower(query)) |>
  select(query, code_manual = code, notes)

queries <- queries |>
  left_join(manual, by = "query") |>
  mutate(code_final = if_else(is.na(code_manual) | code_manual == "",
                              code_auto, code_manual),
         agree      = code_auto == code_manual)   # NA si no codificaste a mano

# ¿Cuánto coinciden R y vos? (solo cuenta las filas que codificaste)
n_manual <- sum(!is.na(queries$agree))
if (n_manual == 0) {
  cat("Todavía no codificaste a mano: se usan solo los códigos automáticos.\n")
} else {
  cat("Acuerdo R vs. manual:", round(mean(queries$agree, na.rm = TRUE) * 100),
      "% en", n_manual, "consultas codificadas a mano\n")
}

write_csv(queries, "data/coded/queries_coded_auto.csv")


# --- 4. Resumen por código ----------------------------------------------------
# n_queries: cuántas consultas distintas caen en cada tema.
# total_interest: suma del interés; pesa más lo que más se busca.
summary_codes <- queries |>
  filter(code_final != "NOISE") |>
  group_by(code_final) |>
  summarise(n_queries      = n(),
            total_interest = sum(search_interest),
            examples       = paste(head(query, 2), collapse = "; "),
            .groups = "drop") |>
  arrange(desc(n_queries))

print(summary_codes)
write_csv(summary_codes, "data/coded/summary_by_code.csv")


# --- 5. Gráfico ---------------------------------------------------------------
p <- ggplot(summary_codes,
            aes(x = reorder(code_final, n_queries), y = n_queries)) +
  geom_col(fill = "#1F3864", width = 0.7) +
  geom_text(aes(label = n_queries), hjust = -0.3, size = 4) +
  coord_flip() +                                   # barras horizontales
  expand_limits(y = max(summary_codes$n_queries) * 1.15) +
  labs(title    = "What Spanish speakers in the U.S. ask about the dengue vaccine",
       subtitle = "Google Trends queries related to \"vacuna dengue\", U.S., past 5 years",
       x = NULL, y = "Number of distinct queries",
       caption  = if (n_manual == 0)
         "Source: Google Trends, downloaded 2026-12-18. Codes assigned by keyword rules."
       else
         "Source: Google Trends, downloaded 2026-12-18. Codes assigned by keyword rules and manual review.") +
  theme_minimal(base_size = 12) +
  theme(plot.title = element_text(face = "bold"),
        panel.grid.major.y = element_blank())

print(p)
ggsave("figures/01_queries_by_code_spanish.png", p,
       width = 8, height = 4.5, dpi = 300, bg = "white")

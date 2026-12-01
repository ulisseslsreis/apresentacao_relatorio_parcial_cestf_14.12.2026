# ============================================================
# Figura do slide 7: probabilidade prevista de voto próprio,
# sem e com amicus (teste B do pós-doutorado no CESTF/STF).
#
# Versão para os slides da fig_b13 do script
# 2_teste_b_voto_efetivo_ocorrencia.R (pasta de análise do projeto).
# Mesmo desenho e mesmas cores. Muda só o rótulo ("voto próprio",
# termo usado na apresentação), o eixo de 30% a 70% e o formato
# mais alto, para acompanhar as barras do slide.
#
# Os valores vêm da tab_b20_probabilidades_preditas.xlsx do teste B
# (bloco principal, logit com controles e efeitos fixos de ano e de
# relator, erro HC1, IC de 95% pelo método delta). Ficam digitados
# aqui porque a base de análise não acompanha este repositório.
#
# Saída: imagens/fig_slide7_probabilidade_predita.png
# ============================================================

library(ggplot2)
library(scales)

# ---- Valores da tab_b20 (presença, bloco principal, 2.775 unidades) ----
dados <- data.frame(
  cenario = factor(c("Sem amicus", "Com amicus"), levels = c("Com amicus", "Sem amicus")),
  probabilidade_pct = c(45.81, 56.78),
  ic_inferior = c(43.58, 53.82),
  ic_superior = c(48.05, 59.74)
)

# ---- Estilo da fig_b13 original ----
COR_SEM_AMICUS <- "#A3A3A3"
COR_COM_AMICUS <- "#2C6E8F"
COR_TEXTO <- "grey20"
NUMERO_BR <- label_number(big.mark = ".", decimal.mark = ",")

tema_slide <- theme_classic(base_size = 13) +
  theme(
    axis.line = element_line(colour = "grey40", linewidth = 0.3),
    axis.ticks = element_line(colour = "grey40", linewidth = 0.3),
    axis.text = element_text(size = 12, colour = COR_TEXTO),
    axis.title = element_text(size = 12, colour = COR_TEXTO),
    panel.grid.major.y = element_blank(),
    panel.grid.major.x = element_line(colour = "grey92", linewidth = 0.3),
    plot.margin = margin(8, 14, 8, 8)
  )

figura <- ggplot(dados, aes(x = probabilidade_pct, y = cenario, colour = cenario)) +
  geom_errorbar(aes(xmin = ic_inferior, xmax = ic_superior), width = 0.15, linewidth = 0.6,
                orientation = "y") +
  geom_point(size = 3.4) +
  scale_colour_manual(values = c("Sem amicus" = COR_SEM_AMICUS, "Com amicus" = COR_COM_AMICUS),
                      guide = "none") +
  scale_x_continuous(labels = NUMERO_BR, limits = c(30, 70), breaks = seq(30, 70, 10),
                     expand = expansion(mult = c(0, 0.02))) +
  labs(x = "Probabilidade prevista de voto próprio\n(%, média, IC de 95%)", y = NULL) +
  tema_slide

# ---- Gravação (caminho relativo à raiz do projeto) ----
ggsave("imagens/fig_slide7_probabilidade_predita.png", figura,
       width = 12, height = 10, units = "cm", dpi = 600, bg = "white")

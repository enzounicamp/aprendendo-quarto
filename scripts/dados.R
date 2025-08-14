dados <- mtcars

lista_graficos <- list()


lista_graficos$boxplot_disp_por_cyl <-
    ggplot(dados %>% mutate(cyl = as.factor(cyl)), aes(x = cyl, y = disp)) +
    geom_boxplot(fill = 'lightblue') +
    theme_bw() +
    theme()

lista_graficos$density_mpg <-
    ggplot(dados, aes(x = mpg)) +
    geom_density(
        colour = 'orange', fill = 'orange',linewidth = 1, alpha = 0.6
    ) +
    theme_bw() +
    theme(axis.line = element_line(
        linewidth = 0.9
    ))

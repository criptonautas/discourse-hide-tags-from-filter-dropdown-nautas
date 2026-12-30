# Hide Tags from the Filter Drop-down (fork de Criptonautas)

[ENGLISH](README.md) | **ESPAÑOL**

Mantenido por Criptonautas. Sin afiliación ni respaldo de Discourse (Civilized Discourse Construction Kit, Inc.).

Componente de tema para Discourse que oculta las etiquetas que elijas en el filtro de
etiquetas de las listas de temas. Fork de [Arkshine/discourse-hide-tags-from-filter-dropdown](https://github.com/Arkshine/discourse-hide-tags-from-filter-dropdown).

Diferencias con el original:

- Funciona con el Discourse actual, tanto con los desplegables anteriores como con los
  controles nuevos (`enable_new_select_controls`).
- Las etiquetas ocultas tampoco aparecen en la búsqueda del filtro.
- Pruebas de sistema, que corren cada semana contra la última versión de Discourse.

Las etiquetas se ocultan solo en ese filtro: sus páginas, temas y los demás selectores
quedan igual.

## Instalación

1. Admin → Temas y componentes → Instalar → Desde un repositorio git:
   `https://github.com/criptonautas/discourse-hide-tags-from-filter-dropdown-nautas`
2. Agrégalo a tus temas.
3. Elige las etiquetas en el ajuste `hide_tags`.

## Licencia

Código bajo [MIT](LICENSE.md), © Arkshine; cambios de Criptonautas.
Texto de este README bajo [CC BY-NC-SA 4.0](CC-BY-NC-SA-4.0.txt).

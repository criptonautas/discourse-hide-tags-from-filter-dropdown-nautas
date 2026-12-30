# Hide Tags from the Filter Drop-down (Criptonautas fork)

**ENGLISH** | [ESPAÑOL](README.es.md)

Maintained by Criptonautas. Not affiliated with or endorsed by Discourse (Civilized Discourse Construction Kit, Inc.).

Discourse theme component that hides the tags you choose from the tag filter above topic
lists. Fork of [Arkshine/discourse-hide-tags-from-filter-dropdown](https://github.com/Arkshine/discourse-hide-tags-from-filter-dropdown).

Differences from the original:

- Works with current Discourse, both with the older drop-downs and with the new select
  controls (`enable_new_select_controls`).
- Hidden tags are also left out of the filter's search.
- System specs, run weekly against Discourse's latest version.

The tags are only hidden from that filter: their pages, topics and other selectors stay as
they are.

## Setup

1. Admin → Themes and components → Install → From a git repository:
   `https://github.com/criptonautas/discourse-hide-tags-from-filter-dropdown-nautas`
2. Add it to your themes.
3. Choose the tags in the `hide_tags` setting.

## License

Code under [MIT](LICENSE.md), © Arkshine; changes by Criptonautas.
Text of this README under [CC BY-NC-SA 4.0](CC-BY-NC-SA-4.0.txt).

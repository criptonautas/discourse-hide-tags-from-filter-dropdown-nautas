import { computed } from "@ember/object";
import { apiInitializer } from "discourse/lib/api";
import classPrepend from "discourse/lib/class-prepend";
import TagDrop from "discourse/select-kit/components/tag-drop";

export default apiInitializer((api) => {
  const hiddenTags = settings.hide_tags.split("|").filter(Boolean);
  const visible = (tag) => !hiddenTags.includes(tag.name);

  // The new select controls, behind enable_new_select_controls
  api.registerValueTransformer("d-select-extensions", ({ value: selects }) => {
    selects.forIdentifier("breadcrumb-tag", (spec) => {
      spec.content((options) =>
        options.filter(({ record }) => visible(record))
      );
    });
  });

  // select-kit, until core removes it
  classPrepend(
    TagDrop,
    (Superclass) =>
      class extends Superclass {
        @computed(
          "currentCategory",
          "site.category_top_tags.[]",
          "site.top_tags.[]"
        )
        get topTags() {
          return super.topTags.filter(visible);
        }

        search(filter) {
          if (!filter) {
            // already filtered, via topTags -> content
            return super.search(filter);
          }

          // core omits categoryId here, so tags restricted to other categories
          // leak into the search results
          return this.tagUtils
            .searchTags(
              "/tags/filter/search",
              {
                q: filter,
                limit: this.maxTagSearchResults,
                categoryId: this.currentCategory?.id,
              },
              this._transformJson
            )
            .then((tags) => tags?.filter(visible));
        }
      }
  );
});

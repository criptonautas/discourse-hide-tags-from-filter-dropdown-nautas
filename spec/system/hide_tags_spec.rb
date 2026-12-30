# frozen_string_literal: true

RSpec.describe "Hiding tags from the filter drop-down" do
  fab!(:shown_tag) { Fabricate(:tag, name: "guide-shown") }
  fab!(:hidden_tag) { Fabricate(:tag, name: "guide-hidden") }

  before do
    SiteSetting.tagging_enabled = true
    [shown_tag, hidden_tag].each { |tag| Fabricate(:post, topic: Fabricate(:topic, tags: [tag])) }
    Tag.ensure_consistency!

    component = upload_theme_or_component
    component.update_setting(:hide_tags, hidden_tag.name)
    component.save!
  end

  it "leaves the tag out of the list and the search in select-kit" do
    SiteSetting.enable_new_select_controls = false
    visit "/latest"
    tag_drop = PageObjects::Components::SelectKit.new(".category-breadcrumb .tag-drop")

    tag_drop.expand
    expect(tag_drop).to have_option_name(shown_tag.name)
    expect(tag_drop).to have_no_option_name(hidden_tag.name)

    tag_drop.search("guide")
    expect(tag_drop).to have_option_name(shown_tag.name)
    expect(tag_drop).to have_no_option_name(hidden_tag.name)
  end

  it "leaves the tag out of the list and the search in the new select controls" do
    SiteSetting.enable_new_select_controls = true
    visit "/latest"
    tag_filter = PageObjects::Components::UiKit::DSelect.by_identifier("breadcrumb-tag")

    tag_filter.open
    expect(tag_filter).to have_option_name(shown_tag.name)
    expect(tag_filter).to have_no_option_name(hidden_tag.name)

    tag_filter.search("guide")
    expect(tag_filter).to have_option_name(shown_tag.name)
    expect(tag_filter).to have_no_option_name(hidden_tag.name)
  end
end

require "./spec_helper"

describe HtmlToMarkdown do
  it "converts a simple HTML paragraph to markdown" do
    result = HtmlToMarkdown.convert("<p>Hello world</p>", nil)
    result.content.to_s.strip.should eq("Hello world")
  end
end

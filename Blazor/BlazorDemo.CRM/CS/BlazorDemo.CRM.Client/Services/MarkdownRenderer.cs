using Markdig;
using HtmlRenderer = Markdig.Renderers.HtmlRenderer;
using Microsoft.AspNetCore.Components;

namespace BlazorDemo.CRM.Client.Services;

public static class MarkdownRenderer {
    static readonly MarkdownPipeline SafeMarkdownPipeline =
        new MarkdownPipelineBuilder()
            .DisableHtml()
            .UseGridTables()
            .UsePipeTables()
            .Build();

    public static MarkupString ToSafeHtml(string text) {
        using var writer = new StringWriter();
        var renderer = new HtmlRenderer(writer) { LinkRewriter = RewriteLink };
        Markdown.Convert(text, renderer, SafeMarkdownPipeline);
        return new MarkupString(writer.ToString().Trim());
    }

    static string RewriteLink(string link) {
        if(!Uri.TryCreate(link, UriKind.Absolute, out var uri))
            return string.Empty;
        if(uri.Scheme == Uri.UriSchemeHttp || uri.Scheme == Uri.UriSchemeHttps || uri.Scheme == Uri.UriSchemeMailto)
            return link;
        return string.Empty;
    }
}

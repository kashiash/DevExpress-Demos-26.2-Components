using DevExpress.AIIntegration.WinForms.Chat;
using DevExpress.ExpressApp.AI.Win.Controllers;
using Microsoft.AspNetCore.Components;

namespace MainDemo.Win.Controllers.AI;

public class CustomAIAssistantController : WinAIAssistantController {
    protected override AIChatControl CreateAIAssistant() {
        AIChatControl aiChatControl = base.CreateAIAssistant();
        aiChatControl.ContentFormat = DevExpress.AIIntegration.Blazor.Chat.ResponseContentFormat.Markdown;
        aiChatControl.SetMessageContentTemplate(message => GetRenderFragment(new MarkupString(message.Text)));
        aiChatControl.MarkdownConvert += AiChatControl_MarkdownConvert;
        return aiChatControl;
    }

    private void AiChatControl_MarkdownConvert(object sender, DevExpress.AIIntegration.Blazor.Chat.WebView.AIChatControlMarkdownConvertEventArgs e) {
        string safeHtml = e.MarkdownText;
        // WARNING: The AI agent's content may be untrusted. 
        // Developers must sanitize all HTML before rendering to prevent XSS attacks.
        //safeHtml = new Ganss.Xss.HtmlSanitizer().Sanitize(e.MarkdownText);
        e.HtmlText = (MarkupString)safeHtml;
    }

    private RenderFragment GetRenderFragment(MarkupString markup) {
        return builder => {
            builder.AddMarkupContent(0, markup.Value);
        };
    }
}

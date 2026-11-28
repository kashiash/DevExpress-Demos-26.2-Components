using DevExpress.ExpressApp.AI.Blazor.Components.Models;
using DevExpress.ExpressApp.AI.Blazor.Controllers;
using Microsoft.AspNetCore.Components;

namespace MainDemo.Blazor.Server.Controllers.AI {
    public class CustomAIAssistantController : BlazorAIAssistantController {
        protected override DxAIChatModel CreateAIAssistant() {
            DxAIChatModel dxAIChatModel = base.CreateAIAssistant();
            dxAIChatModel.ResponseContentFormat = DevExpress.AIIntegration.Blazor.Chat.ResponseContentFormat.Markdown;
            // WARNING: The AI agent's content may be untrusted.
            // Developers must sanitize all HTML before rendering to prevent XSS attacks.
            // Learn more at https://docs.devexpress.com/Blazor/DevExpress.AIIntegration.Blazor.Chat.DxAIChat.MessageContentTemplate#remarks
            // dxAIChatModel.MessageContentTemplate = message => GetRenderFragment(new MarkupString(new Ganss.Xss.HtmlSanitizer().Sanitize(message.Text)));
            dxAIChatModel.MessageContentTemplate = message => GetRenderFragment(new MarkupString(message.Text));
            return dxAIChatModel;
        }
        private RenderFragment GetRenderFragment(MarkupString markup) {
            return builder => {
                builder.AddMarkupContent(0, markup.Value);
            };
        }
    }
}

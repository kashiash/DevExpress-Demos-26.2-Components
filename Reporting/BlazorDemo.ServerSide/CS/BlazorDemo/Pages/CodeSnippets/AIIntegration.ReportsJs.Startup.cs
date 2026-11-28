using BlazorDemo.Services;
using Microsoft.Extensions.DependencyInjection;
using Microsoft.Extensions.AI;

public class Startup {
    public void ConfigureServices(IServiceCollection services) {
        // ...
        var azureOpenAIV1Endpoint = new Uri($"{azureOpenAIEndpoint.TrimEnd('/')}/openai/v1");
        var azureOpenAIClient = new OpenAI.OpenAIClient(
            new System.ClientModel.ApiKeyCredential(azureOpenAIKey),
            new OpenAI.OpenAIClientOptions() { Endpoint = azureOpenAIV1Endpoint }
        );
        IChatClient asChatClient = azureOpenAIClient.GetChatClient(deployment).AsIChatClient();
        services.AddSingleton(asChatClient);
        services.AddDevExpressAI(aiConfig =>
            aiConfig.AddWebReportingAIIntegration(reportingCfg => {
                reportingCfg
                .AddPromptToReportConverter()
                .AddPromptToExpressionConverter()
                .AddLocalization()
                .AddReportDesignTroubleshooter()
                .AddReportModificationAssistant()
                .AddSummarization(configure => configure.SetSummarizationMode(SummarizationMode.Abstractive))
                .AddTranslation(translationCfg => {
                    translationCfg
                        .EnableTranslation()
                        .EnableInlineTranslation()
                        .SetLanguages(new List<LanguageInfo>() {
                                        new LanguageInfo(){ Id = "es-ES", Text = "Spanish"},
                                        new LanguageInfo(){ Id = "de-DE", Text = "German"},
                        });
                });
            });
        );
    }
}

using BlazorDemo.Services;
using Microsoft.Extensions.AI;
using Microsoft.Extensions.DependencyInjection;

public class Startup {
    public void ConfigureServices(IServiceCollection services) {
        // ...
        var azureOpenAIV1Endpoint = new Uri($"{azureOpenAIEndpoint.TrimEnd('/')}/openai/v1");
        var azureClient = new OpenAI.OpenAIClient(
            new System.ClientModel.ApiKeyCredential(azureOpenAIKey),
            new OpenAI.OpenAIClientOptions() { Endpoint = azureOpenAIV1Endpoint }
        );

        services.AddKeyedScoped<IChatResponseProvider>(ChatClientKeys.Reasoning, (provider, key) => {
            IChatClient chatClient = azureClient.GetResponsesClient()
                .AsIChatClient(deployment)
                .AsBuilder()
                .ConfigureOptions(o => {
                    o.Reasoning = new() {
                        Effort = ReasoningEffort.Medium,
                        Output = ReasoningOutput.Full,
                    };
                })
                .Build();
            return chatClient.AsIChatResponseProvider();
        });

        services.AddDevExpressAI();
    }
}

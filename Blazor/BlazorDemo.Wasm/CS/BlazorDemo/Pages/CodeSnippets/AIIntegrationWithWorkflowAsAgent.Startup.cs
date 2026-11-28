using BlazorDemo.Services;
using BlazorDemo.Agents;
using DevExpress.AIIntegration.Chat;
using Microsoft.Extensions.AI;
using Microsoft.Extensions.DependencyInjection;

public class Startup {
    public void ConfigureServices(IServiceCollection services) {
        // ...
        var azureOpenAIV1Endpoint = new Uri($"{azureOpenAIEndpoint.TrimEnd('/')}/openai/v1");
        var azureOpenAIClient = new OpenAI.OpenAIClient(
            new System.ClientModel.ApiKeyCredential(azureOpenAIKey),
            new OpenAI.OpenAIClientOptions() { Endpoint = azureOpenAIV1Endpoint }
        );
        IChatClient asChatClient = azureOpenAIClient.GetChatClient(deployment).AsIChatClient();

        services.AddKeyedScoped<IChatResponseProvider>(ChatClientKeys.WorkflowAsAgent, (provider, key) => {
            var baseClient = provider.GetService<IChatClient>();
            var agentWorkflowClient = baseClient.AsBuilder()
                .UseFunctionInvocation()
                .Build();
            var agentFactory = new AgentFactory(agentWorkflowClient);

            return agentFactory.CreateShakespeareanPoetAgenticWorkflow();
        });

        services.AddDevExpressAI();
    }
}

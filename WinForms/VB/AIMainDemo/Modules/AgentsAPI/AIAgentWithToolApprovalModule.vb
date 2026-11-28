#If NET
using DevExpress.AIIntegration.Blazor.Chat.WebView;
using DevExpress.AIIntegration.Chat;
#End If
Namespace DevExpress.AI.Demos

    Public Partial Class AIAgentWithToolApprovalModule
        Inherits AgentModuleBase

#If NET
        public const string ServiceKey = nameof(AIAgentWithToolApprovalModule);

        public AIAgentWithToolApprovalModule() {
            InitializeComponent();
            ChatControl.VisibleContentType = AIChatVisibleContentTypes.FunctionCallInfo;
            ChatControl.ToolApprovalResponseMode = AIChatToolApprovalResponseMode.Manual;
        }

        protected override string ChatClientServiceKey => ServiceKey;
        protected override PromptSuggestion[] PromptSuggestions => [
            new PromptSuggestion("Update inactive accounts", "Move inactive Texas accounts to the Tier 2 service level.", "Update all of our inactive accounts in Texas to Tier 2 status.", false),
            new PromptSuggestion("Nudge late payers", "Send a friendly reminder to everyone with an unpaid invoice.", "Follow up on all invoices that are more than 30 days overdue.", false),
            new PromptSuggestion("Archive past orders", "Move orders placed before 2020 into long-term storage.", "Tidy up the order history by archiving everything from before 2020.", false)
        ];
        protected override string Icon => "&#x1F6E1;&#xFE0F;";
        protected override string Title => "AI Chat with Tool Calling Approval";
        protected override string Description =>
            """
            For your security, sensitive AI actions require your final review and approval before execution.
            Choose a suggestion below or enter your own prompt.
            """;
#End If
    End Class
End Namespace

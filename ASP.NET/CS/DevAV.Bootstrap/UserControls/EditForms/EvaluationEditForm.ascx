<%@ Control Language="C#" AutoEventWireup="true" Inherits="DevExpress.Web.Demos.Bootstrap.UserControls_EditForms_EvaluationEditForm" Codebehind="EvaluationEditForm.ascx.cs" %>
<dx:BootstrapPopupControl ID="EvaluationEditPopup" ClientInstanceName="evaluationEditPopup" runat="server" ShowCloseButton="false" 
    CloseOnEscape="true" CloseAction="None" ShowFooter="true" OnCallback="EvaluationEditPopup_WindowCallback" >
    <ClientSideEvents EndCallback="DevAV.EvaluationEditPopup_EndCallback" />
    <SettingsAdaptivity Mode="Always" VerticalAlign="WindowCenter" />
    <ContentCollection>
        <dx:ContentControl runat="server">
            <dx:BootstrapFormLayout ID="ASPxFormLayout1" runat="server">
                <Items>
                    <dx:BootstrapLayoutItem Caption="Subject" ColSpanMd="12">
                        <ContentCollection>
                            <dx:ContentControl runat="server">
                                <dx:BootstrapTextBox ID="EvaluationSubjectTextBox" ClientInstanceName="evaluationSubjectTextBox" runat="server" MaxLength="50">
                                    <ValidationSettings>
                                        <RequiredField IsRequired="true" ErrorText="Subject is required" />
                                    </ValidationSettings>
                                </dx:BootstrapTextBox>
                            </dx:ContentControl>
                        </ContentCollection>
                    </dx:BootstrapLayoutItem>
                    <dx:BootstrapLayoutItem Caption="Evaluation" ColSpanMd="12">
                        <ContentCollection>
                            <dx:ContentControl runat="server">
                                <dx:BootstrapMemo ID="EvaluationMemo" runat="server" Rows="10" MaxLength="500">
                                </dx:BootstrapMemo>
                            </dx:ContentControl>
                        </ContentCollection>
                    </dx:BootstrapLayoutItem>
                </Items>
            </dx:BootstrapFormLayout>
        </dx:ContentControl>
    </ContentCollection>
    <FooterTemplate>
        <dx:BootstrapButton ID="EvaluationSaveButton" runat="server" AutoPostBack="false" UseSubmitBehavior="False" Text="Save" Width="100px">
            <ClientSideEvents Click="DevAV.EvaluationSaveButton_Click" />
        </dx:BootstrapButton>
        <dx:BootstrapButton ID="EvaluationCancelButton" runat="server" AutoPostBack="False" UseSubmitBehavior="False" Text="Cancel" Width="100px">
            <ClientSideEvents Click="DevAV.EvaluationCancelButton_Click" />
        </dx:BootstrapButton>
    </FooterTemplate>
</dx:BootstrapPopupControl>

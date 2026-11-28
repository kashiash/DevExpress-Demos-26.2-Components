<%@ Control Language="C#" AutoEventWireup="true" Inherits="DevExpress.Web.Demos.Bootstrap.UserControls_RevenueAnalysisPopup" Codebehind="RevenueAnalysisPopup.ascx.cs" %>
<dx:BootstrapPopupControl ID="RevenueAnalysisPopup" ClientInstanceName="revenueAnalysisPopup" runat="server" HeaderText="Revenue Analysis"
    LoadContentViaCallback="OnFirstShow" MinHeight="200px" ShowFooter="True" PopupAnimationType="Fade" CloseAction="None" CloseOnEscape="true" ShowCloseButton="False">
    <SettingsAdaptivity Mode="Always" VerticalAlign="WindowCenter" />
    <SettingsBootstrap Sizing="Large" />
    <ContentCollection>
        <dx:ContentControl>
            <dx:ProductsRevenueAnalysisChart ID="ProductsRevenueAnalysisChart" runat="server" />
        </dx:ContentControl>
    </ContentCollection>
    <FooterTemplate>
        <dx:BootstrapButton ID="RevenueAnalysisCloseButton" runat="server" Text="Close" AutoPostBack="false" UseSubmitBehavior="False">
            <ClientSideEvents Click="DevAV.RevenueAnalysisCloseButton_Click" />
        </dx:BootstrapButton>
    </FooterTemplate>
</dx:BootstrapPopupControl>

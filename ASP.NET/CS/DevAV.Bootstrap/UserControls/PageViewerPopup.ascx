<%@ Control Language="C#" AutoEventWireup="true" Inherits="DevExpress.Web.Demos.Bootstrap.UserControls_PageViewerPopup" Codebehind="PageViewerPopup.ascx.cs" %>
<dx:BootstrapPopupControl ID="PageViewerPopup" runat="server" ClientInstanceName="pageViewerPopup" 
    PopupAnimationType="Fade" CloseAction="CloseButton" CloseOnEscape="true" MinHeight="200px"
     OnCustomJSProperties="PageViewerPopup_CustomJSProperties" OnCallback="PageViewerPopup_Callback">
    <CssClasses Control="page-viewer-popup" Content="p-0"></CssClasses>
    <SettingsAdaptivity Mode="Always" />
    <ContentCollection>
        <dx:ContentControl>
            <dx:ASPxWebDocumentViewer ID="DocumentViewerControl" runat="server" EnableViewState="false"></dx:ASPxWebDocumentViewer>
        </dx:ContentControl>
    </ContentCollection>
</dx:BootstrapPopupControl>

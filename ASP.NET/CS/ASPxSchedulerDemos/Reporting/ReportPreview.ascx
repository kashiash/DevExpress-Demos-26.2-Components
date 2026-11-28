<%@ Control Language="C#" AutoEventWireup="true"
    Inherits="DevExpress.Web.Demos.Reporting_ReportPreview" Codebehind="ReportPreview.ascx.cs" %>
<div id="ClientArea">
    <script type="text/javascript" id="dxss_s1">
        // <![CDATA[
        window.OnClientDocumentViewerLoad = function() {
            ClientDocumentViewer.AdjustControl();
            ASPxPopupControl1.UpdatePosition();
        }
        // ]]> 
    </script>
    <dx:ASPxWebDocumentViewer ID="DocumentViewer" runat="server" ClientInstanceName="ClientDocumentViewer" Width="100%" Height="600px">
        <ClientSideEvents DocumentReady="function(s, e) { window.setTimeout(OnClientDocumentViewerLoad, 0); }"
            CustomizeMenuActions="function(s, e) { DevExpress.Reporting.Viewer.Settings.EditablePreviewEnabled(false); }" />
    </dx:ASPxWebDocumentViewer>
</div>

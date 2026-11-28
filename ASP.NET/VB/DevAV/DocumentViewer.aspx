<%@ Page Language="vb" MasterPageFile="~/Root.master" AutoEventWireup="true" Inherits="DevExpress.Web.Demos.DocumentViewer" Codebehind="DocumentViewer.aspx.vb" %>
<asp:Content ID="Content2" ContentPlaceHolderID="RootPlaceHolder" Runat="Server">
<div class="reportContainer">
    <dx:ASPxWebDocumentViewer ID="DocumentViewerControl" runat="server" ClientInstanceName="documentViewer" Width="100%" Height="800px" EnableViewState="false" />
</div>
</asp:Content>
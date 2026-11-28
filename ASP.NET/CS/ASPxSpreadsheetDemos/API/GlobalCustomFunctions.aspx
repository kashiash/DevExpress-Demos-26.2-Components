<%@ Page Title="" Language="C#" MasterPageFile="~/Site.master" AutoEventWireup="true" Inherits="DevExpress.Web.Demos.ServerSideFunctionality_GlobalCustomFunctions" Codebehind="GlobalCustomFunctions.aspx.cs" %>
<asp:Content ID="Content1" runat="server" ContentPlaceHolderID="CustomTopHeadHolder">
    <script type="text/javascript" src="<%= Page.ResolveClientUrl("~/Scripts/SpreadsheetDemoUtils.js") %>"></script>
</asp:Content>
<asp:Content ID="Content3" ContentPlaceHolderID="ContentHolder" Runat="Server">
    <dx:ASPxSpreadsheet ID="Spreadsheet" runat="server" Width="100%" ActiveTabIndex="0" ShowConfirmOnLosingChanges="false">
            <ClientSideEvents EndSynchronization="function (s, e) { StartSpreadsheetCellEditing(s); }" />
    </dx:ASPxSpreadsheet>
</asp:Content>

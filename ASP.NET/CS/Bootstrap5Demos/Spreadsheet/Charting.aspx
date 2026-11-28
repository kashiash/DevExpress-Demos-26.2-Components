<%@ Page Title="" Language="C#" MasterPageFile="~/Shared/DemoLayout.master" AutoEventWireup="true" Inherits="DevExpress.Web.Demos.Bootstrap.Spreadsheet_Charting" Codebehind="Charting.aspx.cs" %>
<asp:Content ID="ContentHolder" ContentPlaceHolderID="Content" runat="server">
    <demo:BootstrapDemoItem runat="server" ID="Charting">
        <dx:BootstrapSpreadsheet ID="SpreadsheetCharting" runat="server" ActiveTabIndex="1" ShowConfirmOnLosingChanges="false">
        </dx:BootstrapSpreadsheet>
    </demo:BootstrapDemoItem>
</asp:Content>

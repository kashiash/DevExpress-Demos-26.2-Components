<%@ Page Title="" Language="C#" MasterPageFile="~/Shared/DemoLayout.master" AutoEventWireup="true" Inherits="DevExpress.Web.Demos.Bootstrap.Spreadsheet_WorksheetFreezePanes" Codebehind="WorksheetFreezePanes.aspx.cs" %>
<asp:Content ID="ContentHolder" ContentPlaceHolderID="Content" runat="server">
    <demo:BootstrapDemoItem runat="server" ID="WorksheetFreezePanes">
        <dx:BootstrapSpreadsheet ID="SpreadsheetFreezePanes" runat="server" ActiveTabIndex="1" ShowConfirmOnLosingChanges="false"> 
        </dx:BootstrapSpreadsheet>
    </demo:BootstrapDemoItem>
</asp:Content>

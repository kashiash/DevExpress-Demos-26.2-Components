<%@ Page Title="" Language="C#" MasterPageFile="~/Shared/DemoLayout.master" AutoEventWireup="true" Inherits="DevExpress.Web.Demos.Bootstrap.Spreadsheet_SortingAndAutoFilter" Codebehind="SortingAndAutoFilter.aspx.cs" %>
<asp:Content ID="ContentHolder" ContentPlaceHolderID="Content" runat="server">
    <demo:BootstrapDemoItem runat="server" ID="SortingAndAutoFilter">
        <dx:BootstrapSpreadsheet ID="SpreadsheetSortingAndAutoFilter" runat="server" ActiveTabIndex="2" ShowConfirmOnLosingChanges="false">
        </dx:BootstrapSpreadsheet>
    </demo:BootstrapDemoItem>
</asp:Content>

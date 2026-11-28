<%@ Page Title="" Language="C#" MasterPageFile="~/Shared/DemoLayout.master" AutoEventWireup="true" Inherits="DevExpress.Web.Demos.Bootstrap.Spreadsheet_Comments" Codebehind="Comments.aspx.cs" %>
<asp:Content ID="ContentHolder" ContentPlaceHolderID="Content" runat="server">
    <demo:BootstrapDemoItem runat="server" ID="Comments">
        <dx:BootstrapSpreadsheet ID="SpreadsheetComments" runat="server" ActiveTabIndex="1" ShowConfirmOnLosingChanges="false" ShowFormulaBar="false">
        </dx:BootstrapSpreadsheet>
    </demo:BootstrapDemoItem>
</asp:Content>

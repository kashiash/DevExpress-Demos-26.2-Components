<%@ Page Title="" Language="C#" MasterPageFile="~/Shared/DemoLayout.master" AutoEventWireup="true" Inherits="DevExpress.Web.Demos.Bootstrap.Spreadsheet_WorksheetPrinting" Codebehind="WorksheetPrinting.aspx.cs" %>
<asp:Content ID="ContentHolder" ContentPlaceHolderID="Content" runat="server">
    <demo:BootstrapDemoItem runat="server" ID="WorksheetPrinting">
        <dx:BootstrapSpreadsheet ID="SpreadsheetPrinting" runat="server" ActiveTabIndex="0" ShowConfirmOnLosingChanges="false"> 
        </dx:BootstrapSpreadsheet>
    </demo:BootstrapDemoItem>
</asp:Content>

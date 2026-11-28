<%@ Page Title="" Language="C#" MasterPageFile="~/Shared/DemoLayout.master" AutoEventWireup="true" Inherits="DevExpress.Web.Demos.Bootstrap.Spreadsheet_WorksheetProtection" Codebehind="WorksheetProtection.aspx.cs" %>
<asp:Content ID="ContentHolder" ContentPlaceHolderID="Content" runat="server">
    <demo:BootstrapDemoItem runat="server" ID="WorksheetProtection">
        <dx:BootstrapSpreadsheet ID="SpreadsheetProtection" ClientInstanceName="Spreadsheet" runat="server" ActiveTabIndex="0"
            ShowConfirmOnLosingChanges="false">
        </dx:BootstrapSpreadsheet>
    </demo:BootstrapDemoItem>
</asp:Content>

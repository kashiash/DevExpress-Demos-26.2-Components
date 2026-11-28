<%@ Page Title="" Language="C#" MasterPageFile="~/Shared/DemoLayout.master" AutoEventWireup="true" Inherits="DevExpress.Web.Demos.Bootstrap.Spreadsheet_Overview" Codebehind="Default.aspx.cs" %>
<asp:Content ID="ContentHolder" ContentPlaceHolderID="Content" runat="server">
    <demo:BootstrapDemoOverviewItem runat="server">
        <dx:BootstrapSpreadsheet ID="SpreadsheetOverview" runat="server" ShowConfirmOnLosingChanges="false" ViewStateMode="Enabled">
            <CssClasses Control="overview-spreadsheet" />
        </dx:BootstrapSpreadsheet>
    </demo:BootstrapDemoOverviewItem>
</asp:Content>

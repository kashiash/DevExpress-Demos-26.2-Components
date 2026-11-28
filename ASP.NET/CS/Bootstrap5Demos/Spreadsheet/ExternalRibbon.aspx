<%@ Page Title="" Language="C#" MasterPageFile="~/Shared/DemoLayout.master" AutoEventWireup="true" Inherits="DevExpress.Web.Demos.Bootstrap.Spreadsheet_ExternalRibbon" Codebehind="ExternalRibbon.aspx.cs" %>
<asp:Content ID="ContentHolder" ContentPlaceHolderID="Content" runat="server">
    <demo:BootstrapDemoItem runat="server" ID="ExternalRibbon">
        <dx:BootstrapRibbon ID="RibbonExternal" runat="server" ShowFileTab="false">
            <CssClasses Control="mb-2" />
        </dx:BootstrapRibbon>
        <dx:BootstrapSpreadsheet ID="SpreadsheetExternalRibbon" runat="server" ActiveTabIndex="0" Height="500px" ShowConfirmOnLosingChanges="False" 
            RibbonMode="ExternalRibbon" AssociatedRibbonID="RibbonExternal">
        </dx:BootstrapSpreadsheet>
    </demo:BootstrapDemoItem>
</asp:Content>

<%@ Page Title="" Language="C#" MasterPageFile="~/Shared/DemoLayout.master" AutoEventWireup="true" Inherits="DevExpress.Web.Demos.Bootstrap.RichEdit_Overview" Codebehind="Default.aspx.cs" %>
<asp:Content ID="ContentHolder" ContentPlaceHolderID="Content" runat="server">
    <demo:BootstrapDemoOverviewItem runat="server">
        <dx:BootstrapRichEdit ID="RichEditOverview" runat="server" ShowConfirmOnLosingChanges="false" ViewStateMode="Enabled">
            <CssClasses Control="overview-richedit" />
        </dx:BootstrapRichEdit>
    </demo:BootstrapDemoOverviewItem>
</asp:Content>

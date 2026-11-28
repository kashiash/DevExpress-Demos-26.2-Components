<%@ Page Title="" Language="C#" MasterPageFile="~/Shared/DemoLayout.master" AutoEventWireup="true" Inherits="DevExpress.Web.Demos.Bootstrap.RichEdit_TableOfContents" Codebehind="TableOfContents.aspx.cs" %>
<asp:Content ID="ContentHolder" ContentPlaceHolderID="Content" runat="server">
    <demo:BootstrapDemoItem runat="server" ID="TableOfContents">
        <dx:BootstrapRichEdit ID="RichEditTableOfContents" runat="server" ActiveTabIndex="3" ShowConfirmOnLosingChanges="false">
        </dx:BootstrapRichEdit>
    </demo:BootstrapDemoItem>
</asp:Content>

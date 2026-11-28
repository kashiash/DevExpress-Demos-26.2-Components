<%@ Page Title="" Language="C#" MasterPageFile="~/Shared/DemoLayout.master" AutoEventWireup="true" Inherits="DevExpress.Web.Demos.Bootstrap.RichEdit_Sections" Codebehind="Sections.aspx.cs" %>
<asp:Content ID="ContentHolder" ContentPlaceHolderID="Content" runat="server">
    <demo:BootstrapDemoItem runat="server" ID="Sections">
        <dx:BootstrapRichEdit ID="RichEditSections" runat="server" ActiveTabIndex="0" ShowConfirmOnLosingChanges="false">
        </dx:BootstrapRichEdit>
    </demo:BootstrapDemoItem>
</asp:Content>

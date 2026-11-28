<%@ Page Title="" Language="C#" MasterPageFile="~/Shared/DemoLayout.master" AutoEventWireup="true" Inherits="DevExpress.Web.Demos.Bootstrap.RichEdit_ParagraphFormatting" Codebehind="ParagraphFormatting.aspx.cs" %>
<asp:Content ID="ContentHolder" ContentPlaceHolderID="Content" runat="server">
    <demo:BootstrapDemoItem runat="server" ID="ParagraphFormatting">
        <dx:BootstrapRichEdit ID="RichEditParagraphFormatting" runat="server" ActiveTabIndex="0" ShowConfirmOnLosingChanges="false">
        </dx:BootstrapRichEdit>
    </demo:BootstrapDemoItem>
</asp:Content>

<%@ Page Title="" Language="vb" MasterPageFile="~/Shared/DemoLayout.master" AutoEventWireup="true" Inherits="DevExpress.Web.Demos.Bootstrap.RichEdit_TextWithImages" Codebehind="TextWithImages.aspx.vb" %>
<asp:Content ID="ContentHolder" ContentPlaceHolderID="Content" runat="server">
    <demo:BootstrapDemoItem runat="server" ID="TextWithImages">
        <dx:BootstrapRichEdit ID="RichEditTextWithImages" runat="server"  ActiveTabIndex="0" ShowConfirmOnLosingChanges="false">
        </dx:BootstrapRichEdit>
    </demo:BootstrapDemoItem>
</asp:Content>
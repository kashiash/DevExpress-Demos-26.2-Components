<%@ Page Title="" Language="C#" MasterPageFile="~/Shared/DemoLayout.master" AutoEventWireup="true" Inherits="DevExpress.Web.Demos.Bootstrap.RichEdit_Fields" Codebehind="Fields.aspx.cs" %>
<asp:Content ID="ContentHolder" ContentPlaceHolderID="Content" runat="server">
    <demo:BootstrapDemoItem runat="server" ID="Fields">
        <dx:BootstrapRichEdit ID="RichEditFields" runat="server" ActiveTabIndex="4" ShowConfirmOnLosingChanges="false" Height="600px">
        </dx:BootstrapRichEdit>
    </demo:BootstrapDemoItem>
</asp:Content>

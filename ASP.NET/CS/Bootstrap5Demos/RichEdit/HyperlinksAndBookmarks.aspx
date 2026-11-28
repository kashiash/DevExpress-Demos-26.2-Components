<%@ Page Title="" Language="C#" MasterPageFile="~/Shared/DemoLayout.master" AutoEventWireup="true" Inherits="DevExpress.Web.Demos.Bootstrap.RichEdit_HyperlinksAndBookmarks" Codebehind="HyperlinksAndBookmarks.aspx.cs" %>
<asp:Content ID="ContentHolder" ContentPlaceHolderID="Content" runat="server">
    <demo:BootstrapDemoItem runat="server" ID="HyperlinksAndBookmarks">
        <dx:BootstrapRichEdit ID="RichEditHyperlinksAndBookmarks" runat="server" ActiveTabIndex="0" ShowConfirmOnLosingChanges="false">
            <Settings>
                <Bookmarks Visibility="Visible" />
            </Settings>
        </dx:BootstrapRichEdit>
    </demo:BootstrapDemoItem>
</asp:Content>

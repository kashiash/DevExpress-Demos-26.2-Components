<%@ Page Title="" Language="vb" MasterPageFile="~/Shared/DemoLayout.master" AutoEventWireup="true" Inherits="DevExpress.Web.Demos.Bootstrap.RichEdit_DocumentProtection" Codebehind="DocumentProtection.aspx.vb" %>
<asp:Content ID="ContentHolder" ContentPlaceHolderID="Content" runat="server">
    <demo:BootstrapDemoItem runat="server" ID="DocumentProtection">
        <dx:BootstrapRichEdit ID="RichEditProtection" runat="server" ActiveTabIndex="0" ShowConfirmOnLosingChanges="false">
            <Settings>
                <Authentication UserName="lawyer@somecompany.com" />
                <RangePermissions Visibility="Visible" HighlightBracketsColor="#A4A000" HighlightColor="#FFFED5" />
            </Settings>
        </dx:BootstrapRichEdit>
    </demo:BootstrapDemoItem>
</asp:Content>
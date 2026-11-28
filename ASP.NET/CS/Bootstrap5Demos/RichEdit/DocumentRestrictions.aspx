<%@ Page Title="" Language="C#" MasterPageFile="~/Shared/DemoLayout.master" AutoEventWireup="true" Inherits="DevExpress.Web.Demos.Bootstrap.RichEdit_DocumentRestrictions" Codebehind="DocumentRestrictions.aspx.cs" %>
<asp:Content ID="ContentHolder" ContentPlaceHolderID="Content" runat="server">
    <demo:BootstrapDemoItem runat="server" ID="DocumentRestrictions">
        <dx:BootstrapRichEdit ID="RichEditRestrictions" runat="server" ActiveTabIndex="0" ShowConfirmOnLosingChanges="false">
            <Settings>
                <DocumentCapabilities Numbering-Bulleted="Disabled" Numbering-MultiLevel="Hidden" Numbering-Simple="Disabled" />
            </Settings>
        </dx:BootstrapRichEdit>
    </demo:BootstrapDemoItem>
</asp:Content>

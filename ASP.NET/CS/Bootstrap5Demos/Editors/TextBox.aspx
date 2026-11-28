<%@ Page Title="" Language="C#" MasterPageFile="~/Shared/DemoLayout.master" AutoEventWireup="true" Inherits="DevExpress.Web.Demos.Bootstrap.Editors_TextBox" Codebehind="TextBox.aspx.cs" %>
<asp:Content ID="ContentHolder" ContentPlaceHolderID="Content" runat="server">
    <demo:BootstrapDemoItem runat="server" ID="DefaultTextBox">
        <dx:BootstrapTextBox ID="TextBoxDefault" runat="server" Text="Default Text">
            <%--BeginHide--%>
            <CssClasses Control="ctrl-fixed-width-lg" />
            <%--EndHide--%>
        </dx:BootstrapTextBox>
    </demo:BootstrapDemoItem>
    <demo:BootstrapDemoItem runat="server" ID="NullText">
        <dx:BootstrapTextBox ID="TextBoxNullText" runat="server" NullText="Enter Your Name">
            <%--BeginHide--%>
            <CssClasses Control="ctrl-fixed-width-lg" />
            <%--EndHide--%>
        </dx:BootstrapTextBox>
    </demo:BootstrapDemoItem>
    <demo:BootstrapDemoItem runat="server" ID="Mask">
        <dx:BootstrapTextBox ID="TextBoxMask" runat="server">
            <%--BeginHide--%>
            <CssClasses Control="ctrl-fixed-width-lg" />
            <%--EndHide--%>
            <MaskSettings Mask="+1 (999) 000-0000" IncludeLiterals="None" ErrorText="Please input missing digits" />
        </dx:BootstrapTextBox>
    </demo:BootstrapDemoItem>
    <demo:BootstrapDemoItem runat="server" ID="DisplayFormat">
        <dx:BootstrapTextBox ID="TextBoxDisplayFormat" runat="server" Text="12345" DisplayFormatString="[ 00 - 00 - 00 ]">
            <%--BeginHide--%>
            <CssClasses Control="ctrl-fixed-width-lg" />
            <%--EndHide--%>
        </dx:BootstrapTextBox>
    </demo:BootstrapDemoItem>
    <demo:BootstrapDemoItem runat="server" ID="CaptionAndHelpText">
        <dx:BootstrapTextBox ID="TextBoxCaptionAndHelpText" runat="server" Caption="First Name" HelpText="Enter your first name">
            <%--BeginHide--%>
            <CssClasses Control="ctrl-fixed-width-lg" />
            <%--EndHide--%>
            <ValidationSettings RequiredField-IsRequired="true"></ValidationSettings>
        </dx:BootstrapTextBox>
    </demo:BootstrapDemoItem>
</asp:Content>

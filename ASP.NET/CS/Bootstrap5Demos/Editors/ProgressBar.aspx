<%@ Page Title="" Language="C#" MasterPageFile="~/Shared/DemoLayout.master" AutoEventWireup="true" Inherits="DevExpress.Web.Demos.Bootstrap.Editors_ProgressBar" Codebehind="ProgressBar.aspx.cs" %>
<asp:Content ID="ContentHolder" ContentPlaceHolderID="Content" runat="server">
    <demo:BootstrapDemoItem runat="server" ID="DefaultProgressBar">
        <dx:BootstrapProgressBar ID="ProgressBarDefault" runat="server" Minimum="0" Maximum="100" Position="70">
            <%--BeginHide--%>
            <CssClasses Control="ctrl-fixed-width-lg" />
            <%--EndHide--%>
        </dx:BootstrapProgressBar>
    </demo:BootstrapDemoItem>
    <demo:BootstrapDemoItem runat="server" ID="Striped">
        <dx:BootstrapProgressBar ID="ProgressBarStriped" runat="server" Minimum="0" Maximum="100" Position="70">
            <%--BeginHide--%>
            <CssClasses Control="ctrl-fixed-width-lg" />
            <%--EndHide--%>
            <SettingsBootstrap Striped="true" />
        </dx:BootstrapProgressBar>
    </demo:BootstrapDemoItem>
    <demo:BootstrapDemoItem runat="server" ID="Animated">
        <dx:BootstrapProgressBar ID="ProgressBarAnimated" runat="server" Minimum="0" Maximum="100" Position="70">
            <%--BeginHide--%>
            <CssClasses Control="ctrl-fixed-width-lg" />
            <%--EndHide--%>
            <SettingsBootstrap Striped="true" Animated="true" />
        </dx:BootstrapProgressBar>
    </demo:BootstrapDemoItem>
    <demo:BootstrapDemoItem runat="server" ID="HidePositionText">
        <dx:BootstrapProgressBar ID="ProgressBarHidePositionText" runat="server" Minimum="0" Maximum="100" Position="70" ShowPosition="false">
            <%--BeginHide--%>
            <CssClasses Control="ctrl-fixed-width-lg" />
            <%--EndHide--%>
        </dx:BootstrapProgressBar>
    </demo:BootstrapDemoItem>
</asp:Content>

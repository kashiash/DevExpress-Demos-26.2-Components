<%@ Page Title="" Language="C#" MasterPageFile="~/Shared/DemoLayout.master" AutoEventWireup="true" Inherits="DevExpress.Web.Demos.Bootstrap.GridView_Adaptivity" Codebehind="Adaptivity.aspx.cs" %>
<asp:Content ID="ContentHolder" ContentPlaceHolderID="Content" runat="server">
    <demo:BootstrapDemoItem runat="server" ID="ResponsiveLayout">
        <demo:IFrameViewer runat="server" DemoUrl="~/GridView/Adaptivity_ResponsiveLayout.ascx" />
    </demo:BootstrapDemoItem>
    <demo:BootstrapDemoItem runat="server" ID="AdaptiveLayout">
        <demo:IFrameViewer runat="server" DemoUrl="~/GridView/Adaptivity_AdaptiveLayout.ascx" />
    </demo:BootstrapDemoItem>
    <demo:BootstrapDemoItem runat="server" ID="AdaptiveLayoutWithFormLayout">
        <demo:IFrameViewer runat="server" DemoUrl="~/GridView/Adaptivity_AdaptiveLayoutWithFormLayout.ascx" />
    </demo:BootstrapDemoItem>
    <demo:BootstrapDemoItem runat="server" ID="AdaptiveLayoutWithAdaptiveFormLayout">
        <demo:IFrameViewer runat="server" DemoUrl="~/GridView/Adaptivity_AdaptiveLayoutWithAdaptiveFormLayout.ascx" Orientation="Horizontal" />
    </demo:BootstrapDemoItem>
    <demo:BootstrapDemoItem runat="server" ID="AdaptiveEditFormLayout">
        <demo:IFrameViewer runat="server" DemoUrl="~/GridView/Adaptivity_AdaptiveEditFormLayout.ascx" Orientation="Horizontal" />
    </demo:BootstrapDemoItem>
    <demo:BootstrapDemoItem runat="server" ID="CssAdaptivity">
        <demo:IFrameViewer runat="server" DemoUrl="~/GridView/Adaptivity_CssAdaptivity.ascx" />
    </demo:BootstrapDemoItem>
</asp:Content>

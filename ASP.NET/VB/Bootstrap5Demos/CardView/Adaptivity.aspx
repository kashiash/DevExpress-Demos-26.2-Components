<%@ Page Title="" Language="vb" MasterPageFile="~/Shared/DemoLayout.master" AutoEventWireup="true" Inherits="DevExpress.Web.Demos.Bootstrap.CardView_Adaptivity" Codebehind="Adaptivity.aspx.vb" %>
<asp:Content ID="ContentHolder" ContentPlaceHolderID="Content" runat="server">
    <demo:BootstrapDemoItem runat="server" ID="AdaptiveCardsLayout">
        <demo:IFrameViewer runat="server" DemoUrl="~/CardView/Adaptivity_AdaptiveCardsLayout.ascx" Orientation="Horizontal" Large="true" />
    </demo:BootstrapDemoItem>
    <demo:BootstrapDemoItem runat="server" ID="AdaptiveCardLayout">
        <demo:IFrameViewer runat="server" DemoUrl="~/CardView/Adaptivity_AdaptiveCardLayout.ascx" Orientation="Horizontal" />
    </demo:BootstrapDemoItem>
    <demo:BootstrapDemoItem runat="server" ID="AdaptiveEditCardLayout">
        <demo:IFrameViewer runat="server" DemoUrl="~/CardView/Adaptivity_AdaptiveEditCardLayout.ascx" Orientation="Horizontal" />
    </demo:BootstrapDemoItem>
</asp:Content>
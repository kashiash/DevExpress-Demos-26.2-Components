<%@ Page Title="" Language="C#" MasterPageFile="~/Shared/DemoLayout.master" AutoEventWireup="true" Inherits="DevExpress.Web.Demos.Bootstrap.Editors_BinaryImage" Codebehind="BinaryImage.aspx.cs" %>
<asp:Content ID="ContentHolder" ContentPlaceHolderID="Content" runat="server">
    <demo:BootstrapDemoItem runat="server" ID="DefaultBinaryImage">
        <dx:BootstrapBinaryImage ID="BinaryImageDefault" runat="server">
            <%--BeginHide--%>
            <CssClasses Control="ctrl-fixed-width-lg"/>
            <%--EndHide--%>
            <EditingSettings Enabled="true" />
        </dx:BootstrapBinaryImage>
    </demo:BootstrapDemoItem>
    <demo:BootstrapDemoItem runat="server" ID="DragAndDropSupport">
        <dx:BootstrapBinaryImage ID="BinaryImageDragAndDrop" runat="server">
            <%--BeginHide--%>
            <CssClasses Control="ctrl-fixed-width-lg" />
            <%--EndHide--%>
            <EditingSettings Enabled="true" AllowDropOnPreview="true" EmptyValueText="Drop image here" />
        </dx:BootstrapBinaryImage>
    </demo:BootstrapDemoItem>
    <demo:BootstrapDemoItem runat="server" ID="ButtonPanelPosition">
        <dx:BootstrapBinaryImage ID="BinaryImagePanelPosition" runat="server">
            <%--BeginHide--%>
            <CssClasses Control="ctrl-fixed-width-lg" />
            <%--EndHide--%>
            <EditingSettings Enabled="true">
                <ButtonPanelSettings Position="Top" />
            </EditingSettings>
        </dx:BootstrapBinaryImage>
    </demo:BootstrapDemoItem>
    <demo:BootstrapDemoItem runat="server" ID="ButtonPanelVisibility">
        <dx:BootstrapBinaryImage ID="BinaryImageButtonPanel" runat="server">
            <%--BeginHide--%>
            <CssClasses Control="ctrl-fixed-width-lg" />
            <%--EndHide--%>
            <EditingSettings Enabled="true">
                <ButtonPanelSettings Visibility="OnMouseOver" />
            </EditingSettings>
        </dx:BootstrapBinaryImage>
    </demo:BootstrapDemoItem>
</asp:Content>

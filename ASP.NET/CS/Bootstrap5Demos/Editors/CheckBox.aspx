<%@ Page Title="" Language="C#" MasterPageFile="~/Shared/DemoLayout.master" AutoEventWireup="true" Inherits="DevExpress.Web.Demos.Bootstrap.Editors_CheckBox" Codebehind="CheckBox.aspx.cs" %>
<asp:Content ID="ContentHolder" ContentPlaceHolderID="Content" runat="server">
    <demo:BootstrapDemoItem runat="server" ID="DefaultCheckBox">
        <dx:BootstrapCheckBox ID="CheckBoxDefault" runat="server" Text="CheckBox">
        </dx:BootstrapCheckBox>
    </demo:BootstrapDemoItem>
    <demo:BootstrapDemoItem runat="server" ID="GrayedState">
        <dx:BootstrapCheckBox ID="CheckBoxGrayedState" runat="server" Text="CheckBox" AllowGrayed="true" CheckState="Indeterminate">
        </dx:BootstrapCheckBox>
    </demo:BootstrapDemoItem>
    <demo:BootstrapDemoItem runat="server" ID="Badge">
        <dx:BootstrapCheckBox ID="CheckBoxDefaultBadge" runat="server" Text="CheckBox">
            <Badge Text="Badge" />
        </dx:BootstrapCheckBox>
        <dx:BootstrapCheckBox ID="CheckBoxColoredBadge1" runat="server" Text="CheckBox">
            <Badge Text="Badge" CssClass="bg-primary"/>
        </dx:BootstrapCheckBox>
        <dx:BootstrapCheckBox ID="CheckBoxColoredBadge2" runat="server" Text="CheckBox">
            <Badge Text="Badge" CssClass="bg-danger"/>
        </dx:BootstrapCheckBox>
    </demo:BootstrapDemoItem>
</asp:Content>

<%@ Page Title="" Language="C#" MasterPageFile="~/Shared/DemoLayout.master" AutoEventWireup="true" Inherits="DevExpress.Web.Demos.Bootstrap.Editors_RadioButton" Codebehind="RadioButton.aspx.cs" %>
<asp:Content ID="ContentHolder" ContentPlaceHolderID="Content" runat="server">
    <demo:BootstrapDemoItem runat="server" ID="DefaultRadioButton">
        <dx:BootstrapRadioButton ID="RadioButton_1" runat="server" Text="RadioButton1" GroupName="RadioGroup" Checked="true">
        </dx:BootstrapRadioButton>
        <dx:BootstrapRadioButton ID="RadioButton_2" runat="server" Text="RadioButton2" GroupName="RadioGroup">
        </dx:BootstrapRadioButton>
    </demo:BootstrapDemoItem>
    <demo:BootstrapDemoItem runat="server" ID="Badge">
        <dx:BootstrapRadioButton ID="RadioButtonDefaultBadge" runat="server" Text="RadioButton1" GroupName="BadgeGroup" Checked="true">
            <Badge Text="Badge" />
        </dx:BootstrapRadioButton>
        <dx:BootstrapRadioButton ID="RadioButtonColoredBadge1" runat="server" Text="RadioButton2" GroupName="BadgeGroup">
            <Badge Text="Badge" CssClass="bg-primary"/>
        </dx:BootstrapRadioButton>
        <dx:BootstrapRadioButton ID="RadioButtonColoredBadge2" runat="server" Text="RadioButton3" GroupName="BadgeGroup">
            <Badge Text="Badge" CssClass="bg-danger"/>
        </dx:BootstrapRadioButton>
    </demo:BootstrapDemoItem>
</asp:Content>

<%@ Page Title="" Language="C#" MasterPageFile="~/Shared/DemoLayout.master" AutoEventWireup="true" Inherits="DevExpress.Web.Demos.Bootstrap.Editors_SpinEdit" Codebehind="SpinEdit.aspx.cs" %>
<asp:Content ID="ContentHolder" ContentPlaceHolderID="Content" runat="server">
    <demo:BootstrapDemoItem runat="server" ID="DefaultSpinEdit">
        <dx:BootstrapSpinEdit ID="SpinEditDefault" runat="server" Number="1">
            <%--BeginHide--%>
            <CssClasses Control="ctrl-fixed-width-lg" />
            <%--EndHide--%>
        </dx:BootstrapSpinEdit>
    </demo:BootstrapDemoItem>
    <demo:BootstrapDemoItem runat="server" ID="MinValueAndMaxValue">
        <dx:BootstrapSpinEdit ID="SpinEditMinMax" runat="server" Number="1" MinValue="0" MaxValue="10">
            <%--BeginHide--%>
            <CssClasses Control="ctrl-fixed-width-lg" />
            <%--EndHide--%>
        </dx:BootstrapSpinEdit>
    </demo:BootstrapDemoItem>
    <demo:BootstrapDemoItem runat="server" ID="LargeIncrement">
        <dx:BootstrapSpinEdit ID="SpinEditLargeIncrement" runat="server" Number="1">
            <%--BeginHide--%>
            <CssClasses Control="ctrl-fixed-width-lg" />
            <%--EndHide--%>
            <SpinButtons ShowLargeIncrementButtons="true" />
        </dx:BootstrapSpinEdit>
    </demo:BootstrapDemoItem>
    <demo:BootstrapDemoItem runat="server" ID="FloatNumber">
        <dx:BootstrapSpinEdit ID="SpinEditFloatNumber" runat="server" Number="1.1" MinValue="0" MaxValue="10" Increment="0.1" LargeIncrement="1" NumberType="Float">
            <%--BeginHide--%>
            <CssClasses Control="ctrl-fixed-width-lg" />
            <%--EndHide--%>
            <SpinButtons ShowLargeIncrementButtons="true" />
        </dx:BootstrapSpinEdit>
    </demo:BootstrapDemoItem>
    <demo:BootstrapDemoItem runat="server" ID="NullText">
        <dx:BootstrapSpinEdit ID="SpinEditNullText" runat="server" MinValue="18" MaxValue="100" NullText="Enter Your Age">
            <%--BeginHide--%>
            <CssClasses Control="ctrl-fixed-width-lg" />
            <%--EndHide--%>
        </dx:BootstrapSpinEdit>
    </demo:BootstrapDemoItem>
    <demo:BootstrapDemoItem runat="server" ID="DisplayFormat">
        <dx:BootstrapSpinEdit ID="SpinEditDisplayFormat" runat="server" Number="200" MinValue="0" MaxValue="1000" DisplayFormatString="C">
            <%--BeginHide--%>
            <CssClasses Control="ctrl-fixed-width-lg" />
            <%--EndHide--%>
        </dx:BootstrapSpinEdit>
    </demo:BootstrapDemoItem>
    <demo:BootstrapDemoItem runat="server" ID="CaptionAndHelpText">
        <dx:BootstrapSpinEdit ID="SpinEditCaptionAndHelpText" runat="server" Caption="Age" MinValue="18" MaxValue="100" HelpText="Enter your age">
            <%--BeginHide--%>
            <CssClasses Control="ctrl-fixed-width-lg" />
            <%--EndHide--%>
            <ValidationSettings RequiredField-IsRequired="true"></ValidationSettings>
        </dx:BootstrapSpinEdit>
    </demo:BootstrapDemoItem>
</asp:Content>

<%@ Page Title="" Language="C#" MasterPageFile="~/Shared/DemoLayout.master" AutoEventWireup="true" Inherits="DevExpress.Web.Demos.Bootstrap.Editors_TimeEdit" Codebehind="TimeEdit.aspx.cs" %>
<asp:Content ID="ContentHolder" ContentPlaceHolderID="Content" runat="server">
    <demo:BootstrapDemoItem runat="server" ID="DefaultTimeEdit">
        <dx:BootstrapTimeEdit ID="TimeEditDefault" runat="server" DateTime="1.1.2017 8:00">
            <%--BeginHide--%>
            <CssClasses Control="ctrl-fixed-width-lg" />
            <%--EndHide--%>
        </dx:BootstrapTimeEdit>
    </demo:BootstrapDemoItem>
    <demo:BootstrapDemoItem runat="server" ID="EditFormat">
        <dx:BootstrapTimeEdit ID="TimeEditEditFormat" runat="server" EditFormat="Custom" EditFormatString="MMMM dd, yyyy hh:mm tt" DateTime="1.1.2017 8:00">
            <%--BeginHide--%>
            <CssClasses Control="ctrl-fixed-width-lg" />
            <%--EndHide--%>
        </dx:BootstrapTimeEdit>
    </demo:BootstrapDemoItem>
    <demo:BootstrapDemoItem runat="server" ID="DisplayFormat">
        <dx:BootstrapTimeEdit ID="TimeEditDisplayFormat" runat="server" DateTime="1.1.2017 8:00" DisplayFormatString="f">
            <%--BeginHide--%>
            <CssClasses Control="ctrl-fixed-width-lg" />
            <%--EndHide--%>
        </dx:BootstrapTimeEdit>
    </demo:BootstrapDemoItem>
    <demo:BootstrapDemoItem runat="server" ID="NullText">
        <dx:BootstrapTimeEdit ID="TimeEditNullText" runat="server" NullText="Enter the taxi pick up time">
            <ClearButton DisplayMode="Always" />
            <%--BeginHide--%>
            <CssClasses Control="ctrl-fixed-width-lg" />
            <%--EndHide--%>
        </dx:BootstrapTimeEdit>
    </demo:BootstrapDemoItem>
    <demo:BootstrapDemoItem runat="server" ID="CaptionAndHelpText">
        <dx:BootstrapTimeEdit ID="TimeEditCaptionAndHelpText" runat="server" Caption="Appointment time" HelpText="Enter the appointment time" EditFormat="DateTime">
            <ClearButton DisplayMode="Always" />
            <ValidationSettings RequiredField-IsRequired="true"></ValidationSettings>
            <%--BeginHide--%>
            <CssClasses Control="ctrl-fixed-width-lg" />
            <%--EndHide--%>
        </dx:BootstrapTimeEdit>
    </demo:BootstrapDemoItem>
</asp:Content>

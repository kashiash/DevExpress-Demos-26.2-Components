<%@ Page Title="" Language="C#" MasterPageFile="~/Shared/DemoLayout.master" AutoEventWireup="true" Inherits="DevExpress.Web.Demos.Bootstrap.Editors_RadioButtonList" Codebehind="RadioButtonList.aspx.cs" %>
<asp:Content ID="ContentHolder" ContentPlaceHolderID="Content" runat="server">
    <demo:BootstrapDemoItem runat="server" ID="DefaultRadioButtonList">
        <dx:BootstrapRadioButtonList ID="RadioButtonListDefault" runat="server">
            <Items>
                <dx:BootstrapListEditItem Text="WinForms" Value="WinForms" />
                <dx:BootstrapListEditItem Text="ASP.NET" Value="ASP.NET" Selected="true" />
                <dx:BootstrapListEditItem Text="ASP.NET MVC" Value="ASP.NET MVC" />
                <dx:BootstrapListEditItem Text="WPF" Value="WPF" />
            </Items>
        </dx:BootstrapRadioButtonList>
    </demo:BootstrapDemoItem>
    <demo:BootstrapDemoItem runat="server" ID="RepeatColumns">
        <dx:BootstrapRadioButtonList ID="RadioButtonListRepeatColumns" runat="server" RepeatColumns="2">
            <%--BeginHide--%>
            <CssClasses Control="ctrl-fixed-width" />
            <%--EndHide--%>
            <Items>
                <dx:BootstrapListEditItem Text="WinForms" Value="WinForms" />
                <dx:BootstrapListEditItem Text="ASP.NET" Value="ASP.NET" Selected="true" />
                <dx:BootstrapListEditItem Text="ASP.NET MVC" Value="ASP.NET MVC" Selected="true" />
                <dx:BootstrapListEditItem Text="WPF" Value="WPF" />
            </Items>
        </dx:BootstrapRadioButtonList>
    </demo:BootstrapDemoItem>
    <demo:BootstrapDemoItem runat="server" ID="Badges">
        <dx:BootstrapRadioButtonList ID="BootstrapRadioButtonBadge" runat="server" Caption="Choose the test complexity:">
            <%--BeginHide--%>
            <CssClasses Control="ctrl-fixed-width" />
            <%--EndHide--%>
            <Items>
                <dx:BootstrapListEditItem Value="First level" Badge-Text="Beginner" />
                <dx:BootstrapListEditItem Value="Second level" Selected="true" Badge-Text="Intermediate" Badge-CssClass="bg-primary"/>
                <dx:BootstrapListEditItem Value="Third level" Badge-Text="Advanced" Badge-CssClass="bg-danger" />
            </Items>
        </dx:BootstrapRadioButtonList>
    </demo:BootstrapDemoItem>
</asp:Content>

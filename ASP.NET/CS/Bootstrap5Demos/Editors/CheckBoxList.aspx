<%@ Page Title="" Language="C#" MasterPageFile="~/Shared/DemoLayout.master" AutoEventWireup="true" Inherits="DevExpress.Web.Demos.Bootstrap.Editors_CheckBoxList" Codebehind="CheckBoxList.aspx.cs" %>
<asp:Content ID="ContentHolder" ContentPlaceHolderID="Content" runat="server">
    <demo:BootstrapDemoItem runat="server" ID="DefaultCheckBoxList">
        <dx:BootstrapCheckBoxList ID="CheckBoxListDefault" runat="server">
            <Items>
                <dx:BootstrapListEditItem Text="WinForms" Value="WinForms" />
                <dx:BootstrapListEditItem Text="ASP.NET" Value="ASP.NET" Selected="true" />
                <dx:BootstrapListEditItem Text="ASP.NET MVC" Value="ASP.NET MVC" Selected="true" />
                <dx:BootstrapListEditItem Text="WPF" Value="WPF" />
            </Items>
        </dx:BootstrapCheckBoxList>
    </demo:BootstrapDemoItem>
    <demo:BootstrapDemoItem runat="server" ID="RepeatColumns">
        <dx:BootstrapCheckBoxList ID="CheckBoxListRepeatColumns" runat="server" RepeatColumns="2">
            <%--BeginHide--%>
            <CssClasses Control="ctrl-fixed-width" />
            <%--EndHide--%>
            <Items>
                <dx:BootstrapListEditItem Text="WinForms" Value="WinForms" />
                <dx:BootstrapListEditItem Text="ASP.NET" Value="ASP.NET" Selected="true" />
                <dx:BootstrapListEditItem Text="ASP.NET MVC" Value="ASP.NET MVC" Selected="true" />
                <dx:BootstrapListEditItem Text="WPF" Value="WPF" />
            </Items>
        </dx:BootstrapCheckBoxList>
    </demo:BootstrapDemoItem>
    <demo:BootstrapDemoItem runat="server" ID="Badges">
        <dx:BootstrapCheckBoxList ID="CheckBoxListBadge" runat="server" Caption="Select ranges($):">
            <%--BeginHide--%>
            <CssClasses Control="ctrl-fixed-width" />
            <%--EndHide--%>
            <Items>
                <dx:BootstrapListEditItem Value="0-250"  Badge-Text="30" Badge-CssClass="bg-warning"/>
                <dx:BootstrapListEditItem Value="250-500" Selected="true"  Badge-Text="152" Badge-CssClass="bg-success" />
                <dx:BootstrapListEditItem Value="500-750" Selected="true" Badge-Text="25" Badge-CssClass="bg-warning"/>
                <dx:BootstrapListEditItem Value="750-1000" Badge-Text="0" />
                <dx:BootstrapListEditItem Value="1000+" Badge-Text="3" Badge-CssClass="bg-danger" />
            </Items>
        </dx:BootstrapCheckBoxList>
    </demo:BootstrapDemoItem>
</asp:Content>

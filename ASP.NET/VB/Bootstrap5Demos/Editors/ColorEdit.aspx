<%@ Page Title="" Language="vb" MasterPageFile="~/Shared/DemoLayout.master" AutoEventWireup="true" Inherits="DevExpress.Web.Demos.Bootstrap.Editors_ColorEdit" Codebehind="ColorEdit.aspx.vb" %>
<asp:Content ID="Content1" ContentPlaceHolderID="Content" runat="Server">
    <demo:BootstrapDemoItem runat="server" ID="DefaultColorEdit">
        <dx:BootstrapColorEdit ID="ColorEditDefault" runat="server" Color="Blue">
            <%--BeginHide--%>
            <CssClasses Control="ctrl-fixed-width-sm" />
            <%--EndHide--%>
        </dx:BootstrapColorEdit>
    </demo:BootstrapDemoItem>
    <demo:BootstrapDemoItem runat="server" ID="CustomColor">
        <dx:BootstrapColorEdit ID="ColorEditCustomColor" runat="server" Color="#EE82EE" EnableCustomColors="true">
            <%--BeginHide--%>
            <CssClasses Control="ctrl-fixed-width-sm" />
            <%--EndHide--%>
        </dx:BootstrapColorEdit>
    </demo:BootstrapDemoItem>
    <demo:BootstrapDemoItem runat="server" ID="NullText">
        <dx:BootstrapColorEdit ID="ColorEditNullText" runat="server" NullText="Select a color">
            <%--BeginHide--%>
            <CssClasses Control="ctrl-fixed-width-sm" />
            <%--EndHide--%>
        </dx:BootstrapColorEdit>
    </demo:BootstrapDemoItem>
    <demo:BootstrapDemoItem runat="server" ID="CaptionAndHelpText">
        <dx:BootstrapColorEdit ID="ColorEditCaptionAndHelpText" runat="server" Caption="Color" HelpText="Select a color">
            <%--BeginHide--%>
            <CssClasses Control="ctrl-fixed-width-sm" />
            <%--EndHide--%>
        </dx:BootstrapColorEdit>
    </demo:BootstrapDemoItem>
    <demo:BootstrapDemoItem runat="server" ID="Palletes">
        <dx:BootstrapColorEdit ID="ColorEditPallete" runat="server">
            <%--BeginHide--%>
            <CssClasses Control="ctrl-fixed-width-sm" />
            <%--EndHide--%>
        </dx:BootstrapColorEdit>
        <script runat="server">
            Protected Sub Page_Load(ByVal sender As Object, ByVal e As EventArgs)
                ColorEditPallete.Items.Clear()
                ColorEditPallete.Items.Add(System.Drawing.Color.FromArgb(86, 61, 124))
                ColorEditPallete.Items.Add(System.Drawing.Color.FromArgb(203, 189, 226))
                ColorEditPallete.Items.Add(System.Drawing.Color.FromArgb(229, 225, 234))
                ColorEditPallete.Items.Add(System.Drawing.Color.FromArgb(249, 249, 249))
                ColorEditPallete.Items.Add(System.Drawing.Color.FromArgb(255, 255, 255))
            End Sub
        </script>
    </demo:BootstrapDemoItem>
    <demo:BootstrapDemoItem runat="server" ID="AutomaticColor">
        <dx:BootstrapColorEdit ID="ColorEditAutomaticColor" runat="server" EnableAutomaticColorItem="true" AutomaticColor="#cecece" 
            AutomaticColorItemCaption="Automatic" AutomaticColorItemValue="Auto">
            <%--BeginHide--%>
            <CssClasses Control="ctrl-fixed-width-sm" />
            <%--EndHide--%>
        </dx:BootstrapColorEdit>
    </demo:BootstrapDemoItem>
</asp:Content>
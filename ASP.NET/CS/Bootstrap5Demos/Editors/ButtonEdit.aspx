<%@ Page Title="" Language="C#" MasterPageFile="~/Shared/DemoLayout.master" AutoEventWireup="true" Inherits="DevExpress.Web.Demos.Bootstrap.Editors_ButtonEdit" Codebehind="ButtonEdit.aspx.cs" %>
<asp:Content ID="ContentHolder" ContentPlaceHolderID="Content" runat="server">
    <demo:BootstrapDemoItem runat="server" ID="DefaultButtonEdit">
        <dx:BootstrapButtonEdit ID="ButtonEditDefault" runat="server" Text="Sample Text">
            <%--BeginHide--%>
            <CssClasses Control="ctrl-fixed-width-lg" />
            <%--EndHide--%>
            <ClientSideEvents ButtonClick="function(s,e) { dxbsDemo.showToast('The button has been clicked.'); }" />
            <Buttons>
                <dx:BootstrapEditButton />
            </Buttons>
        </dx:BootstrapButtonEdit>
    </demo:BootstrapDemoItem>
    <demo:BootstrapDemoItem runat="server" ID="ButtonsCollection">
        <dx:BootstrapButtonEdit ID="ButtonEditButtons" runat="server" Text="Sample Text">
            <%--BeginHide--%>
            <CssClasses Control="ctrl-fixed-width-lg" />
            <%--EndHide--%>
            <Buttons>
                <dx:BootstrapEditButton IconCssClass="fa fa-envelope" Position="Left" />
                <dx:BootstrapEditButton Text="Check email" />
            </Buttons>
            <ClientSideEvents ButtonClick="function(s, e) { dxbsDemo.showToast('The button ' + e.buttonIndex + ' has been clicked.'); }" />
        </dx:BootstrapButtonEdit>
    </demo:BootstrapDemoItem>
    <demo:BootstrapDemoItem runat="server" ID="ClearButton">
        <dx:BootstrapButtonEdit ID="ButtonEditClearButton" runat="server" Text="Sample Text">
            <%--BeginHide--%>
            <CssClasses Control="ctrl-fixed-width-lg" />
            <%--EndHide--%>
            <ClearButton DisplayMode="Always" />
            <ClientSideEvents ButtonClick="function(s,e) { dxbsDemo.showToast('The button has been clicked.'); }" />
            <Buttons>
                <dx:BootstrapEditButton />
            </Buttons>
        </dx:BootstrapButtonEdit>
    </demo:BootstrapDemoItem>
    <demo:BootstrapDemoItem runat="server" ID="NullText">
        <dx:BootstrapButtonEdit ID="ButtonEditNullText" runat="server" NullText="Enter Your Name">
            <%--BeginHide--%>
            <CssClasses Control="ctrl-fixed-width-lg" />
            <%--EndHide--%>
            <ClientSideEvents ButtonClick="function(s,e) { dxbsDemo.showToast('The button has been clicked.'); }" />
            <Buttons>
                <dx:BootstrapEditButton />
            </Buttons>
        </dx:BootstrapButtonEdit>
    </demo:BootstrapDemoItem>
    <demo:BootstrapDemoItem runat="server" ID="Mask">
        <dx:BootstrapButtonEdit ID="ButtonEditMask" runat="server">
            <%--BeginHide--%>
            <CssClasses Control="ctrl-fixed-width-lg" />
            <%--EndHide--%>
            <MaskSettings Mask="+1 (999) 000-0000" IncludeLiterals="None" ErrorText="Please input missing digits" />
            <ClientSideEvents ButtonClick="function(s,e) { dxbsDemo.showToast('The button has been clicked.'); }" />
            <Buttons>
                <dx:BootstrapEditButton />
            </Buttons>
        </dx:BootstrapButtonEdit>
    </demo:BootstrapDemoItem>
    <demo:BootstrapDemoItem runat="server" ID="DisplayFormat">
        <dx:BootstrapButtonEdit ID="ButtonEditDisplayFormat" runat="server" Text="12345" DisplayFormatString="[ 00 - 00 - 00 ]">
            <%--BeginHide--%>
            <CssClasses Control="ctrl-fixed-width-lg" />
            <%--EndHide--%>
            <ClientSideEvents ButtonClick="function(s,e) { dxbsDemo.showToast('The button has been clicked.'); }" />
            <Buttons>
                <dx:BootstrapEditButton />
            </Buttons>
        </dx:BootstrapButtonEdit>
    </demo:BootstrapDemoItem>
    <demo:BootstrapDemoItem runat="server" ID="CaptionAndHelpText">
        <dx:BootstrapButtonEdit ID="ButtonEditCaptionAndHelpText" runat="server" Caption="First Name" HelpText="Enter your first name">
            <%--BeginHide--%>
            <CssClasses Control="ctrl-fixed-width-lg" />
            <%--EndHide--%>
            <ValidationSettings RequiredField-IsRequired="true"></ValidationSettings>
            <ClientSideEvents ButtonClick="function(s,e) { dxbsDemo.showToast('The button has been clicked.');  }" />
            <Buttons>
                <dx:BootstrapEditButton />
            </Buttons>
        </dx:BootstrapButtonEdit>
    </demo:BootstrapDemoItem>
    <demo:BootstrapDemoItem runat="server" ID="RenderOption">
        <script>
            function OnButtonClick(s, e) {
                var buttonText = s.GetButton(e.buttonIndex).innerText;
                dxbsDemo.showToast((buttonText ? buttonText : "Option") + " button has been clicked");
            }
        </script>
        <dx:BootstrapButtonEdit ID="ButtonEditRenderOption" runat="server" Text="Sample Text" >
            <%--BeginHide--%>
            <CssClasses Control="ctrl-fixed-width-lg" />
            <%--EndHide--%>
            <ClientSideEvents ButtonClick="OnButtonClick" />
            <Buttons>
                <dx:BootstrapEditButton>
                    <SettingsBootstrap RenderOption="Primary" />
                </dx:BootstrapEditButton>
                <dx:BootstrapEditButton Text="Edit" Position="Left">
                    <SettingsBootstrap RenderOption="Warning" />
                </dx:BootstrapEditButton>
                <dx:BootstrapEditButton Text="Delete" Position="Left">
                    <SettingsBootstrap RenderOption="Danger" />
                </dx:BootstrapEditButton>
            </Buttons>
        </dx:BootstrapButtonEdit>
    </demo:BootstrapDemoItem>
</asp:Content>

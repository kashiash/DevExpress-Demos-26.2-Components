<%@ Page Title="" Language="C#" MasterPageFile="~/Shared/DemoLayout.master" AutoEventWireup="true" Inherits="DevExpress.Web.Demos.Bootstrap.Editors_Button" Codebehind="Button.aspx.cs" %>
<asp:Content ID="ContentHolder" ContentPlaceHolderID="Content" runat="server">
    <demo:BootstrapDemoItem runat="server" ID="DefaultButton">
        <dx:BootstrapButton ID="ButtonDefault" runat="server" Text="Button" AutoPostBack="false">
            <ClientSideEvents Click="function(s,e) { dxbsDemo.showToast('The button has been clicked.'); }" />
        </dx:BootstrapButton>
    </demo:BootstrapDemoItem>
    <demo:BootstrapDemoItem runat="server" ID="AutoPostBack">
        <dx:BootstrapButton ID="ButtonAutoPostBack" runat="server" Text="Submit" AutoPostBack="true">
        </dx:BootstrapButton>
    </demo:BootstrapDemoItem>
    <demo:BootstrapDemoItem runat="server" ID="RadioButtons">
        <div class="btn-group">
            <dx:BootstrapButton ID="ButtonRadio_1" runat="server" Text="Option 1" AutoPostBack="false" GroupName="Radio" Checked="true">
            </dx:BootstrapButton>
            <dx:BootstrapButton ID="ButtonRadio_2" runat="server" Text="Option 2" AutoPostBack="false" GroupName="Radio">
            </dx:BootstrapButton>
            <dx:BootstrapButton ID="ButtonRadio_3" runat="server" Text="Option 3" AutoPostBack="false" GroupName="Radio">
            </dx:BootstrapButton>
        </div>
    </demo:BootstrapDemoItem>
    <demo:BootstrapDemoItem runat="server" ID="RenderOption">
        <dx:BootstrapButton ID="ButtonRenderOption_Primary" runat="server" Text="Primary" AutoPostBack="false">
            <SettingsBootstrap RenderOption="Primary" />
        </dx:BootstrapButton>
        <dx:BootstrapButton ID="ButtonRenderOption_Secondary" runat="server" Text="Secondary" AutoPostBack="false">
            <SettingsBootstrap RenderOption="Secondary" />
        </dx:BootstrapButton>
        <dx:BootstrapButton ID="ButtonRenderOption_Success" runat="server" Text="Success" AutoPostBack="false">
            <SettingsBootstrap RenderOption="Success" />
        </dx:BootstrapButton>
        <dx:BootstrapButton ID="ButtonRenderOption_Danger" runat="server" Text="Danger" AutoPostBack="false">
            <SettingsBootstrap RenderOption="Danger" />
        </dx:BootstrapButton>
        <dx:BootstrapButton ID="ButtonRenderOption_Warning" runat="server" Text="Warning" AutoPostBack="false">
            <SettingsBootstrap RenderOption="Warning" />
        </dx:BootstrapButton>
        <dx:BootstrapButton ID="ButtonRenderOption_Info" runat="server" Text="Info" AutoPostBack="false">
            <SettingsBootstrap RenderOption="Info" />
        </dx:BootstrapButton>
        <dx:BootstrapButton ID="ButtonRenderOption_Light" runat="server" Text="Light" AutoPostBack="false">
            <SettingsBootstrap RenderOption="Light" />
        </dx:BootstrapButton>
        <dx:BootstrapButton ID="ButtonRenderOption_Dark" runat="server" Text="Dark" AutoPostBack="false">
            <SettingsBootstrap RenderOption="Dark" />
        </dx:BootstrapButton>
        <dx:BootstrapButton ID="ButtonRenderOption_Link" runat="server" Text="Link" AutoPostBack="false">
            <SettingsBootstrap RenderOption="Link" />
        </dx:BootstrapButton>
    </demo:BootstrapDemoItem>
    <demo:BootstrapDemoItem runat="server" ID="Badge">
        <script type="text/javascript">
            function onLikeClick(s, e) {
                var likes = parseInt(s.GetBadgeText());
                s.SetBadgeText(!isNaN(likes) ? likes + 1 : 1);
            }
        </script>
        <dx:BootstrapButton ID="ButtonBadge" runat="server" Text="Like" AutoPostBack="false">
            <Badge Text="99" IconCssClass="far fa-thumbs-up" />
            <ClientSideEvents Click="onLikeClick" />
            <SettingsBootstrap RenderOption="Info" />
        </dx:BootstrapButton>
    </demo:BootstrapDemoItem>
</asp:Content>

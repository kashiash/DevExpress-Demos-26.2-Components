<%@ Control Language="vb" AutoEventWireup="true" Inherits="DevExpress.Web.Demos.HeaderMenu" Codebehind="HeaderMenu.ascx.vb" %>
<div class="mainMenu">
    <dx:ASPxMenu ID="mainMenu" runat="server" Theme="Moderno" DataSourceID="siteMapDataSource" SelectParentItem="true">
        <RootItemSubMenuOffset FirstItemY="1" />
        <ClientSideEvents ItemClick="OnMenuItemClick" />
    </dx:ASPxMenu>
</div>
<dx:ASPxSiteMapDataSource ID="siteMapDataSource" runat="server" SiteMapFileName="~/web.sitemap">
</dx:ASPxSiteMapDataSource>
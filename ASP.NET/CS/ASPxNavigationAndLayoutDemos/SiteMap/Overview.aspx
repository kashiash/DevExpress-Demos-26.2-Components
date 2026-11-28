<%@ Page Language="C#" MasterPageFile="~/Site.master" AutoEventWireup="true"%>
<asp:Content ID="Content" ContentPlaceHolderID="OverviewDemoContentHolder" runat="Server">
    <dx:ASPxSiteMapControl ID="SiteMapControl" runat="server" DataSourceID="SiteMapDataSource">
    </dx:ASPxSiteMapControl>
    <dx:ASPxSiteMapDataSource ID="SiteMapDataSource" runat="server" SiteMapFileName="~/App_Data/SiteMap/Overview.sitemap" />
</asp:Content>

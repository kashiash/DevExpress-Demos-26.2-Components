<%@ Page Language="C#" MasterPageFile="~/Site.master" AutoEventWireup="true"
    Inherits="DevExpress.Web.Demos.SiteMap_CompositeSiteMap" Codebehind="Categorized.aspx.cs" %>
<asp:Content ID="Content1" ContentPlaceHolderID="ContentHolder" runat="Server">
    <dx:ASPxSiteMapControl ID="SiteMapControl" runat="server" DataSourceID="SiteMapDataSource"
        Categorized="True" RepeatDirection="Horizontal" EnableTheming="False"
        CssFilePath="~/SiteMap/Resources/MultiColumnCategorized/styles.css" CssPostfix="MultiColumn" Width="100%"
        CssClass="horizontal-center-aligned">
        <Columns>
            <dx:SiteMapColumn />
            <dx:SiteMapColumn />
            <dx:SiteMapColumn />
            <dx:SiteMapColumn />
        </Columns>
        <LevelProperties>
            <dx:LevelProperties>
                <ChildNodesPaddings PaddingBottom="13px" PaddingTop="0px" />
            </dx:LevelProperties>
            <dx:LevelProperties BulletStyle="None">
                <ChildNodesPaddings PaddingLeft="0px" PaddingTop="9px" />
            </dx:LevelProperties>
            <dx:LevelProperties ImageSpacing="4px" NodeSpacing="4px" VerticalAlign="Middle">
                <Image Url="~/SiteMap/Resources/MultiColumnCategorized/csmBullet.gif" Width="3px" />
            </dx:LevelProperties>
        </LevelProperties>
        <ColumnSeparatorStyle Width="10px">
            <Paddings Padding="0px" />
        </ColumnSeparatorStyle>
    </dx:ASPxSiteMapControl>
    <dx:ASPxSiteMapDataSource ID="SiteMapDataSource" runat="server" SiteMapFileName="~/App_Data/SiteMap/CategorizedData.sitemap" />
</asp:Content>

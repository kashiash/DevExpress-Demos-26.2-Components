<%@ Page Title="" Language="C#" MasterPageFile="~/Site.master" AutoEventWireup="true" Inherits="DevExpress.Web.Demos.TreeView_EnableCallbacks" Codebehind="EnableCallbacks.aspx.cs" %>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentHolder" runat="Server">
    <dx:ASPxTreeView ID="treeView" runat="server" EnableCallBacks="true" EnableHotTrack="false"
        DataSourceID="SiteMapDataSource">
    </dx:ASPxTreeView>
    <dx:ASPxSiteMapDataSource ID="SiteMapDataSource" runat="server" SiteMapFileName="~/App_Data/SiteMap/Feature.sitemap" />
</asp:Content>

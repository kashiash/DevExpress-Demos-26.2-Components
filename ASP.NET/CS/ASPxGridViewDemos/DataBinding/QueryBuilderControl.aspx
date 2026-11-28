<%@ Page Language="C#" MasterPageFile="~/Site.master" AutoEventWireup="true" Inherits="DevExpress.Web.Demos.DataBinding_QueryBuilderControl" Codebehind="QueryBuilderControl.aspx.cs" %>
<asp:Content ContentPlaceHolderID="CustomHeadHolder" runat="Server">
    <style>
        .textAlignLeft {
            text-align: left;
        }
    </style>
    <link rel="stylesheet" type="text/css" href="<%= Page.ResolveClientUrl("~/Content/RunQueryBuilder.css") %>" />
</asp:Content>
<asp:Content ContentPlaceHolderID="TopRightMenuRegion" runat="server">
    <dx:ShowQueryBuilderButtonControl ID="showQueryBuilderButton" runat="server" />
</asp:Content>
<asp:Content ContentPlaceHolderID="ContentHolder" runat="Server">
    <dx:ASPxGridView ID="grid" runat="server" Styles-Cell-CssClass="textAlignLeft" ClientInstanceName="grid" 
        Width="100%" OnDataBound="grid_DataBound" DataSourceID="NorthwindDataSource">
        <SettingsBehavior AllowEllipsisInText="true" AllowSort="false" />
        <SettingsResizing ColumnResizeMode="Control" />
    </dx:ASPxGridView>
    <asp:SqlDataSource ID="NorthwindDataSource" runat="server" OnInit="NorthwindDataSource_Init" />
</asp:Content>

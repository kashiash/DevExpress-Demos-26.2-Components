<%@ Page Language="C#" MasterPageFile="~/Site.master" AutoEventWireup="true"
    Inherits="DevExpress.Web.Demos.TabControl_DataBinding" Codebehind="DataBinding.aspx.cs" %>
<asp:Content ID="localCss" ContentPlaceHolderID="CustomHeadHolder" runat="server">
    <style type="text/css">
        .dxtcFixed {
            max-width: 680px;
        }
    </style>
</asp:Content>
<asp:Content ID="Content1" ContentPlaceHolderID="ContentHolder" runat="Server">
    <dx:ASPxTabControl ID="tcDemos" runat="server" NavigateUrlField="id" NavigateUrlFormatString="?id={0}" Width="100%"
        DataSourceID="XmlDataSource1" CssClass="dxtcAligned dxtcFixed horizontal-center-aligned" EnableTabScrolling="true">
    </dx:ASPxTabControl>
    <asp:XmlDataSource ID="XmlDataSource1" runat="server" DataFile="~/App_Data/Platforms.xml"
        XPath="//product"></asp:XmlDataSource>
</asp:Content>

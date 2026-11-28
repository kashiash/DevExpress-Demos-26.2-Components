<%@ Page Language="C#" MasterPageFile="~/Site.master" AutoEventWireup="true"
    Inherits="DevExpress.Web.Demos.Ribbon_DataBinding" Codebehind="DataBinding.aspx.cs" %>
<asp:Content ID="Content1" ContentPlaceHolderID="ContentHolder" runat="Server">
    <dx:ASPxRibbon ID="Ribbon" runat="server" DataSourceID="RibbonDataSource" Width="100%" />
    <asp:XmlDataSource ID="RibbonDataSource" runat="server" DataFile="~/App_Data/Ribbon/MathInterface.xml" XPath="/MathInterface/*"></asp:XmlDataSource>
</asp:Content>

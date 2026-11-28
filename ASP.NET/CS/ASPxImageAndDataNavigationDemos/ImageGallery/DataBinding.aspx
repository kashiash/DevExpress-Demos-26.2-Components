<%@ Page Language="C#" MasterPageFile="~/Site.master" AutoEventWireup="true" Inherits="DevExpress.Web.Demos.ImageGallery_DataBinding" Codebehind="DataBinding.aspx.cs" %>
<asp:Content ContentPlaceHolderID="ContentHolder" runat="server">
    <asp:XmlDataSource ID="xmlImages" runat="server" DataFile="~/App_Data/ImageGallery/cities.xml" XPath="//items/*" />
    <dx:ASPxImageGallery ID="imageGallery" runat="server"  ClientInstanceName="imageGallery" DataSourceID="xmlImages" FullscreenViewerThumbnailUrlField="ThumbnailUrl" ThumbnailUrlField="MediumImageUrl" EnableViewState="False" />
</asp:Content>

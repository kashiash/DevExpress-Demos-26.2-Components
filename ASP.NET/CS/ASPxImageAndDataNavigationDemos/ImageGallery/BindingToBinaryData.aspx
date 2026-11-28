<%@ Page Language="C#" MasterPageFile="~/Site.master" AutoEventWireup="true" Inherits="DevExpress.Web.Demos.ImageGallery_BinaryData" Codebehind="BindingToBinaryData.aspx.cs" %>
<asp:Content ContentPlaceHolderID="ContentHolder" runat="server">
    <dx:ASPxImageGallery ID="imageGallery" runat="server" DataSourceID="ImagesDataSource" EnableViewState="false" ImageContentBytesField="Picture" AllowPaging="false">
        <SettingsFolder ImageCacheFolder="~\Thumb\" />
        <SettingsFullscreenViewer NavigationBarVisibility="Always" />
    </dx:ASPxImageGallery>
    <ef:EntityDataSource ID="ImagesDataSource" runat="server" ContextTypeName="DevExpress.Web.Demos.BinaryImagesContext" EntitySetName="BinaryImages" />
</asp:Content>

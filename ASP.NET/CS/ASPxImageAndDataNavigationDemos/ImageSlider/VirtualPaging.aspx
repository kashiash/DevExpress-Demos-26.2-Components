<%@ Page Language="C#" MasterPageFile="~/Site.master" AutoEventWireup="true"
    Inherits="DevExpress.Web.Demos.ImageSlider_VirtualPaging" Codebehind="VirtualPaging.aspx.cs" %>
<asp:Content ContentPlaceHolderID="CustomHeadHolder" runat="server">
    <style type="text/css">
        .overlay {
            background-color: #000;
            height: 100%;
        }
        .itemimg {
            width: 100%;
            height: 100%;
            object-fit: cover;
            opacity: 0.35;
        }
        .itemnum {
            position: absolute;
            top: calc(50% - 0.6em);
            left: 0;
            width: 100%;
            text-align: center;
            color: #fff !important;
        }
    </style>
</asp:Content>
<asp:Content ContentPlaceHolderID="ContentHolder" runat="server">
    <dx:ASPxImageSlider ID="ASPxImageSlider1" runat="server" Width="100%" EnableTheming="false">
        <SettingsBehavior EnableVirtualPaging="true" VirtualPagingItemsPerRequest="30" />
        <ClientSideEvents ItemLoadedOnCallback="function(s, e) { DXImagesVirtualPagingContainer.Trace(s, e) }" 
            Init="function(s, e) { DXImagesVirtualPagingContainer.InitTrace(s, e); }" />
        <Styles Thumbnail-ImageHeight="90px" />
        <ItemTemplate>
            <div class="overlay">
                <dx:ASPxImage runat="server" ImageUrl='<%# Container.Item.ImageUrl %>' CssClass="itemimg" />
                <dx:ASPxLabel runat="server" Text='<%# Container.Item.Index %>' Font-Size="80px" CssClass="itemnum" />
            </div>
        </ItemTemplate>
        <ItemThumbnailTemplate>
            <div class="overlay">
                <dx:ASPxImage runat="server" ImageUrl='<%# Container.Item.ThumbnailUrl %>' CssClass="itemimg" />
                <dx:ASPxLabel runat="server" Text='<%# Container.Item.Index %>' Font-Size="40px" CssClass="itemnum" />
            </div>
        </ItemThumbnailTemplate>
    </dx:ASPxImageSlider>
    <dx:ImagesVirtualPagingMonitor runat="server" ID="ImagesVirtualPagingMonitor" MaxWidth="642" />
</asp:Content>

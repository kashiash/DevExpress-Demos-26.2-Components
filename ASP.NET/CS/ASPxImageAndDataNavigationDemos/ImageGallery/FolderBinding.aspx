<%@ Page Language="C#" MasterPageFile="~/Site.master" AutoEventWireup="true" Inherits="DevExpress.Web.Demos.ImageGallery_FolderBinding" Codebehind="FolderBinding.aspx.cs" %>
<asp:Content ID="ControlTopOptions" ContentPlaceHolderID="ControlOptionsTopHolder" runat="server">
    <div class="options">
        <div class="options-item">
            <dx:ASPxComboBox ID="cbSelectFolder" runat="server" AutoPostBack="True" SelectedIndex="0" Caption="Select Folder">
                <Items>
                    <dx:ListEditItem Selected="True" Text="Landscapes" Value="~\Content\Images\landscapes\" />
                    <dx:ListEditItem Text="People" Value="~\Content\Images\people\" />
                    <dx:ListEditItem Text="Photo Gallery" Value="~\Content\Images\photo_gallery\" />
                </Items>
            </dx:ASPxComboBox>
        </div>
        <div class="options-item">
            <dx:ASPxCheckBox ID="chWatermark" runat="server" AutoPostBack="true" Text="Apply watermark" />
        </div>
    </div>
</asp:Content>
<asp:Content ID="Content1" ContentPlaceHolderID="ContentHolder" runat="Server">
    <dx:ASPxImageGallery ID="imageGallery" runat="server" Width="100%" />
</asp:Content>

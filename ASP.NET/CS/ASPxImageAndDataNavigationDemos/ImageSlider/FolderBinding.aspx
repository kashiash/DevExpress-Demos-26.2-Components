<%@ Page Language="C#" MasterPageFile="~/Site.master" AutoEventWireup="true"
    Inherits="DevExpress.Web.Demos.ImageSlider_FolderBinding" Codebehind="FolderBinding.aspx.cs" %>
<asp:Content ContentPlaceHolderID="ControlOptionsTopHolder" runat="server">
    <div class="options">
        <div class="options-item">
            <dx:ASPxComboBox ID="cbSelectFolder" runat="server" AutoPostBack="True" OnSelectedIndexChanged="cbSelectFolder_SelectedIndexChanged"
                SelectedIndex="0" Caption="Select Folder">
                <RootStyle CssClass="OptionsBottomMargin" />
                <Items>
                    <dx:ListEditItem Selected="True" Text="Landscapes" Value="~\Content\Images\landscapes\" />
                    <dx:ListEditItem Text="People" Value="~\Content\Images\people\" />
                    <dx:ListEditItem Text="Photo Gallery" Value="~\Content\Images\photo_gallery\" />
                </Items>
            </dx:ASPxComboBox>
        </div>
    </div>
</asp:Content>
<asp:Content ContentPlaceHolderID="ContentHolder" runat="server">
    <dx:ASPxImageSlider ID="ASPxImageSlider1" runat="server" EnableTheming="false" />
</asp:Content>

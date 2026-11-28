<%@ Page Title="" Language="C#" MasterPageFile="~/Site.master" AutoEventWireup="true" Inherits="DevExpress.Web.Demos.ImageSlider_NavigationBarMode" Codebehind="NavigationBarMode.aspx.cs" %>
<asp:Content ContentPlaceHolderID="CustomHeadHolder" runat="server">
    <link href="css/NavigationBarMode.css" rel="Stylesheet" type="text/css" />
    <style>
        .CustomBottomMargin 
        {
            margin-bottom: 5px;
        }
    </style>
</asp:Content>
<asp:Content ContentPlaceHolderID="ControlOptionsTopHolder" runat="server">
    <div class="options">
        <div class="options-item">
            <dx:ASPxComboBox runat="server" ID="ddlItemCount" AutoPostBack="True" SelectedIndex="1" ValueType="System.Int32" Width="50" Caption="VisibleItemCount" >
                <RootStyle CssClass="CustomBottomMargin" />
                <Items>
                    <dx:ListEditItem Value="3" Text="3" />
                    <dx:ListEditItem Value="5" Text="5" />
                </Items>
            </dx:ASPxComboBox>
        </div>
    </div>
</asp:Content>
<asp:Content ContentPlaceHolderID="ContentHolder" runat="server">
    <dx:ASPxImageSlider ID="ImageSlider" runat="server" DataSourceID="xmlItems" EnableViewState="False" EnableTheming="False" ShowImageArea="false">
        <ItemThumbnailTemplate>
            <a class="url" href='<%# Container.EvalDataItem("Link") %>' target="_blank">
                <dx:ASPxImage runat="server" ImageUrl='<%# Container.EvalDataItem("ImageUrl") %>' AlternateText='<%# Container.EvalDataItem("Name") %>' ShowLoadingImage="true" />
                <span class="name"><%# Container.EvalDataItem("Name") %></span>
            </a>
        </ItemThumbnailTemplate>
        <SettingsBehavior ExtremeItemClickMode="Select" />
        <SettingsNavigationBar ThumbnailsModeNavigationButtonVisibility="Always" ThumbnailsNavigationButtonPosition="Outside" PagingMode="Single" />
    </dx:ASPxImageSlider>
    <asp:XmlDataSource ID="xmlItems" runat="server" DataFile="~/App_Data/ImageSlider/persons.xml" XPath="//items/*" />
</asp:Content>

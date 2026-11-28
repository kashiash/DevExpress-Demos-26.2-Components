<%@ Page Language="C#" MasterPageFile="~/Site.master" AutoEventWireup="true"
    Inherits="DevExpress.Web.Demos.SiteMap_DataBinding" Codebehind="DataBinding.aspx.cs" %>
<asp:Content ID="ControlTopOptions" ContentPlaceHolderID="ControlOptionsTopHolder" runat="server">
    <div class="options">
        <div class="options-item">
            <dx:ASPxComboBox ID="SiteMapProviderComboBox" runat="server" AutoPostBack="True" 
                Caption="SiteMapProvider" SelectedIndex="0" Width="170px">
                <Items>
                    <dx:ListEditItem Text="ProductsSiteMapProvider" Value="ProductsSiteMapProvider" />
                    <dx:ListEditItem Text="MenuSiteMapProvider" Value="MenuSiteMapProvider" />
                </Items>
            </dx:ASPxComboBox>
        </div>
        <div class="options-item">
            <dx:ASPxComboBox ID="StartingNodeUrlComboBox" runat="server" AutoPostBack="True" 
                Caption="StartingNodeUrl" SelectedIndex="0" Width="170px">
                <Items>
                    <dx:ListEditItem Value="" Text=" " />
                </Items>
            </dx:ASPxComboBox>
        </div>
        <div class="options-item">
            <dx:ASPxCheckBox ID="ShowStartingNodeCheckBox" runat="server" AutoPostBack="true" Checked="True" Text="ShowStartingNode"/>
        </div>
    </div>
</asp:Content>
<asp:Content ID="Content1" ContentPlaceHolderID="ContentHolder" runat="Server">
    <dx:ASPxSiteMapControl ID="SiteMapControl" runat="server" DataSourceID="SiteMapDataSource"
        EnableViewState="False" Width="100%" >
    </dx:ASPxSiteMapControl>
    <dx:ASPxSiteMapDataSource ID="SiteMapDataSource" runat="server" SiteMapProvider="ProductsSiteMapProvider" />
</asp:Content>

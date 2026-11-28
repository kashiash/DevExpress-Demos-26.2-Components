<%@ Page Language="C#" MasterPageFile="~/Site.master" AutoEventWireup="true"
    Inherits="DevExpress.Web.Demos.SiteMap_FlowLayout" Codebehind="FlowLayout.aspx.cs" %>
<asp:Content ID="ControlTopOptions" ContentPlaceHolderID="ControlOptionsTopHolder" runat="server">
    <div class="options">
        <div class="options-item">
            <dx:ASPxComboBox ID="MaximumDisplayItemsComboBox" runat="server" Caption="Display SubItems"
                AutoPostBack="True" SelectedIndex="1" OnSelectedIndexChanged="MaximumDisplayItemsComboBox_SelectedIndexChanged">
                <RootStyle CssClass="CustomBottomMargin"></RootStyle>
                <Items>
                    <dx:ListEditItem Text="5" Value="5" />
                    <dx:ListEditItem Text="10" Value="10" />
                    <dx:ListEditItem Text="All" Value="20" />
                </Items>
            </dx:ASPxComboBox>
        </div>
    </div>
</asp:Content>
<asp:Content ID="Content1" ContentPlaceHolderID="ContentHolder" runat="Server">
    <dx:ASPxSiteMapControl ID="SiteMapControl" runat="server" DataSourceID="SiteMapDataSource" 
        SkinID="None" BackColor="Transparent" MaximumDisplayLevels="2" FlowLayoutLevel="1" Width="100%">
        <LevelProperties>
            <dx:LevelProperties Font-Bold="True" Font-Names="Arial" Font-Size="16px" ForeColor="#0505D6"
                NodeSpacing="13px">
                <ChildNodesPaddings PaddingBottom="0px" PaddingLeft="0px" PaddingTop="0px" />
                <NodePaddings Padding="0px" />
                <BorderBottom BorderStyle="None" />
            </dx:LevelProperties>
            <dx:LevelProperties Font-Names="Arial" Font-Size="11px" Font-Underline="False" ForeColor="#0505D6"
                Wrap="True">
            </dx:LevelProperties>
        </LevelProperties>
        <LinkStyle Color="#0000DE" VisitedColor="#683399">
            <Font Underline="True"></Font>
        </LinkStyle>
        <Border BorderStyle="None" />
        <Paddings PaddingLeft="0px" PaddingRight="0px" />
    </dx:ASPxSiteMapControl>
    <dx:ASPxSiteMapDataSource ID="SiteMapDataSource" runat="server" SiteMapFileName="~/App_Data/SiteMap/FlowLayout.sitemap" />
</asp:Content>

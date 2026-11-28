<%@ Page Language="C#" MasterPageFile="~/Site.master" AutoEventWireup="true"
    Inherits="DevExpress.Web.Demos.Menu_Templates" Codebehind="Templates.aspx.cs" %>
<asp:Content runat="server" ContentPlaceHolderID="CustomHeadHolder">
    <style>
        .title {
            font-size: 10px;
            color: #003399;
            font-weight: bold;
        }
        .button > div:first-child {
            float: left;
            margin: 4px 5px;
        }
        .button > div:last-child {
            float: right;
        }
        .dxm-popup {
            white-space: nowrap !important;
            color: black;
            font-family: Verdana;
            font-size: 10px;
            padding: 8px;
        }
    </style>
</asp:Content>
<asp:Content ID="Content1" ContentPlaceHolderID="ContentHolder" runat="Server">
    <dx:ASPxMenu ID="ASPxMenu1" runat="server" BorderBetweenItemAndSubMenu="HideRootOnly" EnableViewState="False" EnableClientSideAPI="true" AutoSeparators="None" ShowSubMenuShadow="true"
        ItemImagePosition="Right" ShowPopOutImages="True">
        <SubMenuStyle GutterWidth="0px" />
        <Items>
            <dx:MenuItem Text="SubMenu Template" Name="submenu">
                <Items>
                    <dx:MenuItem />
                </Items>
                <SubMenuTemplate>
                    <dx:ASPxSiteMapControl EnableViewState="False" ID="ASPxSiteMapControl1" runat="server" DataSourceID="ASPxSiteMapDataSource1">
                        <Columns>
                            <dx:SiteMapColumn />
                            <dx:SiteMapColumn />
                            <dx:SiteMapColumn />
                        </Columns>
                    </dx:ASPxSiteMapControl>
                    <dx:ASPxSiteMapDataSource ID="ASPxSiteMapDataSource1" runat="server" SiteMapProvider="MenuSiteMapProvider" />
                </SubMenuTemplate>
            </dx:MenuItem>
            <dx:MenuItem Text="Item Template" Name="item">
                <Items>
                    <dx:MenuItem Text="ASP.NET" Name="aspdotnet">
                        <Template>
                            <span class="title">News</span>
                            <dx:ASPxCheckBox EnableViewState="False" Checked="true" ID="CheckBox1" runat="server" Text='<%# Container.Item.Text %>' />
                        </Template>
                    </dx:MenuItem>
                    <dx:MenuItem Text="Announcements" Name="announcements">
                        <Template>
                            <dx:ASPxCheckBox EnableViewState="false" ID="CheckBox2" runat="server" Text='<%# Container.Item.Text %>' />
                        </Template>
                    </dx:MenuItem>
                    <dx:MenuItem Text="Building Controls" Name="building">
                        <Template>
                            <dx:ASPxCheckBox EnableViewState="false" ID="CheckBox3" runat="server" Text='<%# Container.Item.Text %>' />
                        </Template>
                    </dx:MenuItem>
                    <dx:MenuItem Text="Graphic Designer" Name="graphic">
                        <Template>
                            <dx:ASPxCheckBox EnableViewState="false" ID="CheckBox4" runat="server" Text="<%# Container.Item.Text %>" />
                        </Template>
                    </dx:MenuItem>
                    <dx:MenuItem Text="Web Controls" Name="webcontrols">
                        <Template>
                            <dx:ASPxCheckBox EnableViewState="false" Checked="true" ID="CheckBox5" runat="server" Text="<%# Container.Item.Text %>" />
                        </Template>
                    </dx:MenuItem>
                    <dx:MenuItem Text="Web Services" Name="webservices">
                        <Template>
                            <dx:ASPxCheckBox EnableViewState="false" ID="CheckBox6" runat="server" Text="<%# Container.Item.Text %>" />
                        </Template>
                    </dx:MenuItem>
                    <dx:MenuItem Text="Email" Name="email" BeginGroup="true">
                        <Template>
                            <span class="title">
                                <%# Container.Item.Text %>
                            </span>
                            <div class="button">
                                <div>
                                    <dx:ASPxTextBox ID="TextBox1" runat="server" EnableViewState="false" />
                                </div>
                                <div>
                                    <dx:ASPxButton ID="Button1" runat="server" EnableViewState="False" Text="Subscribe" AutoPostBack="False">
                                        <ClientSideEvents Click="function(s, e) { ASPxClientMenuBase.GetMenuCollection().HideAll(); }" />
                                    </dx:ASPxButton>
                                </div>
                            </div>
                        </Template>
                    </dx:MenuItem>
                </Items>
            </dx:MenuItem>
        </Items>
    </dx:ASPxMenu>
</asp:Content>

<%@ Page Language="C#" MasterPageFile="~/Site.master" AutoEventWireup="true"
    Inherits="DevExpress.Web.Demos.NavBar_DataBinding" Codebehind="DataBinding.aspx.cs" %>
<asp:Content runat="server" ContentPlaceHolderID="CustomHeadHolder">
    <style>
        .x-path {
            margin-top: 5px;
        }
        .x-path > span:first-child {
            margin-right: 10px;
        }
        .dxnbSys {
            padding: 0 !important;
        }
        .settings {
            margin-bottom: 15px;
        }
        .dxTheme-Office365Dark .navBarItem img {
            background-color: white;
        }
    </style>
</asp:Content>
<asp:Content ID="Content1" ContentPlaceHolderID="ContentHolder" runat="Server">
    <div class="settings">
        <dx:ASPxComboBox SelectedIndex="0" Width="100%" ID="ddlXPath" runat="server" AutoPostBack="True" Caption="Filter:">
            <Items>
                <dx:ListEditItem Value="/Cameras/*" Text="All" />
                <dx:ListEditItem Value="/Cameras/*[@Text='Canon']" Text="Canon" />
                <dx:ListEditItem Value="/Cameras/*[@Text='Nikon']" Text="Nikon" />
                <dx:ListEditItem Value="/Cameras/*[@Text='Olympus']" Text="Olympus" />
                <dx:ListEditItem Value="/Cameras/*[@Text='Sony']" Text="Sony" />
                <dx:ListEditItem Value="/Cameras/*[@Text='Pentax']" Text="Pentax" />
            </Items>
        </dx:ASPxComboBox>
        <div class="x-path">
            <dx:ASPxLabel runat="server" Text="XPath:" />
            <dx:ASPxLabel ID="lblXPath" runat="server" />
        </div>
    </div>
    <dx:ASPxNavBar ID="ASPxNavBar1" runat="server" Width="100%" DataSourceID="XmlDataSource1" EnableViewState="False" AutoCollapse="True" EncodeHtml="False" AllowSelectItem="True">
        <GroupHeaderStyle HorizontalAlign="Left" />
        <ItemStyle HorizontalAlign="Left" CssClass="navBarItem" />
        <ItemTextTemplate>
            <span style="vertical-align: top; display: inline-block; margin: 4px 0 0 4px">
                <dx:ASPxLabel ID="lblModel" runat="server" Font-Bold="True" Text='<%# Container.EvalDataItem("Model") %>' />
                <br />
                <dx:ASPxLabel ID="lblPixels" runat="server" Text='<%# Container.EvalDataItem("Pixels") %>' />
                <dx:ASPxLabel ID="Label3" runat="server" Text="million pixels" />
            </span>
        </ItemTextTemplate>
    </dx:ASPxNavBar>
    <asp:XmlDataSource ID="XmlDataSource1" runat="server" DataFile="~/App_Data/NavBar/Cameras.xml"
        XPath="/Cameras/*" />
</asp:Content>

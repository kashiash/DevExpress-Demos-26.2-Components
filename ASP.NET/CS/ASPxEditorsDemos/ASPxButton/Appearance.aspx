<%@ Page Language="C#" MasterPageFile="~/Site.master" AutoEventWireup="true"
    Inherits="DevExpress.Web.Demos.ASPxButton_Appearance" Codebehind="Appearance.aspx.cs" %>
<asp:Content ID="Content2" ContentPlaceHolderID="CustomHeadHolder" runat="server">
    <link rel="stylesheet" type="text/css" href="Css/Appearance.css" />
    <style>
        .container {
            display: table;
            margin-bottom: 34px;
        }
        .editor {
            width:300px;
            padding-bottom: 16px;
        }
        .content {           
            vertical-align:middle; 
            line-height: 150%;
        }
        @media(min-width:620px) {
            .editor, .content {
                display: table-cell;
            }            
        }
    </style>
</asp:Content>
<asp:Content ID="Content1" ContentPlaceHolderID="ContentHolder" runat="server">
    <div class="container">
        <div class="editor">
            <dx:ASPxButton ID="btnImageAndText" runat="server" 
                Width="164px" Text="Button" AutoPostBack="false">
            </dx:ASPxButton>
        </div>
        <div class="content">
            RenderMode = "Button"<br />
            Text = "Button"
        </div>
    </div>
    <div class="container">
        <div class="editor">
            <dx:ASPxButton ID="ASPxButton1" runat="server" RenderMode="Danger"
                Width="164px" Text="Delete" AutoPostBack="false">
            </dx:ASPxButton>
        </div>
        <div class="content">
            RenderMode = "Danger"<br />
            Text = "Delete"
        </div>
    </div>
    <div class="container">
        <div class="editor">
            <dx:ASPxButton ID="ASPxButton2" runat="server" RenderMode="Outline"
                Width="164px" Text="Outline" AutoPostBack="false">
            </dx:ASPxButton>
        </div>
        <div class="content">
            RenderMode = "Outline"<br />
            Text = "Outline"
        </div>
    </div>
    <div class="container">
        <div class="editor">
            <dx:ASPxButton ID="ASPxButton3" runat="server" RenderMode="Secondary"
                Width="164px" Text="Secondary" AutoPostBack="false">
            </dx:ASPxButton>
        </div>
        <div class="content">
            RenderMode = "Secondary"<br />
            Text = "Secondary"
        </div>
    </div>
    <div class="container">
        <div class="editor">
            <dx:ASPxButton ID="btnLinkImageAndText" runat="server" RenderMode="Link"
                Text="Link" AutoPostBack="false">
            </dx:ASPxButton>
        </div>
        <div class="content">
            RenderMode = "Link"<br />
            Text = "Link"
        </div>
    </div>
    <div class="container">
        <div class="editor">
            <dx:ASPxButton ID="ASPxButton4" runat="server" Text="New Item" AutoPostBack="false" RenderMode="Link" ImagePosition="Right" />
        </div>
        <div class="content">
            RenderMode = "Link"<br />
            Text = "New Item"<br />
            Image.IconID = "actions_additem_16x16gray"<br />
            ImagePosition = "Right"
        </div>
    </div>
    <div class="container">
        <div class="editor">
            <dx:ASPxButton ID="btnBlueBall" runat="server" AutoPostBack="False" AllowFocus="False" RenderMode="Link">
                <Image>
                    <SpriteProperties CssClass="blueBall" HottrackedCssClass="blueBallHottracked" PressedCssClass="blueBallPressed" />
                </Image>
            </dx:ASPxButton>
        </div>
        <div class="content">
            RenderMode = "Link"<br />
            Image.SpriteProperties.CssClass = "blueBall"<br />
            Image.SpriteProperties.HottrackedCssClass = "blueBallHottracked"<br />
            Image.SpriteProperties.PressedCssClass = "blueBallPressed"
        </div>
    </div>
    <div class="container">
        <div class="editor">
            <dx:ASPxButton ID="btnNative" runat="server" Native="True"
                Width="164px" Text="Native" AutoPostBack="false">
            </dx:ASPxButton>
        </div>
        <div class="content">
            Native = "True"<br />
            Text = "Native"
        </div>
    </div>
</asp:Content>

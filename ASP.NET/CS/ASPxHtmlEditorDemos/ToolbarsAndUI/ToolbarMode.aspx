<%@ Page Title="" Language="C#" MasterPageFile="~/Site.master" AutoEventWireup="true" Inherits="DevExpress.Web.Demos.Features_ToolbarMode" Codebehind="ToolbarMode.aspx.cs" %>
<asp:Content runat="server" ContentPlaceHolderID="ControlOptionsTopHolder">
    <div class="options">
        <div class="options-item">
            <dx:ASPxComboBox ID="cbToolbarMode" runat="server" AutoPostBack="True" Width="140px" Caption="Toolbar Mode">
                <Items>
                    <dx:ListEditItem Text="Menu" Selected="true" Value="Menu" />
                    <dx:ListEditItem Text="Ribbon" Value="Ribbon" />
                    <dx:ListEditItem Text="OneLine Ribbon" Value="OneLineRibbon" />
                    <dx:ListEditItem Text="None" Value="None" />
                </Items>
            </dx:ASPxComboBox>
        </div>
    </div>
</asp:Content>
<asp:Content ID="Content1" ContentPlaceHolderID="ContentHolder" runat="Server">
    <dx:ASPxHtmlEditor ID="DemoHtmlEditor" runat="server" Width="100%" Height="440px">
    </dx:ASPxHtmlEditor>
</asp:Content>

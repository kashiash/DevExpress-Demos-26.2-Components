<%@ Page Language="C#" MasterPageFile="~/Site.master" AutoEventWireup="true" Inherits="DevExpress.Web.Demos.BarsAndUI_CustomToolbar" Codebehind="CustomToolbar.aspx.cs" %>
<asp:Content ID="Content" ContentPlaceHolderID="ContentHolder" runat="Server">
    <script type="text/javascript" src="<%= Page.ResolveClientUrl("~/Scripts/CustomToolbar.js") %>"></script>
    <dx:ASPxMenu runat="server" ID="DemoToolbar" ClientInstanceName="DemoToolbar" ShowAsToolbar="true">
        <ClientSideEvents ItemClick="onToolbarItemClick" />
        <Items>
            <dx:MenuItem Name="bold" GroupName="bold">
                <Image IconID="format_bold_16x16"></Image>
            </dx:MenuItem>
            <dx:MenuItem Name="italic" GroupName="italic">
                <Image IconID="format_italic_16x16"></Image>
            </dx:MenuItem>
            <dx:MenuItem Name="underline" GroupName="underline">
                <Image IconID="format_underline_16x16"></Image>
            </dx:MenuItem>
            <dx:MenuItem Name="strikeout" GroupName="strikeout">
                <Image IconID="format_strikeout_16x16"></Image>
            </dx:MenuItem>
            <dx:MenuItem BeginGroup="true" Name="alignleft" GroupName="align">
                <Image IconID="format_alignleft_16x16"></Image>
            </dx:MenuItem>
            <dx:MenuItem Name="aligncenter" GroupName="align">
                <Image IconID="format_aligncenter_16x16"></Image>
            </dx:MenuItem>
            <dx:MenuItem Name="alignright" GroupName="align">
                <Image IconID="format_alignright_16x16"></Image>
            </dx:MenuItem>
            <dx:MenuItem Name="listbullets" GroupName="list">
                <Image IconID="format_listbullets_16x16"></Image>
            </dx:MenuItem>
            <dx:MenuItem Name="listnumbers" GroupName="list">
                <Image IconID="format_listnumbers_16x16"></Image>
            </dx:MenuItem>
            <dx:MenuItem BeginGroup="true" Name="insertlink">
                <Image IconID="businessobjects_bolocalization_16x16"></Image>
            </dx:MenuItem>
            <dx:MenuItem Name="insertpicture">
                <Image IconID="content_image_16x16"></Image>
            </dx:MenuItem>
        </Items>
    </dx:ASPxMenu>
    <dx:ASPxRichEdit ID="DemoRichEdit" runat="server" ClientInstanceName="DemoRichEdit"
        Width="100%" ShowConfirmOnLosingChanges="false" RibbonMode="None">
        <ClientSideEvents SelectionChanged="updateToolbar" DocumentChanged="updateToolbar" EndCallback="updateToolbar" />
    </dx:ASPxRichEdit>
</asp:Content>

<%@ Page Language="C#" AutoEventWireup="true" MasterPageFile="~/Site.master" Inherits="DevExpress.Web.Demos.API_CommandsAPI" Codebehind="CommandsAPI.aspx.cs" %>
<asp:Content ID="Content" ContentPlaceHolderID="ContentHolder" runat="server">
    <dx:ASPxRichEdit ID="DemoRichEdit" runat="server" ClientInstanceName="DemoRichEdit" Width="100%" ShowConfirmOnLosingChanges="false" RibbonMode="OneLineRibbon">
        <ClientSideEvents EndCallback="startDemo" Init="startDemo" />
    </dx:ASPxRichEdit>
    <textarea id="Logger" readonly="readonly" class="Logger" style="max-width: 700px;"></textarea>
</asp:Content>
<asp:Content ID="ControlOptions" ContentPlaceHolderID="ControlOptionsTopHolder" runat="server">
<script type="text/javascript" src="<%= Page.ResolveClientUrl("~/Scripts/CommandsAPI.js") %>"></script>
    <div class="options">
        <div class="options-item">
            <dx:ASPxButton runat="server" ID="RestartButton" AutoPostBack="false" Text="Restart Demonstration">
                <ClientSideEvents Click="restartDemo" />
                <Image iconid="actions_refresh_16x16" />
            </dx:ASPxButton>
        </div>
    </div>
</asp:Content>

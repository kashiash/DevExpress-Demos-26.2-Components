<%@ Page Title="" Language="C#" MasterPageFile="~/Site.master" AutoEventWireup="true" Inherits="DevExpress.Web.Demos.EditingFeatures_HyperlinksAndBookmarks" Codebehind="HyperlinksAndBookmarks.aspx.cs" %>
<asp:Content ID="Content" ContentPlaceHolderID="ContentHolder" runat="Server">
    <dx:ASPxRichEdit ID="DemoRichEdit" runat="server" Width="100%" Height="600px"
        ActiveTabIndex="0" ShowConfirmOnLosingChanges="false" OnPreRender="DemoRichEdit_PreRender">
    </dx:ASPxRichEdit>
</asp:Content>
<asp:Content ID="ControlOptions" ContentPlaceHolderID="ControlOptionsTopHolder" runat="server">
    <div class="options">
        <div class="options-item">
            <dx:ASPxCheckBox ID="chShowBookmarks" runat="server" Text="Show bookmarks" AutoPostBack="true" Checked="true"/>
        </div>
        <div class="options-item">
            <dx:ASPxColorEdit ID="ColorEdit" runat="server" Caption="Bookmark color" AutoPostBack="true" Color="Blue"/>
        </div>
    </div>
</asp:Content>

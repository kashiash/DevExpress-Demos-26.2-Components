<%@ Page Language="C#" MasterPageFile="~/Site.master" AutoEventWireup="true" Inherits="DevExpress.Web.Demos.FileManager_CustomThumbnails" Codebehind="CustomThumbnails.aspx.cs" %>
<asp:Content ContentPlaceHolderID="ContentHolder" runat="server">
    <dx:ASPxFileManager ID="fileManager" runat="server" OnCustomThumbnail="fileManager_CustomThumbnail">
        <Settings RootFolder="~/Content/FileManager/Files" ThumbnailFolder="~/Content/FileManager/Thumbnails"
            AllowedFileExtensions=".jpg,.rtf,.txt,.avi,.png,.mp3,.xml" InitialFolder="Music" />
        <SettingsUpload Enabled="false" />
        <SettingsAdaptivity Enabled="true" />
    </dx:ASPxFileManager>
</asp:Content>

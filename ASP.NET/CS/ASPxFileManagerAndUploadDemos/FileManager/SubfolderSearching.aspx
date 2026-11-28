<%@ Page Language="C#" MasterPageFile="~/Site.master" AutoEventWireup="true" Inherits="DevExpress.Web.Demos.FileManager_SubfolderSearching" Codebehind="SubfolderSearching.aspx.cs" %>
<asp:Content ContentPlaceHolderID="ControlOptionsTopHolder" runat="server">
    <div class="options">
        <div class="options-item">
            <dx:ASPxComboBox ID="cbFileListViewMode" runat="server" Caption="File list view" AutoPostBack="true"/>
        </div>
        <div class="options-item">
            <dx:ASPxComboBox ID="cbSearchViewMode" runat="server" Caption="Search result view" AutoPostBack="true"/>
        </div>
        <div class="options-item">
            <dx:ASPxCheckBox ID="cbSearchFilesInSubfolders" runat="server" Text="Search files in subfolders" AutoPostBack="true" Checked="true"/>
        </div>
    </div>
</asp:Content>
<asp:Content ContentPlaceHolderID="ContentHolder" runat="server">
    <dx:ASPxFileManager ID="fileManager" runat="server" Width="100%">
        <Settings RootFolder="~/Content/FileManager/Files" ThumbnailFolder="~/Content/FileManager/Thumbnails" />
        <SettingsFileList ShowFolders="true" ShowParentFolder="true" />
        <SettingsUpload Enabled="false" />
        <SettingsAdaptivity Enabled="true" />
    </dx:ASPxFileManager>
</asp:Content>

<%@ Page Language="C#" MasterPageFile="~/Site.master" AutoEventWireup="true" Inherits="DevExpress.Web.Demos.FileManager_CustomFilterAPI" Codebehind="CustomFilterAPI.aspx.cs" %>
<asp:Content ContentPlaceHolderID="CustomHeadHolder" runat="server">
    <style>
        .menu-container,
        .filemanager-container
        {
            display: table-cell;
            vertical-align: top;
        }
        .filemanager-container
        {
            width: 100%;
        }
    </style>
    <%--start highlighted block--%>
    <script type="text/javascript">
        function onFilterMenuItemClick(s, e) {
            var filterArg = e.item.name === 'All' ? "" : e.item.name + "|" + e.item.GetText();
            fileManager.PerformCallback(filterArg);
        }
    </script>
    <%--end highlighted block--%>
</asp:Content>
<asp:Content ContentPlaceHolderID="ContentHolder" runat="server">
    <div class="menu-container">
        <dx:ASPxMenu runat="server" ID="FilterMenu" Orientation="Vertical" Width="170" Height="500" AllowSelectItem="true">
            <BorderRight BorderWidth="0" />
            <ClientSideEvents ItemClick="onFilterMenuItemClick" />
            <Items>
                <dx:MenuItem Name="All" Text="All" Selected="true"></dx:MenuItem>
                <dx:MenuItem Name="Recent" Text="Recent"></dx:MenuItem>
                <dx:MenuItem Name="RTFDocs" Text="RTF Docs"></dx:MenuItem>
                <dx:MenuItem Name="Sheets" Text="Sheets"></dx:MenuItem>
                <dx:MenuItem Name="Images" Text="Images"></dx:MenuItem>
                <dx:MenuItem Name="PDFs" Text="PDFs"></dx:MenuItem>
                <dx:MenuItem Name="Favorites" Text="Favorites"></dx:MenuItem>
            </Items>
        </dx:ASPxMenu>
    </div>
    <div class="filemanager-container">
        <dx:ASPxFileManager ID="FileManager" runat="server" ClientInstanceName="fileManager" Width="100%"
            OnFolderCreating="FileManager_FolderCreating" OnItemDeleting="FileManager_ItemDeleting" OnItemMoving="FileManager_ItemMoving"
            OnItemRenaming="FileManager_ItemRenaming" OnFileUploading="FileManager_FileUploading" OnItemCopying="FileManager_ItemCopying" OnCustomCallback="FileManager_CustomCallback">
            <Settings RootFolder="~/Content/FileManager/Documents" ThumbnailFolder="~/Content/FileManager/Thumbnails"
                AllowedFileExtensions=".jpg,.jpeg,.gif,.rtf,.txt,.png,.doc,.docx,.pdf,.xls,.xlsx" />
            <SettingsEditing AllowCreate="true" AllowDelete="true" AllowMove="true" AllowRename="true" AllowCopy="true" AllowDownload="true" />
            <SettingsUpload UseAdvancedUploadMode="true">
                <AdvancedModeSettings EnableMultiSelect="true" />
            </SettingsUpload>
            <SettingsToolbar ShowPath="false" />
            <SettingsBreadcrumbs Visible="true" />
            <SettingsFolders Visible="false" />
            <SettingsFileList ShowFolders="true" View="Details" />
            <SettingsFiltering FilterBoxMode="Subfolders" />
            <SettingsAdaptivity Enabled="true" />
        </dx:ASPxFileManager>
    </div>
    <br />
    <p class="Note">
        <b>Allowed Extensions</b>: .jpg, .jpeg, .gif, .rtf, .txt, .png, .doc, .docx, .pdf, .xls, .xlsx
    </p>
</asp:Content>

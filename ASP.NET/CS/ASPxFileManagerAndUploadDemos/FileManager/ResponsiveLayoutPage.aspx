<%@ Page Language="C#" AutoEventWireup="true" Inherits="DevExpress.Web.Demos.FileManager_ResponsiveLayoutPage" Codebehind="ResponsiveLayoutPage.aspx.cs" %>
<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <meta name="viewport" content="width=device-width, user-scalable=no, maximum-scale=1.0, minimum-scale=1.0" />
    <title>Responsive Layout - ASP.NET File Manager Control</title>
    <style>
        html, body, form, .container
        {
            margin: 0;
            padding: 0;
            height: 100%;
        }
    </style>
</head>
<body>
    <form id="form1" runat="server">
        <div class="container">
            <dx:ASPxFileManager ID="FileManager" runat="server" ClientInstanceName="fileManager" Width="100%" Height="100%"
                OnFolderCreating="FileManager_FolderCreating" OnItemDeleting="FileManager_ItemDeleting" OnItemMoving="FileManager_ItemMoving"
                OnItemRenaming="FileManager_ItemRenaming" OnFileUploading="FileManager_FileUploading" OnItemCopying="FileManager_ItemCopying">
                <Settings RootFolder="~/Content/FileManager/Documents" ThumbnailFolder="~/Content/FileManager/Thumbnails"
                    AllowedFileExtensions=".jpg,.jpeg,.gif,.rtf,.txt,.png,.doc,.docx,.pdf,.xls,.xlsx" />
                <SettingsAdaptivity Enabled="true" />
                <SettingsEditing AllowCreate="true" AllowDelete="true" AllowMove="true" AllowRename="true" AllowCopy="true" AllowDownload="true" />
                <SettingsUpload UseAdvancedUploadMode="true" ShowUploadPanel="false">
                    <AdvancedModeSettings EnableMultiSelect="true" />
                </SettingsUpload>
                <SettingsToolbar>
                    <Items>
                        <dx:FileManagerToolbarPathBox />
                        <dx:FileManagerToolbarCreateButton />
                        <dx:FileManagerToolbarRenameButton />
                        <dx:FileManagerToolbarMoveButton />
                        <dx:FileManagerToolbarCopyButton />
                        <dx:FileManagerToolbarDeleteButton />
                        <dx:FileManagerToolbarDownloadButton />
                        <dx:FileManagerToolbarUploadButton />
                        <dx:FileManagerToolbarRefreshButton />
                        <dx:FileManagerToolbarSpacer />
                        <dx:FileManagerToolbarFilterBox Caption="" NullText="Search..." NullTextDisplayMode="UnfocusedAndFocused" />
                    </Items>
                </SettingsToolbar>
                <SettingsBreadcrumbs Visible="true" />
                <SettingsFileList ShowFolders="true" />
            </dx:ASPxFileManager>
        </div>
    </form>
</body>
</html>

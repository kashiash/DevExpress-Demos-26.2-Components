<%@ Page Title="" Language="C#" MasterPageFile="~/Shared/DemoLayout.master" AutoEventWireup="true" Inherits="DevExpress.Web.Demos.Bootstrap.FileManager_Default" Codebehind="Default.aspx.cs" %>
<asp:Content ID="ContentHolder" ContentPlaceHolderID="Content" runat="server">
    <demo:BootstrapDemoOverviewItem runat="server" ID="Overview">
        <dx:BootstrapFileManager runat="server" ID="FileManagerOverview">
            <CssClasses Control="overview-file-manager" FolderContainer="fm-folders-demo" />
            <Settings RootFolder="~/Content/FileManager/Documents" ThumbnailFolder="~/Content/FileManager/Thumbnails"
                AllowedFileExtensions=".jpg,.jpeg,.gif,.rtf,.txt,.png,.doc,.docx,.pdf,.xls,.xlsx" />
            <SettingsEditing AllowCreate="true" AllowDelete="true" AllowMove="true" AllowRename="true" AllowCopy="true" AllowDownload="true"
                TemporaryFolder="~/Content/FileManager/Temp" />
            <SettingsUpload UseAdvancedUploadMode="true" ShowUploadPanel="false">
                <AdvancedModeSettings EnableMultiSelect="true" />
            </SettingsUpload>
            <SettingsBreadcrumbs Visible="true" />
            <SettingsToolbar ShowPath="false" />
            <SettingsFileList ShowFolders="true" ShowParentFolder="true">
                <ThumbnailsViewSettings ThumbnailHeight="48" ThumbnailWidth="48" />
            </SettingsFileList>
            <SettingsFiltering FilterBoxMode="Subfolders" />
            <SettingsAdaptivity Enabled="true" CollapseFolderContainerAtWindowInnerWidth="991" />
        </dx:BootstrapFileManager>
    </demo:BootstrapDemoOverviewItem>
</asp:Content>

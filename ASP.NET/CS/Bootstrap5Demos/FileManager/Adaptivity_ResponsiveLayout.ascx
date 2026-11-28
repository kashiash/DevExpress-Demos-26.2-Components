<%--BeginHide--%>
<%@ Control Language="C#" AutoEventWireup="true" Inherits="DevExpress.Web.Demos.Bootstrap.FileManager_Adaptivity_ResponsiveLayout" Codebehind="Adaptivity_ResponsiveLayout.ascx.cs" %>
<%--EndHide--%>
<dx:BootstrapFileManager runat="server" ID="FileManagerResponsiveLayout" Height="700">
    <SettingsAdaptivity Enabled="true" CollapseFolderContainerAtWindowInnerWidth="750" />
    <%--BeginCollapse--%>
    <Settings RootFolder="~/Content/FileManager/Files" InitialFolder="Documents"
        ThumbnailFolder="~/Content/FileManager/Thumbnails" />
    <SettingsEditing AllowCreate="true" AllowDelete="true" AllowMove="true" AllowCopy="true" AllowRename="true"
        AllowDownload="true" TemporaryFolder="~/Content/FileManager/Temp" />
    <SettingsToolbar ShowPath="false" />
    <SettingsBreadcrumbs Visible="true" ShowParentFolderButton="true" />
    <SettingsFileList ShowFolders="true">
        <ThumbnailsViewSettings ThumbnailWidth="48" ThumbnailHeight="48" />
    </SettingsFileList>
    <%--EndCollapse--%>
    <%--BeginHide--%>
    <CssClasses FolderContainer="fm-folders-demo" />
    <%--EndHide--%>
</dx:BootstrapFileManager>

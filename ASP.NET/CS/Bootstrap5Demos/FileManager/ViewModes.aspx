<%@ Page Title="" Language="C#" MasterPageFile="~/Shared/DemoLayout.master" AutoEventWireup="true" Inherits="DevExpress.Web.Demos.Bootstrap.FileManager_ViewModes" Codebehind="ViewModes.aspx.cs" %>
<asp:Content ID="ContentHolder" ContentPlaceHolderID="Content" runat="server">
    <demo:BootstrapDemoItem runat="server" ID="Thumbnails">
        <dx:BootstrapFileManager runat="server" ID="FileManagerThumbnails" Height="420px" Settings-EnableMultiSelect="true">
            <%--BeginHide--%>
            <CssClasses FolderContainer="fm-folders-demo" />
            <%--EndHide--%>
            <SettingsFileList ShowFolders="true" ShowParentFolder="true">
                <ThumbnailsViewSettings ThumbnailWidth="48" ThumbnailHeight="48" />
            </SettingsFileList>
            <%--BeginCollapse--%>
            <SettingsAdaptivity Enabled="true" CollapseFolderContainerAtWindowInnerWidth="991" />
            <SettingsToolbar ShowPath="false" />
            <SettingsBreadcrumbs Visible="true" />
            <Settings RootFolder="~/Content/FileManager/Files" InitialFolder="Documents"
                 ThumbnailFolder="~/Content/FileManager/Thumbnails" />
            <SettingsEditing AllowCreate="true" AllowDelete="true" AllowMove="true" AllowCopy="true" AllowRename="true"
                AllowDownload="true" TemporaryFolder="~/Content/FileManager/Temp" />
            <%--EndCollapse--%>
        </dx:BootstrapFileManager>
    </demo:BootstrapDemoItem>
    <demo:BootstrapDemoItem runat="server" ID="Details">
        <dx:BootstrapFileManager runat="server" ID="FileManagerDetails" Height="480px" Settings-EnableMultiSelect="true">
            <%--BeginHide--%>
            <CssClasses FolderContainer="fm-folders-demo" />
            <%--EndHide--%>
            <SettingsFileList View="Details" ShowFolders="true" ShowParentFolder="true">
                <DetailsViewSettings AllowColumnDragDrop="true" ShowSelectAllCheckbox="true" ShowHeaderFilterButton="true" />
            </SettingsFileList>
            <%--BeginCollapse--%>
            <Settings RootFolder="~/Content/FileManager/Files" InitialFolder="Documents"
                 ThumbnailFolder="~/Content/FileManager/Thumbnails" />
            <SettingsEditing AllowCreate="true" AllowDelete="true" AllowMove="true" AllowCopy="true" AllowRename="true"
                AllowDownload="true" TemporaryFolder="~/Content/FileManager/Temp" />
            <SettingsToolbar ShowPath="false" />
            <SettingsAdaptivity Enabled="true" CollapseFolderContainerAtWindowInnerWidth="991" />
            <%--EndCollapse--%>
        </dx:BootstrapFileManager>
    </demo:BootstrapDemoItem>
</asp:Content>

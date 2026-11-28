<%@ Page Title="" Language="C#" MasterPageFile="~/Shared/DemoLayout.master" AutoEventWireup="true" Inherits="DevExpress.Web.Demos.Bootstrap.FileManager_FileSystemProviders" Codebehind="FileSystemProviders.aspx.cs" %>
<asp:Content ID="ContentHolder" ContentPlaceHolderID="Content" runat="server">
    <demo:BootstrapDemoItem runat="server" ID="PhysicalProvider">
        <dx:BootstrapFileManager runat="server" ID="FileManagerPhysicalProvider" Height="480px">            
            <Settings RootFolder="~/Content/FileManager/Files" ThumbnailFolder="~/Content/FileManager/Thumbnails" />
            <SettingsEditing AllowCopy="true" AllowCreate="true" AllowDelete="true" AllowDownload="true" AllowMove="true" 
                AllowRename="true" TemporaryFolder="~/Content/FileManager/Temp" />            
            <%--BeginHide--%>
            <CssClasses FolderContainer="fm-folders-demo" />
            <%--EndHide--%>
            <%--BeginCollapse--%>
            <SettingsFileList>
                <ThumbnailsViewSettings ThumbnailHeight="48" ThumbnailWidth="48" />
            </SettingsFileList>
            <SettingsAdaptivity Enabled="true" CollapseFolderContainerAtWindowInnerWidth="991" />
            <SettingsToolbar ShowPath="false" />
            <SettingsBreadcrumbs Visible="true" />
            <SettingsFileList ShowFolders="true" ShowParentFolder="true"></SettingsFileList>
            <%--EndCollapse--%>
        </dx:BootstrapFileManager>
    </demo:BootstrapDemoItem>
    <demo:BootstrapDemoItem runat="server" ID="DataSourceProvider">
        <dx:BootstrapFileManager runat="server" ID="FileManagerDataSourceProvider" DataSourceID="FileManagerDataSource" Height="500px">
            <Settings ThumbnailFolder="~/Content/FileManager/Thumbnails" />
            <SettingsDataSource KeyFieldName="ID" ParentKeyFieldName="ParentID" NameFieldName="Name" IsFolderFieldName="IsFolder" 
                FileBinaryContentFieldName="Data" LastWriteTimeFieldName="LastWriteTime" />
            <SettingsEditing AllowCopy="true" AllowCreate="true" AllowDelete="true" AllowDownload="true" AllowMove="true" 
                AllowRename="true" TemporaryFolder="~/Content/FileManager/Temp" />
            <%--BeginHide--%>
            <CssClasses FolderContainer="fm-folders-demo" />
            <%--EndHide--%>
            <%--BeginCollapse--%>
            <SettingsFileList>
                <ThumbnailsViewSettings ThumbnailHeight="48" ThumbnailWidth="48" />
            </SettingsFileList>
            <SettingsAdaptivity Enabled="true" CollapseFolderContainerAtWindowInnerWidth="991" />
            <SettingsToolbar ShowPath="false" />
            <SettingsBreadcrumbs Visible="true" />
            <SettingsFileList ShowFolders="true" ShowParentFolder="true"></SettingsFileList>
            <%--EndCollapse--%>
        </dx:BootstrapFileManager>
        <%--BeginHide--%>
        <demo:DemoDataSource runat="server" ID="FileManagerDataSource" IdentityKey="ID" DataSourceID="DocumentsDataSource">
        </demo:DemoDataSource>
        <ef:EntityDataSource runat="server" ID="DocumentsDataSource" ContextTypeName="DevExpress.Web.Demos.Bootstrap.DocumentsContextSL" EntitySetName="Items"
            EnableUpdate="true" EnableDelete="true" EnableInsert="true" EnableFlattening="false">
        </ef:EntityDataSource>
        <%--EndHide--%>
    </demo:BootstrapDemoItem>
</asp:Content>

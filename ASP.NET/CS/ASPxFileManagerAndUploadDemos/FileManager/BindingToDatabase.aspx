<%@ Page Language="C#" MasterPageFile="~/Site.master" AutoEventWireup="true" Inherits="DevExpress.Web.Demos.FileManager_BindingToDatabase" Codebehind="BindingToDatabase.aspx.cs" %>
<asp:Content ContentPlaceHolderID="ContentHolder" runat="server">
    <dx:ASPxFileManager ID="fileManager" runat="server" DataSourceID="ArtsDataSource">
        <Settings ThumbnailFolder="~/Content/FileManager/Thumbnails" InitialFolder="Leonardo Da Vinci\1481 - 1490" />
        <SettingsFileList>
            <ThumbnailsViewSettings ThumbnailWidth="100" ThumbnailHeight="100" />
        </SettingsFileList>
        <SettingsDataSource KeyFieldName="Id" ParentKeyFieldName="ParentID" NameFieldName="Name" IsFolderFieldName="IsFolder" FileBinaryContentFieldName="Data" LastWriteTimeFieldName="LastWriteTime" />
        <SettingsUpload Enabled="false" />
        <SettingsAdaptivity Enabled="true" />
    </dx:ASPxFileManager>
    <ef:EntityDataSource ID="ArtsDataSource" runat="server" ContextTypeName="DevExpress.Web.Demos.DataContext" EntitySetName="Arts" StoreOriginalValuesInViewState="false" />
</asp:Content>

<%@ Page Title="" Language="C#" MasterPageFile="~/Site.master" AutoEventWireup="true" Inherits="DevExpress.Web.Demos.Common_RightToLeft" Codebehind="RightToLeft.aspx.cs" %>
<asp:Content ContentPlaceHolderID="ContentHolder" runat="server">
    <div dir="rtl" style="text-align: right">
        <dx:ASPxFileManager ID="fileManager" RightToLeft="True" runat="server" OnFolderCreating="fileManager_FolderCreating"
        OnItemDeleting="fileManager_ItemDeleting" OnItemMoving="fileManager_ItemMoving"
        OnItemRenaming="fileManager_ItemRenaming" OnFileUploading="fileManager_FileUploading">
            <SettingsAdaptivity Enabled="true" />
            <SettingsEditing AllowCreate="true" AllowDelete="true" AllowMove="true" AllowRename="true" />
            <Settings RootFolder="~/Content/FileManager/Files" ThumbnailFolder="~/Content/FileManager/Thumbnails"
                AllowedFileExtensions=".jpg,.jpeg,.gif,.rtf,.txt,.avi,.png,.mp3,.xml,.doc,.pdf"
                InitialFolder="Images\Employees" />
            <SettingsUpload UseAdvancedUploadMode="true">
                <AdvancedModeSettings EnableMultiSelect="true" />
            </SettingsUpload>
        </dx:ASPxFileManager>
    </div>
    <script type="text/javascript">
        if(ASPxClientUtils.ie && ASPxClientUtils.browserVersion > 7 && document.body.offsetWidth % 2 > 0)
            document.body.style.width = (document.body.offsetWidth - 1) + "px";
    </script>
</asp:Content>

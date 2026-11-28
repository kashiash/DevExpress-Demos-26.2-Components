<%@ Page Language="C#" MasterPageFile="~/Site.master" AutoEventWireup="true"
    Inherits="DevExpress.Web.Demos.FileManager_AccessControl" Codebehind="AccessControl.aspx.cs" %>
<asp:Content ID="Content1" ContentPlaceHolderID="ContentHolder" runat="Server">
    
    <dx:ASPxFileManager ID="FileManager" runat="server" OnFolderCreating="fileManager_FolderCreating" OnItemDeleting="fileManager_ItemDeleting" 
        OnItemMoving="fileManager_ItemMoving" OnItemRenaming="fileManager_ItemRenaming" OnFileUploading="fileManager_FileUploading" OnCustomThumbnail="fileManager_CustomThumbnail">
        <Settings RootFolder="~/Content/FileManager/Files" ThumbnailFolder="~/Content/FileManager/Thumbnails"
            AllowedFileExtensions=".jpg,.jpeg,.gif,.rtf,.txt,.avi,.png,.mp3,.xml,.doc,.pdf" />
        <SettingsEditing AllowCreate="true" AllowDelete="true" AllowMove="true" AllowRename="true" />
        <SettingsPermissions>
            <AccessRules>
                <dx:FileManagerFolderAccessRule Path="" Edit="Deny" />
                <dx:FileManagerFileAccessRule PathPattern="*.xml" Edit="Deny" />
                <dx:FileManagerFolderAccessRule Path="System" Browse="Deny" />
                
                <dx:FileManagerFolderAccessRule Path="Documents" Role="DocumentManager" EditContents="Allow" />
                
                <dx:FileManagerFolderAccessRule Path="" Role="MediaModerator" Upload="Deny" />
                <dx:FileManagerFolderAccessRule Path="Music" Role="MediaModerator" EditContents="Allow" />
                <dx:FileManagerFolderAccessRule Path="Music" Role="MediaModerator" Upload="Allow" />
                <dx:FileManagerFolderAccessRule Path="Video" Role="MediaModerator" EditContents="Allow" />
                <dx:FileManagerFolderAccessRule Path="Video" Role="MediaModerator" Upload="Allow" />
        
                <dx:FileManagerFolderAccessRule Role="Administrator" Edit="Allow" />
                <dx:FileManagerFolderAccessRule Role="Administrator" Browse="Allow" />
            </AccessRules>
        </SettingsPermissions>
        <SettingsAdaptivity Enabled="true" />
    </dx:ASPxFileManager>
    <br />
    <p class="Note">
        <strong>Allowed Extensions</strong>: .jpg, .jpeg, .gif, .rtf, .txt, .avi, .png, .mp3, .xml, .doc, .pdf
    </p>
</asp:Content>
<asp:Content ContentPlaceHolderID="ControlOptionsHolder" runat="server">
    <dx:ASPxFormLayout runat="server" ID="OptionsFormLayout">
        <Items>
            <dx:LayoutGroup Caption="Roles">
                <Items>
                    <dx:LayoutItem Caption="Current Role">
                        <LayoutItemNestedControlCollection>
                            <dx:LayoutItemNestedControlContainer>
                                <dx:ASPxRadioButtonList ID="rblRole" runat="server" AutoPostBack="true" SelectedIndex="0" Border-BorderWidth="0" OnValueChanged="rblRole_ValueChanged">
                                    <CaptionSettings Position="Top" />
                                    <CaptionStyle Font-Bold="true" />
                                    <CaptionCellStyle Paddings-PaddingTop="0" />
                                    <RootStyle CssClass="OptionsBottomMargin" />
                                    <Items>
                                        <dx:ListEditItem Text="Default User" Value="" Selected="True" />
                                        <dx:ListEditItem Text="Document Manager" Value="DocumentManager" />
                                        <dx:ListEditItem Text="Media Moderator" Value="MediaModerator" />
                                        <dx:ListEditItem Text="Administrator" Value="Administrator" />
                                    </Items>
                                </dx:ASPxRadioButtonList>
                            </dx:LayoutItemNestedControlContainer>
                        </LayoutItemNestedControlCollection>
                    </dx:LayoutItem>
                </Items>
            </dx:LayoutGroup>
        </Items>
    </dx:ASPxFormLayout>
</asp:Content>

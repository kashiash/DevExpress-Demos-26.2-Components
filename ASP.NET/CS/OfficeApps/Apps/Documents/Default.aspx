<%@ Page Language="C#" AutoEventWireup="true" MasterPageFile="~/Layouts/App.master" Inherits="DevExpress.Web.Demos.Apps_Documents_Default" EnableViewState="false" Codebehind="Default.aspx.cs" %>
<%@ MasterType TypeName="DevExpress.Web.Demos.Layout_App" %>
<%@ Reference Control="~/UserControls/LoadingContainer.ascx" %>
<asp:Content runat="server" ContentPlaceHolderID="AppStylesPlaceHolder">
    <link rel="stylesheet" type="text/css" href='<%= DevExpress.Web.Demos.Utils.GetResourceWithVersionSuffix(ResolveUrl("~/Apps/Documents/Documents.css")) %>' />
</asp:Content>
<asp:Content runat="server" ContentPlaceHolderID="AppScriptsPlaceHolder">
    <script src='<%= DevExpress.Web.Demos.Utils.GetResourceWithVersionSuffix(ResolveUrl("~/Apps/Documents/Documents.js")) %>'></script>
</asp:Content>
<asp:Content runat="server" ContentPlaceHolderID="AppHeaderLeftContentPlaceHolder">
</asp:Content>
<asp:Content ContentPlaceHolderID="AppLeftPanelContentPlaceholder" runat="server">
    <dx:ASPxMenu ID="FileManagerFiltersMenu" runat="server" Orientation="Vertical" AllowSelectItem="true" CssClass="categories-menu" SeparatorCssClass="menu-separator" ClientInstanceName="filterFolderMenu">
        <ItemStyle CssClass="menu-item">
            <HoverStyle CssClass="menu-item-hover" />
            <SelectedStyle CssClass="menu-item-selected" />
        </ItemStyle>
        <Items>
            <dx:MenuItem Text="All" Name="All" Selected="true" />
            <dx:MenuItem Text="Recent" Name="Recent" />
            <dx:MenuItem Text="RTF Documents" Name="Docs" />
            <dx:MenuItem Text="Spreadsheets" Name="Sheets" />
            <dx:MenuItem Text="Images" Name="Images" />
            <dx:MenuItem Text="PDF Documents" Name="Pdfs" />
        </Items>
        <ItemTextTemplate>
            <span class="menu-item-text"><%# Container.Item.Text %></span><span class="menu-item-count" id="menuItemCount<%# Container.Item.Name %>">
                <%# Container.Item.Name != "All" ? GetFilesCountByFilterName(Container.Item.Name).ToString() : "&nbsp;" %>
            </span>
        </ItemTextTemplate>
        <ClientSideEvents ItemClick="ControlHandlers.onFileManagerFiltersMenuItemClick" />
    </dx:ASPxMenu>
</asp:Content>
<asp:Content runat="server" ContentPlaceHolderID="AppContentPlaceholder">
    <dx:ASPxFileManager runat="server" Height="100%" Width="100%" ID="fileManager" ClientInstanceName="fileManager" CssClass="file-manager"
        OnCustomThumbnail="fileManager_CustomThumbnail" OnCustomFileInfoDisplayText="fileManager_CustomFileInfoDisplayText" OnCustomCallback="fileManager_CustomCallback"
        OnCustomJSProperties="fileManager_CustomJSProperties"
        >
        <ClientSideEvents
            SelectedFileOpened="ControlHandlers.onFileManagerSelectedFileOpened" CustomCommand="ControlHandlers.onFileManagerCustomCommand"
            ToolbarUpdating="ControlHandlers.onFileManagerToolbarUpdating" CurrentFolderChanged="ControlHandlers.onFileManagerCurrentFolderChanged"
            Init="ControlHandlers.onFileManagerInit" EndCallback="ControlHandlers.onFileManagerEndCallback"
            FilesUploaded="ControlHandlers.onFileManagerEditingCompleted" ItemsCopied="ControlHandlers.onFileManagerEditingCompleted"
            ItemsMoved="ControlHandlers.onFileManagerEditingCompleted" ItemRenamed="ControlHandlers.onFileManagerEditingCompleted"
            ItemsDeleted="ControlHandlers.onFileManagerEditingCompleted"
             />
        <Settings ThumbnailFolder="~\Content\Thumbnails" EnableMultiSelect="true"
            AllowedFileExtensions=".rtf,.doc,.docx,.txt,.xlsx,.xls,.png,.gif,.jpg,.jpeg,.ico,.bmp,.avi,.mp3,.xml,.pdf" />
        <SettingsAdaptivity Enabled="true" />
        <SettingsEditing AllowCopy="True" AllowCreate="True" AllowDelete="True" AllowDownload="True" AllowMove="True" AllowRename="True" TemporaryFolder="~\App_Data\Documents\Temp" />
        <SettingsUpload Enabled="true" ShowUploadPanel="false" ValidationSettings-MaxFileSize="4000000" DialogTriggerID="RootContentPlaceholder_AppContentPlaceholder_fileManager_Splitter_Toolbar_DXI6_">
            <AdvancedModeSettings EnableMultiSelect="true" EnableDragAndDrop="true" TemporaryFolder="~\App_Data\Documents\Temp" />
        </SettingsUpload>
        <SettingsFileList ShowFolders="true" ShowParentFolder="false" View="Details" AllowCustomizeFolderDisplayText="true">
            <DetailsViewSettings ThumbnailHeight="16" ThumbnailWidth="16" ShowSelectAllCheckbox="true" AllowColumnDragDrop="false">
                <SettingsAdaptivity Mode="Off" />
                <SettingsCommandColumn HeaderStyle-CssClass="fm-cmd-header" />
                <Columns>
                    <dx:FileManagerDetailsColumn Caption="" FileInfoType="Thumbnail">
                        <HeaderStyle CssClass="fm-thumb-header" />
                        <HeaderTemplate>
                            <dx:ASPxImage runat="server" ImageUrl="~/Content/Icons/documents/document.svg" Width="16" Height="16" />
                        </HeaderTemplate>
                    </dx:FileManagerDetailsColumn>
                    <dx:FileManagerDetailsColumn Caption="Name" FileInfoType="FileName">
                        <ItemTemplate>
                            <a runat="server" id="ItemLink" class="ItemLink ItemName" href='<%# GetItemUrl(Container.Item) %>' target='<%# Container.Item is FileManagerFolder ? "_self" : "_blank" %>'>
                                <dx:ASPxLabel ID="fName" AllowEllipsisInText="true" runat="server" Text='<%# Eval("Name") %>' />
                            </a>
                            <span class="fm-location"><%# Container.Item.Location %></span>
                        </ItemTemplate>
                    </dx:FileManagerDetailsColumn>
                    <dx:FileManagerDetailsColumn Caption="Modified" FileInfoType="LastWriteTime">
                    </dx:FileManagerDetailsColumn>
                    <dx:FileManagerDetailsColumn Caption="Size" FileInfoType="Size">
                        <HeaderStyle HorizontalAlign="Left"></HeaderStyle>
                        <CellStyle HorizontalAlign="Left"></CellStyle>
                    </dx:FileManagerDetailsColumn>
                    <dx:FileManagerDetailsCustomColumn />
                </Columns>
            </DetailsViewSettings>
        </SettingsFileList>
        <SettingsFolders Visible="False" />
        <SettingsFiltering FilteredFileListView="Standard" FilterBoxMode="Subfolders" />
        <SettingsToolbar ShowPath="false" ShowFilterBox="false" ShowPopOutImages="false">
            <Items>
                <dx:FileManagerToolbarCustomDropDownButton Text="" AdaptivePriority="1" ItemStyle-CssClass="fm-create-btn" Image-Url="~/Content/Icons/documents/create-button.svg">
                    <Items>
                        <dx:FileManagerToolbarCustomButton ToolTip="Folder (F7)" Text="Folder" CommandName="CreateFolder" Image-Url="~/Content/Icons/documents/create-folder.svg" Image-Width="24" Image-Height="24" />
                        <dx:FileManagerToolbarCustomButton BeginGroup="true" Text="Rich Text" CommandName="Rtf" Image-Url="~/Content/Icons/documents/richtext.svg" Image-Width="24" Image-Height="24" />
                        <dx:FileManagerToolbarCustomButton Text="Spreadsheet" CommandName="Sheet" Image-Url="~/Content/Icons/documents/spreadsheet.svg" Image-Width="24" Image-Height="24" />
                    </Items>
                </dx:FileManagerToolbarCustomDropDownButton>
                <dx:FileManagerToolbarCustomButton CommandName="Rename" ToolTip="Rename (F2)" AdaptivePriority="10" ItemStyle-CssClass="fm-rename-btn" Image-Url="~/Content/Icons/documents/rename-button.svg" />
                <dx:FileManagerToolbarCustomButton CommandName="Move" ToolTip="Move (F6)" AdaptivePriority="10" ItemStyle-CssClass="fm-move-btn" Image-Url="~/Content/Icons/documents/move-button.svg" />
                <dx:FileManagerToolbarCustomButton CommandName="Copy" ToolTip="Copy" AdaptivePriority="10" ItemStyle-CssClass="fm-copy-btn" Image-Url="~/Content/Icons/documents/copy-button.svg" />
                <dx:FileManagerToolbarCustomButton CommandName="Delete" ToolTip="Delete (Del)" AdaptivePriority="10" ItemStyle-CssClass="fm-delete-btn" Image-Url="~/Content/Icons/documents/delete-button.svg" />
                <dx:FileManagerToolbarCustomButton CommandName="Download" ToolTip="Download" AdaptivePriority="1" ItemStyle-CssClass="fm-download-btn" Image-Url="~/Content/Icons/documents/download-button.svg" />
                <dx:FileManagerToolbarCustomButton CommandName="Upload" ToolTip="Upload" AdaptivePriority="1" ItemStyle-CssClass="fm-upload-btn" Image-Url="~/Content/Icons/documents/upload-button.svg" />
            </Items>
        </SettingsToolbar>
        <SettingsContextMenu>
            <Items>
                <dx:FileManagerToolbarCreateButton />
                <dx:FileManagerToolbarRenameButton />
                <dx:FileManagerToolbarMoveButton />
                <dx:FileManagerToolbarCopyButton />
                <dx:FileManagerToolbarDeleteButton />
                <dx:FileManagerToolbarDownloadButton />
                <dx:FileManagerToolbarUploadButton />
            </Items>
        </SettingsContextMenu>
        <SettingsBreadcrumbs Visible="true" ShowParentFolderButton="false" Position="Top" />
        <StylesDetailsView Header-CssClass="fm-header">
            <CommandColumn CssClass="fm-check-col" HorizontalAlign="Left" />
        </StylesDetailsView>
        <StylesContextMenu Style-CssClass="fm-context-menu" Item-CssClass="fm-cm-item" Item-HoverStyle-CssClass="fm-cm-item-hover" />
        <Styles>
            <Toolbar CssClass="fm-toolbar" />
            <ToolbarItem CssClass="fm-tb-item" HoverStyle-CssClass="fm-tb-item-hover" />
            <FileContainer CssClass="fm-item-list" />
            <File FocusedStyle-CssClass="fm-item-focused" />
            <Item CssClass="fm-item" HoverStyle-CssClass="fm-item-hovered" SelectionActiveStyle-CssClass="fm-item-sel-act" SelectionInactiveStyle-CssClass="fm-item-sel-inact" />
            <Toolbar FilterTextBoxWidth="200" />
            <Breadcrumbs CssClass="fm-breadcrumbs" />
            <BreadcrumbsItem CssClass="fm-breadcrumbs-item" />
        </Styles>
        <Images>
            <File Url="~/Content/Icons/documents/document.svg" />
            <FileAreaFolder Url="~/Content/Icons/documents/folder.svg" />
            <BreadcrumbsSeparator Url="~/Content/Icons/documents/breadcrumbs-separator.svg" Width="11" Height="13" />
            <DetailsCheckBoxChecked Url="~/Content/Icons/documents/check.svg" Width="26" Height="26" />
            <DetailsCheckBoxUnchecked Url="~/Content/Icons/documents/check-unchecked.svg" Width="26" Height="26" />
            <DetailsCheckBoxGrayed Url="~/Content/Icons/documents/check.svg" Width="26" Height="26" />
        </Images>
    </dx:ASPxFileManager>
    <dx:ASPxCallback runat="server" ID="FilterCountersCallback" ClientInstanceName="filterCountersCallback" OnCallback="FilterCountersCallback_Callback">
        <ClientSideEvents CallbackComplete="ControlHandlers.onFilterCountersCallbackComplete" />
    </dx:ASPxCallback>
</asp:Content>
<asp:Content ContentPlaceHolderID="AppRightPanelContentPlaceholder" runat="server">
    cc
</asp:Content>

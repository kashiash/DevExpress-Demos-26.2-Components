<%@ Page Language="C#" AutoEventWireup="true" MasterPageFile="~/Layouts/Root.master" Inherits="DevExpress.Web.Demos.Apps_Home" Codebehind="Default.aspx.cs" %>
<%@ Register Src="~/UserControls/LoadingContainer.ascx" TagPrefix="uc1" TagName="LoadingContainer" %>
<asp:Content runat="server" ContentPlaceHolderID="RootScriptsPlaceHolder">
    <uc1:LoadingContainer runat="server" ID="LoadingContainer" />
    <script>
        function onControlsInitialized() { }
        window.addEventListener('load', function (evt) {
            var loadingContainer = document.getElementsByClassName('loading-container')[0];
            if(loadingContainer && loadingContainer.parentNode)
                loadingContainer.parentNode.removeChild(loadingContainer);
        });
    </script>
</asp:Content>
<asp:Content runat="server" ContentPlaceHolderID="RootStylesPlaceholder">
    <link rel="stylesheet" type="text/css" href="<%= DevExpress.Web.Demos.Utils.GetResourceWithVersionSuffix(Page.ResolveUrl("~/Content/Styles/home.css")) %>" />
</asp:Content>
<asp:Content runat="server" ContentPlaceHolderID="RootHeaderLeftContentPlaceHolder">
    <a runat="server" href="~/Apps/Default.aspx" class="title" id="homeLink"></a>
</asp:Content>
<asp:Content runat="server" ContentPlaceHolderID="RootContentPlaceholder">
    <div class="info">
        <div class="search-wrapper">
            <dx:ASPxDropDownEdit runat="server" Width="100%" NullText="Search Files" CssClass="search" Visible="false">
                <Buttons>
                    <dx:EditButton Enabled="true" Image-Url="~/Content/Icons/search-home.svg" Width="16px" Image-Width="16px" Image-Height="16px"></dx:EditButton>
                </Buttons>
                <DropDownButton Visible="false" />
            </dx:ASPxDropDownEdit>
        </div>
        <div class="apps-selector-menu-wrapper">
            <dx:ASPxMenu ID="rootMenu" runat="server" CssClass="apps-selector-menu" SeparatorCssClass="menu-separator" ItemImagePosition="Top">
                <ItemStyle CssClass="menu-item" Wrap="True" Height="100" Width="100" ForeColor="White" />
                <ItemImage Width="28px" Height="28px" />
                <Items>
                    <dx:MenuItem Text="Mail" Target="_blank" NavigateUrl="~/Apps/Mail/Default.aspx" Image-Url="~/Content/Icons/mail_menu.svg" />
                    <dx:MenuItem Text="Calendar" Target="_blank" NavigateUrl="~/Apps/Calendar/Default.aspx" Image-Url="~/Content/Icons/calendar_menu.svg" />
                    <dx:MenuItem Text="Contacts" Target="_blank" NavigateUrl="~/Apps/Contacts/Default.aspx" Image-Url="~/Content/Icons/contacts_menu.svg" />
                    <dx:MenuItem Text="Documents" Target="_blank" NavigateUrl="~/Apps/Documents/Default.aspx" Image-Url="~/Content/Icons/docs_menu.svg" />
                    <dx:MenuItem Text="Rich Text" Target="_blank" NavigateUrl="~/Apps/Documents/Document.aspx?new=Rtf" Image-Url="~/Content/Icons/rich_menu.svg" />
                    <dx:MenuItem Text="Spreadsheet" Target="_blank" NavigateUrl="~/Apps/Documents/Document.aspx?new=Sheet" Image-Url="~/Content/Icons/worksheet_menu.svg" />
                    <dx:MenuItem Text="Buy Now" NavigateUrl="https://go.devexpress.com/Demo_2013_BuyNow_ASP.aspx" Image-Url="~/Content/Icons/buy_menu.svg" ItemStyle-CssClass="buy" Target="_top" />
                    <dx:MenuItem Text="Free Trial" NavigateUrl="https://go.devexpress.com/Demo_2013_DownloadTrial.aspx" Image-Url="~/Content/Icons/download_menu.svg" ItemStyle-CssClass="trial" Target="_top" />
                </Items>
            </dx:ASPxMenu>
        </div>
    </div>
    <div class="last-documents">
        <dx:ASPxFileManager runat="server" Width="100%" Height="750px" SettingsToolbar-ShowPath="true" ID="fileManager" ClientInstanceName="fileManager" CssClass="file-manager" OnCustomThumbnail="fileManager_CustomThumbnail" OnCustomFileInfoDisplayText="fileManager_CustomFileInfoDisplayText">
            <Settings ThumbnailFolder="~\Content\Thumbnails"
                AllowedFileExtensions=".rtf,.doc,.docx,.txt,.xlsx,.xls,.png,.gif,.jpg,.jpeg,.ico,.bmp,.avi,.mp3,.xml,.pdf" />
            <StylesDetailsView>
                <RowHotTrack CssClass="hover-row" />
                <FocusedRow CssClass="focused-row" />
            </StylesDetailsView>
            <SettingsFiltering FilteredFileListView="Standard" FilterBoxMode="Subfolders" />
            <SettingsFolders Visible="false" />
            <SettingsToolbar Visible="false" />
            <SettingsUpload Enabled="false" />
            <SettingsEditing AllowDownload="true" />
            <SettingsFileList ShowFolders="false" ShowParentFolder="false" View="Details">
                <DetailsViewSettings ShowSelectAllCheckbox="false" AllowColumnDragDrop="false" AllowColumnSort="false" ThumbnailWidth="36" ThumbnailHeight="36">
                    <SettingsCommandColumn AllowDragDrop="False" />
                    <Columns>
                        <dx:FileManagerDetailsColumn Caption="" FileInfoType="Thumbnail" CellStyle-CssClass="file-manager-cell" HeaderStyle-CssClass="file-manager-header" />
                        <dx:FileManagerDetailsColumn Caption="Recent" FileInfoType="FileName">
                            <HeaderStyle CssClass="file-manager-header files-header" />
                            <CellStyle CssClass="file-manager-cell files-cell" />
                            <ItemTemplate>
                                <a title='<%# Container.Item.Name %>' href='<%# ResolveClientUrl("~/Apps/Documents/Document.aspx?id=" + Container.Item.Id) %>' target="_blank">
                                    <dx:ASPxLabel ID="fName" AllowEllipsisInText="true" runat="server" Text='<%# Container.Item.Name %>' />
                                </a>
                                <span class="fm-location"><%# Container.Item.Location %></span>
                            </ItemTemplate>
                        </dx:FileManagerDetailsColumn>
                        <dx:FileManagerDetailsColumn Caption="Date modified" FileInfoType="LastWriteTime" Width="130">
                            <HeaderStyle CssClass="file-manager-header last-date-header" />
                            <CellStyle CssClass="file-manager-cell last-date-cell" />
                        </dx:FileManagerDetailsColumn>
                    </Columns>
                </DetailsViewSettings>
            </SettingsFileList>
        </dx:ASPxFileManager>
    </div>
</asp:Content>

<%@ Page Title="" Language="vb" MasterPageFile="~/Shared/DemoLayout.master" AutoEventWireup="true" Inherits="DevExpress.Web.Demos.Bootstrap.FileManager_Customization" MaintainScrollPositionOnPostback="true" Codebehind="Customization.aspx.vb" %>
<asp:Content ID="ContentHolder" ContentPlaceHolderID="Content" runat="server">
    <asp:ScriptManager runat="server" ID="ScriptManager"></asp:ScriptManager>
    <demo:BootstrapDemoItem runat="server" ID="CustomProvider">
        <script runat="server">
            Protected Sub Page_Load(ByVal sender As Object, ByVal e As EventArgs)
                If Not IsPostBack Then
                    Session("FileManagerSortOptions") = New FileManagerSortOptions()
                End If
            End Sub
            Protected Sub Item_Click(ByVal sender As Object, ByVal e As BootstrapToolbarItemEventArgs)
                Dim options = DirectCast(Session("FileManagerSortOptions"), FileManagerSortOptions)
                Select Case e.Item.GroupName
                    Case "SortProperty"
                        options.ItemProperty = e.Item.Name
                        FileManagerCustomProvider.Refresh()
                    Case "SortOrder"
                        options.IsAscendingOrder = e.Item.Name.Equals("ASC")
                        FileManagerCustomProvider.Refresh()
                    Case Else
                End Select
            End Sub
        </script>
        <%--BeginHide--%>
        <asp:UpdatePanel runat="server">
            <ContentTemplate>
                <%--EndHide--%>
                <div class="d-flex my-4">
                    <div class="mr-4 my-auto align-baseline"><b>Sort By:</b></div>
                    <dx:BootstrapToolbar runat="server" OnItemClick="Item_Click" AutoPostBack="true">
                        <Items>
                            <dx:BootstrapToolbarItem Text="Name" Name="Name" GroupName="SortProperty" Checked="true" BeginGroup="true"></dx:BootstrapToolbarItem>
                            <dx:BootstrapToolbarItem Text="Date Modified" Name="LastWriteTime" GroupName="SortProperty"></dx:BootstrapToolbarItem>
                            <dx:BootstrapToolbarItem Text="Size" Name="Length" GroupName="SortProperty"></dx:BootstrapToolbarItem>
                            <dx:BootstrapToolbarItem Text="Ascending" Name="ASC" GroupName="SortOrder" Checked="true" BeginGroup="true"></dx:BootstrapToolbarItem>
                            <dx:BootstrapToolbarItem Text="Descending" Name="DSC" GroupName="SortOrder"></dx:BootstrapToolbarItem>
                        </Items>
                    </dx:BootstrapToolbar>
                </div>
                <dx:BootstrapFileManager runat="server" ID="FileManagerCustomProvider" CustomFileSystemProviderTypeName="DevExpress.Web.Demos.Bootstrap.SortingFileSystemProvider" Height="500px">
                    <Settings RootFolder="~/Content/FileManager/Files" ThumbnailFolder="~/Content/FileManager/Thumbnails" />
                    <SettingsFolders Visible="false" />
                    <SettingsBreadcrumbs Visible="true" />
                    <SettingsFileList ShowFolders="true">
                        <ThumbnailsViewSettings ThumbnailHeight="48" ThumbnailWidth="48" />
                    </SettingsFileList>
                    <SettingsToolbar ShowPath="false" />
                    <SettingsAdaptivity Enabled="true" CollapseFolderContainerAtWindowInnerWidth="991" />
                </dx:BootstrapFileManager>
                <%--BeginHide--%>
            </ContentTemplate>
        </asp:UpdatePanel>
        <%--EndHide--%>
    </demo:BootstrapDemoItem>
    <demo:BootstrapDemoItem runat="server" ID="CustomToolbar">
        <script runat="server">
            Property ViewMode() As FileListView
                Get
                    Dim view = Session("FileManagerViewMode")
                    Return If(view Is Nothing, FileListView.Thumbnails, DirectCast(Session("FileManagerViewMode"), FileListView))
                End Get
                Set(ByVal value As FileListView)
                    FileManagerCustomToolbar.SettingsFileList.View = value
                    Session("FileManagerViewMode") = value
                End Set
            End Property
            Protected Sub FileManagerCustomToolbar_Load(ByVal sender As Object, ByVal e As EventArgs)
                If FileManagerCustomToolbar.IsCallback Then
                    System.Threading.Thread.Sleep(1000)
                End If
                FileManagerCustomToolbar.SettingsFileList.View = ViewMode
                Dim isDetailsView As Boolean = ViewMode.Equals(FileListView.Details)
                CType(FileManagerCustomToolbar.SettingsToolbar.Items.FindByCommandName("Thumbnails"), BootstrapFileManagerToolbarCustomButton).Checked = Not isDetailsView
                CType(FileManagerCustomToolbar.SettingsToolbar.Items.FindByCommandName("Details"), BootstrapFileManagerToolbarCustomButton).Checked = isDetailsView
            End Sub
            Protected Sub FileManagerCustomToolbar_CustomCallback(ByVal sender As Object, ByVal e As DevExpress.Web.CallbackEventArgsBase)
                ViewMode = DirectCast(System.Enum.Parse(GetType(FileListView), e.Parameter.ToString()), FileListView)
            End Sub
        </script>
        <script type="text/javascript">
            function onToolbarUpdating(s, e) {
                var contextMenuItem = s.GetContextMenuItemByCommandName("Properties");
                contextMenuItem.SetVisible(e.activeAreaName == "Files");
                var enabled = s.GetSelectedItems().length > 0 && e.activeAreaName != "None";
                contextMenuItem.SetEnabled(enabled);
                s.GetToolbarItemByCommandName("Properties").SetEnabled(enabled);
            }
            function onCustomToolbarCommand(s, e) {
                switch(e.commandName) {
                    case "Thumbnails":
                    case "Details":
                        s.PerformCallback(e.commandName);
                        break;
                    case "Properties":
                        propertiesPopup.ShowAtElement($(s.GetMainElement()).find(".btn-properties")[0]);
                        break;
                }
            }
            function onSelectionChanged(s, e) {
                var propertiesText = "";
                var selectedItems = s.GetSelectedItems();
                if(selectedItems[0] != null)
                    updatePropertiesPopupContent(selectedItems[0].GetMetadata());
            }
            function updatePropertiesPopupContent(metadata) {
                var contentHtml = "";
                for(var key in metadata) {
                    if(!metadata.hasOwnProperty) continue;
                    var value = metadata[key];
                    if(value)
                        contentHtml += "<p>" + key + ": " + value + "</p>" + "\r\n";
                }
                propertiesPopup.SetContentHtml(contentHtml);
            }
        </script>
        <dx:BootstrapFileManager runat="server" ID="FileManagerCustomToolbar" Height="500px" OnLoad="FileManagerCustomToolbar_Load" OnCustomCallback="FileManagerCustomToolbar_CustomCallback" 
            CustomFileSystemProviderTypeName="DevExpress.Web.Demos.Bootstrap.MetadataFileSystemProvider" Settings-EnableClientSideItemMetadata="true">
            <%--BeginHide--%>
            <CssClasses FolderContainer="fm-folders-demo" />
            <%--EndHide--%>
            <SettingsAdaptivity Enabled="true" CollapseFolderContainerAtWindowInnerWidth="991" />
            <SettingsBreadcrumbs Visible="true" />            
            <SettingsToolbar ShowPath="false">
                <Items>
                    <dx:BootstrapFileManagerToolbarCustomButton CommandName="Properties" CssClass="btn-properties" IconCssClass="fas fa-info-circle" ToolTip="Shows the properties for the selected item" />
                    <dx:BootstrapFileManagerToolbarRefreshButton BeginGroup="true" />
                    <dx:BootstrapFileManagerToolbarCustomButton BeginGroup="true" GroupName="ViewModes" IconCssClass="fas fa-th-large" Tooltip="Thumbnails" CommandName="Thumbnails" AdaptivePriority="1" AdaptiveText="Thumbnails" />
                    <dx:BootstrapFileManagerToolbarCustomButton GroupName="ViewModes" IconCssClass="fas fa-table" Tooltip="Details" CommandName="Details" AdaptivePriority="1"  AdaptiveText="Details" />
                    <dx:BootstrapFileManagerToolbarFilterBox Caption="" NullText="Search..." />
                </Items>
            </SettingsToolbar>
            <SettingsContextMenu>
                <Items>
                    <dx:BootstrapFileManagerToolbarRefreshButton />
                    <dx:BootstrapFileManagerToolbarCustomButton CommandName="Properties" Text="Properties" IconCssClass="fas fa-info-circle" ToolTip="Shows the properties for the selected item" />
                </Items>
            </SettingsContextMenu>
            <ClientSideEvents CustomCommand="onCustomToolbarCommand" ToolbarUpdating="onToolbarUpdating" SelectionChanged="onSelectionChanged" />
            <SettingsFileList ShowFolders="true">
                <ThumbnailsViewSettings ThumbnailHeight="48" ThumbnailWidth="48" />
            </SettingsFileList>
            <Settings RootFolder="~/Content/FileManager/Files" ThumbnailFolder="~/Content/FileManager/Thumbnails" />
        </dx:BootstrapFileManager>
        <dx:BootstrapPopupControl runat="server" ID="PopupControlCustomToolbar" ClientInstanceName="propertiesPopup" PopupAnimationType="Fade" CloseAnimationType="Fade"  
            HeaderText="Properties" PopupVerticalAlign="Below" PopupVerticalOffset="4" AllowDragging="true" DragElement="Header" CloseOnEscape="true" Width="320px">
            <SettingsBootstrap Sizing="Small" />
            <%--BeginCollapse--%>
            <CssClasses Content="small" Header="bg-secondary text-white py-2" CloseButton="text-white" />
            <%--EndCollapse--%>            
        </dx:BootstrapPopupControl>
    </demo:BootstrapDemoItem>
    <demo:BootstrapDemoItem runat="server" ID="CustomThumbnails">
        <script runat="server">
            Protected Sub FileManagerCustomThumbnails_CustomThumbnail(ByVal source As Object, ByVal e As DevExpress.Web.Bootstrap.BootstrapFileManagerThumbnailCreateEventArgs)
                Select Case CType(e.Item, FileManagerFile).Extension
                    Case ".avi"
                        e.ThumbnailIconCssClass = "far fa-file-video"
                    Case ".zip"
                        e.ThumbnailIconCssClass = "far fa-file-archive"
                    Case ".mp3"
                        e.ThumbnailIconCssClass = "far fa-file-audio"
                    Case ".xml"
                        e.ThumbnailIconCssClass = "far fa-file-code"
                    Case ".rtf"
                        e.ThumbnailIconCssClass = "far fa-file-word"
                    Case ".txt"
                        e.ThumbnailIconCssClass = "far fa-file-alt"
                End Select
            End Sub
        </script>
        <dx:BootstrapFileManager runat="server" ID="FileManagerCustomThumbnails" OnCustomThumbnail="FileManagerCustomThumbnails_CustomThumbnail" Height="640px">        
            <Settings RootFolder="~/Content/FileManager/Files" InitialFolder="Music" ThumbnailFolder="~/Content/FileManager/Thumbnails" />
            <%--BeginHide--%>
            <CssClasses FolderContainer="fm-folders-demo" />
            <%--EndHide--%>
            <SettingsFileList>
                <ThumbnailsViewSettings ThumbnailHeight="48" ThumbnailWidth="48" />
            </SettingsFileList>
            <SettingsAdaptivity Enabled="true" CollapseFolderContainerAtWindowInnerWidth="991" />
            <SettingsToolbar ShowPath="false" />
            <SettingsBreadcrumbs Visible="true" />            
        </dx:BootstrapFileManager>
    </demo:BootstrapDemoItem>
    <demo:BootstrapDemoItem runat="server" ID="CustomColumns">
        <script runat="server">
            Protected Sub FileManagerCustomColumns_DetailsViewCustomColumnHeaderFilterFillItems(ByVal source As Object, ByVal e As DevExpress.Web.Bootstrap.BootstrapFileManagerDetailsViewCustomColumnHeaderFilterFillItemsEventArgs)
                If e.Column.Name.Equals("Type") Then
                    e.Values.Clear()
                    e.AddShowAll()
                    e.AddValue("Folders", String.Empty, "Type In ('Folder','Compressed (zipped) Folder (.zip)')")
                    e.AddValue("Documents", String.Empty, "Type In ('Text Document (.txt)','Rich Text Format (.rtf)','XML Document (.xml)')")
                    e.AddValue("Images", String.Empty, "Type In ('JPG File (.jpg)','PNG File (.png)')")
                    e.AddValue("Media Files", String.Empty, "Type In ('AVI File (.avi)','MP3 File (.mp3)')")
                End If
            End Sub
        </script>
        <dx:BootstrapFileManager runat="server" ID="FileManagerCustomColumns" OnDetailsViewCustomColumnHeaderFilterFillItems="FileManagerCustomColumns_DetailsViewCustomColumnHeaderFilterFillItems" 
            CustomFileSystemProviderTypeName="DevExpress.Web.Demos.Bootstrap.MetadataFileSystemProvider" Height="480px">            
            <SettingsToolbar ShowPath="false" />
            <SettingsAdaptivity Enabled="true" CollapseFolderContainerAtWindowInnerWidth="991" />
            <%--BeginHide--%>
            <CssClasses FolderContainer="fm-folders-demo" />
            <%--EndHide--%>
            <Settings RootFolder="~/Content/FileManager/Files" ThumbnailFolder="~/Content/FileManager/Thumbnails" />
            <SettingsFileList View="Details" ShowFolders="true">
                <DetailsViewSettings>
                    <Columns>
                        <%--BeginCollapse--%>
                        <dx:BootstrapFileManagerDetailsColumn FileInfoType="Thumbnail" AdaptivePriority="2" />
                        <dx:BootstrapFileManagerDetailsColumn FileInfoType="FileName" AdaptivePriority="1" />
                        <dx:BootstrapFileManagerDetailsColumn FileInfoType="LastWriteTime" AdaptivePriority="2" />
                        <%--EndCollapse--%>
                        <dx:BootstrapFileManagerDetailsCustomColumn Caption="Type" Name="Type" ItemMetadataKey="Type" 
                            ShowHeaderFilterButton="True" AllowSort="True" AllowTextTruncationInAdaptiveMode="true" />
                        <%--BeginCollapse--%>
                        <dx:BootstrapFileManagerDetailsColumn FileInfoType="Size" AdaptivePriority="2" />
                        <%--EndCollapse--%>
                    </Columns>
                </DetailsViewSettings>
            </SettingsFileList>
        </dx:BootstrapFileManager>
    </demo:BootstrapDemoItem>
</asp:Content>
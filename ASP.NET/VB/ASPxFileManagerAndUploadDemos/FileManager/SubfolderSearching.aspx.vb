Imports System
Imports System.Collections.Generic
Imports System.Linq
Imports System.Web
Imports System.Web.UI
Imports System.Web.UI.WebControls
Imports DevExpress.Web
Imports DevExpress.Web.Demos

Namespace DevExpress.Web.Demos
    Partial Public Class FileManager_SubfolderSearching
        Inherits System.Web.UI.Page

        Protected Sub Page_Load(ByVal sender As Object, ByVal e As EventArgs)
            If Not IsPostBack Then
                SetEditorsInitialState()
                fileManager.FilterBoxText = "g"
            End If

            ApplyFileManagerSettings()
            cbFileListViewMode.Theme = DemoHelper.Instance.Theme
            cbSearchViewMode.Theme = DemoHelper.Instance.Theme
            cbSearchFilesInSubfolders.Theme = DemoHelper.Instance.Theme
        End Sub

        Private Sub SetEditorsInitialState()
            cbSearchViewMode.DataSource = System.Enum.GetValues(GetType(FileManagerFilteredFileListViewMode))
            cbSearchViewMode.SelectedIndex = 0
            cbSearchViewMode.DataBind()

            cbFileListViewMode.DataSource = System.Enum.GetValues(GetType(FileListView))
            cbFileListViewMode.SelectedIndex = 0
            cbFileListViewMode.DataBind()
        End Sub
        Private Sub ApplyFileManagerSettings()
            fileManager.SettingsFiltering.FilterBoxMode = If(cbSearchFilesInSubfolders.Checked, FileManagerFilterBoxMode.Subfolders, FileManagerFilterBoxMode.CurrentFolder)
            fileManager.SettingsFiltering.FilteredFileListView = DirectCast(System.Enum.Parse(GetType(FileManagerFilteredFileListViewMode), cbSearchViewMode.SelectedItem.Text), FileManagerFilteredFileListViewMode)
            fileManager.SettingsFileList.View = DirectCast(System.Enum.Parse(GetType(FileListView), cbFileListViewMode.SelectedItem.Text), FileListView)
        End Sub
    End Class
End Namespace

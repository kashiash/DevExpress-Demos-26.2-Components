Imports System
Imports System.Web.UI
Imports DevExpress.Web.Demos

Namespace DevExpress.Web.Demos
    Partial Public Class FileManager_GridViewMode
        Inherits Page

        Protected Sub Page_Load(ByVal sender As Object, ByVal e As EventArgs)
            DemoHelper.Instance.PrepareControlOptions(OptionsFormLayout, New ControlOptionsSettings With {.ColumnMinWidth = 250, .RightBlockWidth = 270, .ColumnCountMode = RecalculateColumnCountMode.ChildGroups})
            If IsPostBack Then
                fileManager.SettingsFileList.DetailsViewSettings.AllowColumnResize = allowColumnResize.Checked
                fileManager.SettingsFileList.DetailsViewSettings.AllowColumnDragDrop = allowColumnDragDrop.Checked
                fileManager.SettingsFileList.DetailsViewSettings.AllowColumnSort = allowColumnSort.Checked
                fileManager.SettingsFileList.DetailsViewSettings.ShowHeaderFilterButton = showHeaderFilterButton.Checked
            End If
        End Sub
    End Class
End Namespace

Imports System
Imports System.Web.UI
Imports DevExpress.Web
Imports DevExpress.Web.Demos

Namespace DevExpress.Web.Demos
    Partial Public Class FileManager_MultipleFileSelection
        Inherits Page

        Protected Sub Page_Load(ByVal sender As Object, ByVal e As EventArgs)
            DemoHelper.Instance.PrepareControlOptions(OptionsFormLayout, New ControlOptionsSettings With {.ColumnMinWidth = 380, .RightBlockWidth = 400, .ColumnCountMode = RecalculateColumnCountMode.ChildGroups})
            If IsPostBack Then
                Dim selectedViewMode As FileListView = DirectCast(System.Enum.Parse(GetType(FileListView), ddlViewMode.SelectedItem.Value.ToString()), FileListView)
                If Not ASPxFileManager1.SettingsFileList.View.Equals(selectedViewMode) Then
                    ASPxFileManager1.SettingsFileList.View = selectedViewMode
                End If
            End If
        End Sub
    End Class
End Namespace

Imports System
Imports System.Web.UI
Imports DevExpress.Web.Demos

Namespace DevExpress.Web.Demos
    Partial Public Class Shaping_Export
        Inherits Page

        Protected Sub Page_Load(ByVal sender As Object, ByVal e As EventArgs)
            If Not IsPostBack Then
                treeList.DataBind()
                treeList.ExpandToLevel(1)
            End If
            treeList.SettingsExport.AutoWidth = chkAutoWidth.Checked
            treeList.SettingsExport.ExpandAllNodes = chkExpandAll.Checked
            treeList.SettingsExport.ShowTreeButtons = chkShowTreeButtons.Checked

            DemoHelper.Instance.PrepareControlOptions(OptionsFormLayout, New ControlOptionsSettings With {.ColumnMinWidth = 250, .RightBlockWidth = 270, .ColumnCountMode = RecalculateColumnCountMode.RootGroup})
        End Sub
    End Class
End Namespace

Imports DevExpress.Web.Demos
Imports System

Namespace DevExpress.Web.Demos
    Partial Public Class Exporting_ExcelDataAware
        Inherits System.Web.UI.Page

        Protected Sub Page_Load(ByVal sender As Object, ByVal e As EventArgs)
            GridViewFeaturesHelper.SetupGlobalGridViewBehavior(Grid)

            If Not IsPostBack Then
                Grid.ExpandRow(0)
            End If
            Grid.SettingsExport.ExportSelectedRowsOnly = Convert.ToBoolean(ExportRowTypeComboBox.SelectedIndex)
            ExportRowTypeComboBox.Theme = DemoHelper.Instance.Theme
        End Sub
    End Class
End Namespace

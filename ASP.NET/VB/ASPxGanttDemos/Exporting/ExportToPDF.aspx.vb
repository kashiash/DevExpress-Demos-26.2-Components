Imports System
Imports System.Web.UI.WebControls
Imports DevExpress.Web.Demos

Namespace DevExpress.Web.Demos
    Partial Public Class Exporting_ExportToPDF
        Inherits System.Web.UI.Page

        Protected Sub Page_Init()
            DemoHelper.Instance.ControlAreaMaxWidth = Unit.Percentage(100)
            DemoHelper.Instance.PrepareControlOptions(OptionsFormLayout, New ControlOptionsSettings With {.ColumnMinWidth = 600, .ColumnCountMode = RecalculateColumnCountMode.RootGroup})
            rangeCombo.Theme = DemoHelper.Instance.Theme
            exportModeCombo.Theme = DemoHelper.Instance.Theme
        End Sub
        Protected Sub Page_Load(ByVal sender As Object, ByVal e As EventArgs)
            startDateEdit.Date = GanttDataProvider.Tasks(1).StartDate
            endDateEdit.Date = GanttDataProvider.Tasks(1).EndDate
        End Sub

    End Class
End Namespace

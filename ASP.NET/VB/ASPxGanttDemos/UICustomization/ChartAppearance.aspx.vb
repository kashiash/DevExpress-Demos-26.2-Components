Imports DevExpress.Web.Demos
Imports System
Imports System.Web.UI
Imports System.Web.UI.WebControls

Namespace DevExpress.Web.Demos
    Partial Public Class Gantt_ChartAppearance
        Inherits Page

        Protected Sub Page_Init()
            DemoHelper.Instance.ControlAreaMaxWidth = Unit.Percentage(100)
            DemoHelper.Instance.PrepareControlOptions(OptionsFormLayout, New ControlOptionsSettings With {.ColumnMinWidth = 600, .ColumnCountMode = RecalculateColumnCountMode.RootGroup})
            ViewTypeCombo.Theme = DemoHelper.Instance.Theme
            TitlePositionCombo.Theme = DemoHelper.Instance.Theme
            ShowResourcesCheckbox.Theme = DemoHelper.Instance.Theme
            ShowDependenciesCheckbox.Theme = DemoHelper.Instance.Theme
            CustomizeTaskTooltip.Theme = DemoHelper.Instance.Theme
        End Sub

        Protected Sub Page_Load()
            Gantt.ClientSideEvents.TooltipShowing = ""
            If CustomizeTaskTooltip.Checked Then
                Gantt.ClientSideEvents.TooltipShowing = "onShowTooltip"
            End If
            If Not IsPostBack Then
                startDateEdit.Date = New Date(Date.Now.Year, 2, 15)
                endDateEdit.Date = New Date(Date.Now.Year, 7, 11)
                Gantt.SettingsGanttView.StartDateRange = startDateEdit.Date
                Gantt.SettingsGanttView.EndDateRange = endDateEdit.Date
            End If
        End Sub
    End Class
End Namespace

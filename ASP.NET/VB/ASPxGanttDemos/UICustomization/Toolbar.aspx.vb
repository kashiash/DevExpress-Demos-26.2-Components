Imports DevExpress.Web.ASPxGantt
Imports DevExpress.Web.Demos
Imports System.Web.UI
Imports System.Web.UI.WebControls

Namespace DevExpress.Web.Demos
    Partial Public Class Gantt_Toolbar
        Inherits Page

        Protected Sub Page_Init()
            DemoHelper.Instance.ControlAreaMaxWidth = Unit.Percentage(100)
            AlignCombo.Theme = DemoHelper.Instance.Theme
            ShowToolbarCheckbox.Theme = DemoHelper.Instance.Theme
        End Sub

        Protected Sub Page_Load()
            Gantt.SettingsToolbar.Visible = ShowToolbarCheckbox.Checked
            Dim align As String = AlignCombo.Value.ToString()
            Select Case align
                Case "Left"
                    Gantt.SettingsToolbar.Alignment = GanttToolbarAlignment.Left
                Case "Justify"
                    Gantt.SettingsToolbar.Alignment = GanttToolbarAlignment.Justify
                Case "Right"
                    Gantt.SettingsToolbar.Alignment = GanttToolbarAlignment.Right
            End Select
        End Sub
    End Class
End Namespace

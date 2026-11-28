Imports System
Imports System.Web.UI
Imports System.Web.UI.WebControls
Imports DevExpress.Web.Demos

Namespace DevExpress.Web.Demos
    Partial Public Class Gantt_Validation
        Inherits Page

        Protected Sub Page_Init()
            DemoHelper.Instance.ControlAreaMaxWidth = Unit.Percentage(100)
        End Sub

        Protected Sub Page_Load(ByVal sender As Object, ByVal e As EventArgs)
            Gantt.SettingsValidation.AutoUpdateParentTasks = AutoUpdateParentTasksCheckbox.Checked
            Gantt.SettingsValidation.EnableDependencyValidation = EnableDependencyValidationCheckbox.Checked
            Gantt.SettingsValidation.EnablePredecessorGap = EnablePredecessorGapCheckbox.Checked

            Gantt.DataBind()
            AutoUpdateParentTasksCheckbox.Theme = DemoHelper.Instance.Theme
            EnableDependencyValidationCheckbox.Theme = DemoHelper.Instance.Theme
            EnablePredecessorGapCheckbox.Theme = DemoHelper.Instance.Theme
        End Sub
    End Class
End Namespace

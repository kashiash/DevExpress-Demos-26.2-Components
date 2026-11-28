Imports System
Imports DevExpress.Web.ASPxScheduler
Imports DevExpress.Web.Demos
Imports System.Web.UI.WebControls
Imports DevExpress.XtraScheduler

Namespace DevExpress.Web.Demos
    Partial Public Class StandaloneControls_ResourceNavigator
        Inherits System.Web.UI.Page

        Protected Sub Page_Init()
            DemoHelper.Instance.ControlAreaMaxWidth = Unit.Pixel(800)
            DemoHelper.Instance.PrepareControlOptions(OptionsFormLayout, New ControlOptionsSettings With {.ColumnMinWidth = 370, .RightBlockWidth = 420, .ColumnCountMode = RecalculateColumnCountMode.ChildGroups})
            chShowResourceColor.Theme = DemoHelper.Instance.Theme
            chShowExpandButton.Theme = DemoHelper.Instance.Theme
        End Sub
        Protected Sub Page_Load(ByVal sender As Object, ByVal e As EventArgs)
            ApplySchedulerSettings()
            ApplySettingsTokens(ASPxScheduler1.ResourceNavigator.SettingsTokens)
            ApplySettingsTokens(ASPxResourceNavigator1.Properties.SettingsTokens)

            SchedulerDemoUtils.ApplyDefaults(Me, ASPxScheduler1)
            SchedulerDemoUtils.ApplyWorkTime(Me, ASPxScheduler1)
            DataHelper.SetupDefaultMappings(ASPxScheduler1)
            DataHelper.ProvideRowInsertion(ASPxScheduler1, AppointmentDataSource)
            DataHelper.SetupStatuses(ASPxScheduler1)
            DataHelper.SetupLabels(ASPxScheduler1)
            ASPxScheduler1.DataBind()
        End Sub

        Private Sub ApplySettingsTokens(ByVal SettingsTokens As ResourceNavigatorTokensProperties)
            SettingsTokens.ShowResourceColor = chShowResourceColor.Checked
            SettingsTokens.ShowExpandButton= chShowExpandButton.Checked
        End Sub
        Private Sub ApplySchedulerSettings()
            ASPxScheduler1.ResourceNavigator.Visibility = CType(cbVisibility.Value, ResourceNavigatorVisibility)
            ASPxScheduler1.ResourceNavigator.Mode = CType(cbMode.Value, ResourceNavigatorMode)
            ASPxResourceNavigator1.Properties.Mode = CType(cbMode.Value, ResourceNavigatorMode)
        End Sub
    End Class
End Namespace

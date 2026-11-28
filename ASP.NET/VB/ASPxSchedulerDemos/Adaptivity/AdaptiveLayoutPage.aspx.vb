Imports System
Imports DevExpress.Web.ASPxScheduler
Imports DevExpress.XtraScheduler
Imports Microsoft.AspNet.EntityDataSource

Namespace DevExpress.Web.Demos
    Partial Public Class ViewTypes_AdaptiveLayoutPage
        Inherits System.Web.UI.Page

        Protected Sub Page_Load(ByVal sender As Object, ByVal e As EventArgs)
            DataHelper.SetupDefaultMappings(ASPxScheduler1)
            DataHelper.ProvideRowInsertion(ASPxScheduler1, AppointmentDataSource)
            DataHelper.SetupStatuses(ASPxScheduler1)
            DataHelper.SetupLabels(ASPxScheduler1)
            ASPxScheduler1.OptionsToolTips.ShowSelectionToolTip = False
            ASPxScheduler1.DataBind()
        End Sub
    End Class
End Namespace

Imports System.Web.UI
Imports DevExpress.Web.ASPxScheduler

Namespace DevExpress.Web.Demos
    Partial Public Class UserForms_ScriptRecurrenceForm
        Inherits ASPxSchedulerClientFormBase

        Public Overrides ReadOnly Property ClassName() As String
            Get
                Return "ASPxClientRecurrenceAppointmentForm"
            End Get
        End Property

        Protected Overrides Function GetChildControls() As Control()

            Dim controls_Renamed() As Control = { edtDailyRecurrenceControl, edtWeeklyRecurrenceControl, edtMonthlyRecurrenceControl, edtYearlyRecurrenceControl, edtRecurrenceTypeEdit, edtRecurrenceRangeControl}
            Return controls_Renamed
        End Function
    End Class
End Namespace

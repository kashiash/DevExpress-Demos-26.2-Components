Imports System.Web
Imports DevExpress.Web.ASPxScheduler

Namespace DevExpress.Web.Demos.Bootstrap
    Partial Public Class HorizontalAlldayAreaAppointment
        Inherits System.Web.UI.UserControl

        Public ReadOnly Property TemplateContainer() As HorizontalAppointmentTemplateContainer
            Get
                Return CType(Parent, HorizontalAppointmentTemplateContainer)
            End Get
        End Property

        Public Function GetSubject() As String
            Return HttpUtility.HtmlEncode(TemplateContainer.AppointmentViewInfo.Appointment.Subject)
        End Function
        Public Function GetLocationText() As String
            Dim location = TemplateContainer.AppointmentViewInfo.Appointment.Location
            If String.IsNullOrEmpty(location) Then
                Return String.Empty
            Else
                Return String.Format("({0})", HttpUtility.HtmlEncode(location))
            End If
        End Function
    End Class
End Namespace

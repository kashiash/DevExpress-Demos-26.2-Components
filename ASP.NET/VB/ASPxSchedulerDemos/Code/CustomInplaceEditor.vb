Imports System
Imports System.Web.UI.WebControls
Imports DevExpress.Web.ASPxScheduler
Imports DevExpress.Web.ASPxScheduler.Internal

Namespace DevExpress.Web.Demos
    Public Class MyInplaceEditorSaveCallbackCommand
        Inherits AppointmentInplaceEditorSaveCallbackCommand

        Public Sub New(ByVal control As DevExpress.Web.ASPxScheduler.ASPxScheduler)
            MyBase.New(control)
        End Sub
        Protected Overrides Sub AssignControllerValues()
            Dim txSubject As TextBox = CType(FindControlByID("txSubject"), TextBox)
            If txSubject IsNot Nothing Then
                Controller.Subject = txSubject.Text
            End If
        End Sub
    End Class
End Namespace

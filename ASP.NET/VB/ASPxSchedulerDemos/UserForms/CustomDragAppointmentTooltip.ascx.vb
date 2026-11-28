Imports System
Imports System.Data
Imports System.Configuration
Imports System.Collections
Imports System.Web
Imports System.Web.Security
Imports System.Web.UI
Imports System.Web.UI.WebControls
Imports System.Web.UI.WebControls.WebParts
Imports System.Web.UI.HtmlControls
Imports DevExpress.Web.ASPxScheduler

Namespace DevExpress.Web.Demos
    Partial Public Class UserForms_CustomDragAppointmentToolTip
        Inherits ASPxSchedulerToolTipBase

        Public Overrides ReadOnly Property ClassName() As String
            Get
                Return "ASPxCustomClientAppointmentDragTooltip"
            End Get
        End Property
        Public Overrides ReadOnly Property ToolTipShowStem() As Boolean
            Get
                Return True
            End Get
        End Property

        Protected Sub Page_Load(ByVal sender As Object, ByVal e As EventArgs)
        End Sub
        Protected Overrides Function GetChildControls() As Control()

            Dim controls_Renamed() As Control = { lblInterval }
            Return controls_Renamed
        End Function
    End Class
End Namespace

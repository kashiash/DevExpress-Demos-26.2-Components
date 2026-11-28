Imports System
Imports System.Collections.Generic
Imports System.Linq
Imports System.Web
Imports System.Web.UI
Imports System.Web.UI.WebControls

Namespace DevExpress.Web.Demos.Bootstrap
    Partial Public Class Shared_IFrameViewer
        Inherits UserControl

        Public Sub New()
            Orientation = Orientation.Vertical
        End Sub
        Protected Overrides Sub OnLoad(ByVal e As EventArgs)
            MyBase.OnLoad(e)
            QrcodeLink.Attributes("href") = ResolveUrl(IFrameSrc)
            QrcodeImg.Attributes("src") = String.Format("{0}?url={1}", ResolveUrl("~/Shared/FullScreenViewerQRCode.aspx"), ResolveUrl(IFrameSrc))

            DataBind()
        End Sub

        Public ReadOnly Property IFrameSrc() As String
            Get
                Return ResolveClientUrl("~/Shared/IFrameDocument.aspx") & "?demoUrl=" & DemoUrl
            End Get
        End Property
        Public Property DemoUrl() As String
        Public Property Orientation() As Orientation
        Public Property Large() As Boolean

        Public Function GetDeviceOrientationSelector() As String
            Return (If(Orientation = Orientation.Horizontal, "horizontal", "")) + (If(Large, " large", ""))
        End Function
        Public Function GetButtonOrientationSelector(ByVal orientation As Orientation) As String
            Return If(Me.Orientation = orientation, "active", "")
        End Function
    End Class
End Namespace

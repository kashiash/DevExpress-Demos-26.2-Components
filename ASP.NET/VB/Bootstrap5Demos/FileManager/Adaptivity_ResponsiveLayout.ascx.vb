Imports System
Imports System.Collections.Generic
Imports System.Linq
Imports System.Web
Imports System.Web.UI
Imports System.Web.UI.WebControls

Namespace DevExpress.Web.Demos.Bootstrap
    Partial Public Class FileManager_Adaptivity_ResponsiveLayout
        Inherits System.Web.UI.UserControl

        Protected Sub Page_Init(ByVal sender As Object, ByVal e As EventArgs)
            FileManagerDemoUtils.AttachDefaultEventHandlers(FileManagerResponsiveLayout)
        End Sub
    End Class
End Namespace

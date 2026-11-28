Imports System

Namespace DevExpress.Web.Demos.Bootstrap
    Partial Public Class FileManager_Default
        Inherits System.Web.UI.Page

        Protected Sub Page_Load(ByVal sender As Object, ByVal e As EventArgs)
            FileManagerDemoUtils.AttachDefaultEventHandlers(FileManagerOverview)
        End Sub
    End Class
End Namespace

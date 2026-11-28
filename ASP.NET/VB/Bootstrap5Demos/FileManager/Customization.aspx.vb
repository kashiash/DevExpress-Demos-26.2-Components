Imports System
Imports System.Collections.Generic
Imports System.Linq
Imports System.Web
Imports System.Web.UI
Imports System.Web.UI.WebControls

Namespace DevExpress.Web.Demos.Bootstrap
    Partial Public Class FileManager_Customization
        Inherits System.Web.UI.Page

        Protected Sub Page_Init(ByVal sender As Object, ByVal e As EventArgs)
            FileManagerDemoUtils.AttachDefaultEventHandlers(FileManagerCustomProvider)
            FileManagerDemoUtils.AttachDefaultEventHandlers(FileManagerCustomToolbar)
            FileManagerDemoUtils.AttachDefaultEventHandlers(FileManagerCustomThumbnails)
            FileManagerDemoUtils.AttachDefaultEventHandlers(FileManagerCustomColumns)
        End Sub
    End Class
End Namespace

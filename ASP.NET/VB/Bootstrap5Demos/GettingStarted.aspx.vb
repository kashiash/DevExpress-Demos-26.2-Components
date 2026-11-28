Imports DevExpress.Web.Demos
Imports System
Imports System.Collections.Generic
Imports System.Linq
Imports System.Web
Imports System.Web.UI
Imports System.Web.UI.WebControls

Namespace DevExpress.Web.Demos.Bootstrap
    Partial Public Class GettingStarted
        Inherits System.Web.UI.Page

        Protected Sub Page_Load(ByVal sender As Object, ByVal e As EventArgs)
            GettingStartedSections.DataSource = BootstrapDemosModel.Instance.GettingsStarted.Sections
            GettingStartedSections.DataBind()
        End Sub
        Public Function GetProcessedDescription(ByVal dataItem As Object) As String
            Return DirectCast(dataItem, GettingStartedSectionModel).GetProcessedDescription()
        End Function
    End Class
End Namespace

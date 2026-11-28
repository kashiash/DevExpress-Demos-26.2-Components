Imports System
Imports System.IO
Imports System.Linq
Imports DevExpress.Web.ASPxScheduler
Imports DevExpress.Web.Demos

Namespace DevExpress.Web.Demos.Bootstrap
    Partial Public Class ResourceHeader
        Inherits System.Web.UI.UserControl

        Public ReadOnly Property TemplateContainer() As ResourceHeaderTemplateContainer
            Get
                Return CType(Parent, ResourceHeaderTemplateContainer)
            End Get
        End Property

        Public Function GetImageContent(ByVal id As Object) As Byte()
            Using context = New MedicsSchedulingDBContextSL()
                Dim medicID As Integer = Convert.ToInt32(id)
                Return context.Medics.Single(Function(medic) medic.ID.Equals(medicID)).PhotoBytes
            End Using
        End Function
    End Class
End Namespace

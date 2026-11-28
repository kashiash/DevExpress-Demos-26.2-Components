Imports System
Imports System.Collections.Generic
Imports System.Drawing
Imports System.Drawing.Imaging
Imports System.IO
Imports System.Linq
Imports System.Web
Imports System.Web.UI
Imports System.Web.UI.WebControls
Imports DevExpress.Web.Demos

Namespace DevExpress.Web.Demos
    Partial Public Class HintControl_HintForGridCell
        Inherits Page

        Protected Sub Page_Load(ByVal sender As Object, ByVal e As EventArgs)
            If Not String.IsNullOrEmpty(Request.Params("photo")) Then
                WriteBinaryImage(Request.Params("photo"))
            End If
        End Sub

        Private Sub WriteBinaryImage(ByVal key As String)
            Dim image() As Byte = GetImage(key)
            If image IsNot Nothing Then
                Response.ContentType = "image/jpeg"
                Using ms As New MemoryStream(image)
                    ms.WriteTo(Response.OutputStream)
                End Using
            End If
            Response.End()
        End Sub
        Private Function GetImage(ByVal id As String) As Byte()
            Using context As New NorthwindContext()
                Dim employeeId As Integer = Convert.ToInt32(id)
                Dim employee = context.Employees.Single(Function(em) em.EmployeeID = employeeId)
                Return employee.Photo
            End Using
        End Function
    End Class
End Namespace

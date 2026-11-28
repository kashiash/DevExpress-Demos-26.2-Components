Imports System
Imports System.Drawing
Imports System.Drawing.Imaging
Imports System.IO
Imports System.Web.UI
Imports System.Linq
Imports DevExpress.Web.Demos

Namespace DevExpress.Web.Demos
    Partial Public Class Rows_FocusedRow
        Inherits Page

        Protected Sub Page_Load(ByVal sender As Object, ByVal e As EventArgs)
            GridViewFeaturesHelper.SetupGlobalGridViewBehavior(grid)

            If Not String.IsNullOrEmpty(Request.Params("Photo")) Then
                PostImage(Request.Params("Photo"))
            End If
        End Sub

        Private Sub PostImage(ByVal id As String)
            Dim image() As Byte = FindImage(id)
            WriteBinaryImage(image)
        End Sub
        Private Sub WriteBinaryImage(ByVal image() As Byte)
            If image IsNot Nothing Then
                Response.ContentType = "image/jpeg"
                Using ms As New MemoryStream(image)
                    Using bmp As Bitmap = CType(Bitmap.FromStream(ms), Bitmap)
                        bmp.Save(Response.OutputStream, ImageFormat.Jpeg)
                    End Using
                End Using
            Else
                Response.ContentType = "image/gif"
            End If
            Response.End()
        End Sub
        Private Function FindImage(ByVal id As String) As Byte()
            Dim employeeId As Integer = Nothing
            If Not Integer.TryParse(id, employeeId) Then
                Return Nothing
            End If
            Return FindImageCore(employeeId)
        End Function
        Private Function FindImageCore(ByVal employeeId As Integer) As Byte()
            Using context As New NorthwindContext()
                Dim employee = context.Employees.Single(Function(em) em.EmployeeID = employeeId)
                Return employee.Photo
            End Using
        End Function
    End Class
End Namespace

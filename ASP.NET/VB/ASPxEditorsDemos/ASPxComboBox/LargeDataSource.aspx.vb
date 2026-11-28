Imports System
Imports System.Web.UI
Imports DevExpress.Web
Imports DevExpress.Web.Demos
Imports System.Linq
Imports System.Web.UI.WebControls

Namespace DevExpress.Web.Demos
    Partial Public Class ASPxComboBox_LargeDataSource
        Inherits Page

        Shared Sub New()
            PersonDataGenerator.Register()
        End Sub
        Protected Sub Page_Init(ByVal sender As Object, ByVal e As EventArgs)
            Dim isReady = DatabaseGenerator.IsReady(CreateDatabaseControl.TableKey)
            CreateDatabaseControl.Visible = Not isReady
            Demo.Visible = isReady
        End Sub

        Protected Sub Page_Load(ByVal sender As Object, ByVal e As EventArgs)
            DemoHelper.Instance.ControlAreaMinHeight = Unit.Pixel(300)
            If DatabaseGenerator.IsReady(CreateDatabaseControl.TableKey) AndAlso (Not IsPostBack) Then
                ASPxComboBox1.Focus()
            End If
        End Sub

        Protected Sub ASPxComboBox_OnItemsRequestedByFilterCondition_SQL(ByVal source As Object, ByVal e As ListEditItemsRequestedByFilterConditionEventArgs)

            Dim context_Renamed As New LargeDatabaseContext()
            ASPxComboBox1.DataSource = context_Renamed.Persons.OrderBy(Function(p) p.FirstName + p.LastName).Where(Function(p) (p.LastName + p.FirstName).Contains(e.Filter)).Skip(e.BeginIndex).Take(e.EndIndex - e.BeginIndex + 1).ToList()
            ASPxComboBox1.DataBind()
        End Sub

        Protected Sub ASPxComboBox_OnItemRequestedByValue_SQL(ByVal source As Object, ByVal e As ListEditItemRequestedByValueEventArgs)
            Dim value As Long = 0
            If e.Value Is Nothing OrElse (Not Int64.TryParse(e.Value.ToString(), value)) Then
                Return
            End If

            Dim context_Renamed = New LargeDatabaseContext()
            ASPxComboBox1.DataSource = context_Renamed.Persons.Where(Function(p) p.ID = value).ToList()
            ASPxComboBox1.DataBind()
        End Sub

          Protected Sub FilterMinLengthSpinEdit_ValueChanged(ByVal sender As Object, ByVal e As EventArgs)
            ASPxComboBox1.FilterMinLength = CInt((DirectCast(sender, ASPxSpinEdit).Number))
          End Sub
    End Class
End Namespace

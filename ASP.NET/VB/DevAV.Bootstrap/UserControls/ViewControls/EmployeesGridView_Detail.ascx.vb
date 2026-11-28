Imports System.Web
Imports System.Linq
Imports DevExpress.DevAV

Namespace DevExpress.Web.Demos.Bootstrap
    Partial Public Class UserControls_ViewControls_EmployeesGridView_Detail
        Inherits DetailUserControl

        Public ReadOnly Property SelectedEmployee() As Employee
            Get
                Return DataProvider.Employees.FirstOrDefault(Function(e) e.Id = SelectedItemID)
            End Get
        End Property
        Public ReadOnly Property SelectedEmployeeOnClick() As String
            Get
                If SelectedEmployee IsNot Nothing Then
                    Return String.Format("DevAV.Page.EmployeeEditButton_Click(""{0}"")", SelectedEmployee.Id)
                End If
                Return ""
            End Get
        End Property

        Public Overrides Sub Update()
            Dim employee = SelectedEmployee
            If employee IsNot Nothing Then
                DetailsPageControl.Visible = True

                EmployeeImage.ImageUrl = DemoUtils.ImageLoader.EmployeeImageVirtPath(employee.Id)

                EmployeeName.InnerHtml = HttpUtility.HtmlEncode(String.Format("{0} {1}", employee.FirstName, employee.LastName))
                EmployeeTitle.InnerHtml = HttpUtility.HtmlEncode(employee.Title)

                Dim address = employee.Address
                DetailsAddressText.InnerHtml = HttpUtility.HtmlEncode(address.Line) & "<br />" & HttpUtility.HtmlEncode(address.City) & ", " & HttpUtility.HtmlEncode(address.State) & ", " & HttpUtility.HtmlEncode(address.ZipCode)
                DetailsPhoneText.InnerHtml = HttpUtility.HtmlEncode(employee.HomePhone)
                DetailsEmailText.InnerHtml = HttpUtility.HtmlEncode(employee.Email)
            Else
                DetailsPageControl.Visible = False
                EmployeeImage.ImageUrl = String.Empty

                EmployeeName.InnerHtml = "None"
                EmployeeTitle.InnerHtml = "None"

                DetailsAddressText.InnerHtml = "None"
                DetailsPhoneText.InnerHtml = "None"
                DetailsEmailText.InnerHtml = "None"
            End If
            BindEvaluationGrid(employee)
            BindTaskGridView(employee)
        End Sub

        Protected Sub BindTaskGridView(ByVal employee As Employee)
            TasksGrid.DataSource = If(employee IsNot Nothing, employee.AssignedTasks, Nothing)
            TasksGrid.DataBind()
            DemoUtils.EnsureGridFocusedRowIndex(TasksGrid)
        End Sub
        Protected Sub BindEvaluationGrid(ByVal employee As Employee)
            EvaluationGrid.DataSource = If(employee IsNot Nothing, employee.Evaluations, Nothing)
            EvaluationGrid.DataBind()
            DemoUtils.EnsureGridFocusedRowIndex(EvaluationGrid)
        End Sub
    End Class
End Namespace

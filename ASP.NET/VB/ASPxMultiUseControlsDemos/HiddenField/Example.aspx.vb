Imports System
Imports System.Web.UI
Imports System.Web.UI.WebControls
Imports DevExpress.Web.Demos

Namespace DevExpress.Web.Demos
    Partial Public Class HiddenField_Example
        Inherits Page

        Private Enum ViewType
            season
            month
            preview
        End Enum
        Private Shared seasons() As String = { "Winter", "Spring", "Summer", "Autumn" }
        Private Shared months()() As String = {
            New String(){ "December", "January", "February" },
            New String(){ "March", "April", "May" },
            New String(){ "June", "July", "August" },
            New String(){ "September", "October", "November" }
        }

        Protected Sub Page_Load(ByVal sender As Object, ByVal e As EventArgs)
            DemoHelper.Instance.ControlAreaMaxWidth = Unit.Percentage(100)
            rblSeasons.Theme = DemoHelper.Instance.Theme
            rblMonths.Theme = DemoHelper.Instance.Theme
            btnSubmit.Theme = DemoHelper.Instance.Theme
            btnNext.Theme = DemoHelper.Instance.Theme
            btnPrev.Theme = DemoHelper.Instance.Theme

            If Not IsPostBack Then
                ResetAnswers()
            End If
            LoadView()
        End Sub

        Protected Sub btnSubmit_Click(ByVal sender As Object, ByVal e As EventArgs)
            Response.Redirect(Request.Url.PathAndQuery, True)
        End Sub

        Private Sub LoadView()
            mvVoting.ActiveViewIndex = CInt((hfAnswers("questionIndex")))
            Select Case CType(mvVoting.ActiveViewIndex, ViewType)
                Case ViewType.season
                    LoadSeasons()
                Case ViewType.month
                    LoadMonths()
                Case ViewType.preview
                    LoadPreview()
            End Select
        End Sub

        Private Sub LoadSeasons()
            rblSeasons.Items.Clear()
            rblSeasons.Items.AddRange(seasons)
            rblSeasons.SelectedIndex = CInt((hfAnswers("season")))
        End Sub

        Private Sub LoadMonths()
            rblMonths.Items.Clear()
            rblMonths.Items.AddRange(months(CInt((hfAnswers("season")))))
            rblMonths.SelectedIndex = CInt((hfAnswers("month")))
        End Sub

        Private Sub LoadPreview()
            Dim seasonIndex As Integer = CInt((hfAnswers("season")))
            Dim monthIndex As Integer = CInt((hfAnswers("month")))
            lblSelectedSeason.Text = seasons(seasonIndex)
            lblSelectedMonth.Text = months(seasonIndex)(monthIndex)
        End Sub

        Private Sub ResetAnswers()
            hfAnswers("questionIndex") = 0
            hfAnswers("season") = 0
            hfAnswers("month") = 0
        End Sub
    End Class
End Namespace

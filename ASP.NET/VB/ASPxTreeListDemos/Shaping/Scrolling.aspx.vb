Imports System
Imports System.Web.UI.WebControls
Imports DevExpress.Web
Imports DevExpress.Web.Demos

Namespace DevExpress.Web.Demos
    Partial Public Class Shaping_Scrolling
        Inherits System.Web.UI.Page

        Protected Sub Page_Load(ByVal sender As Object, ByVal e As EventArgs)
            If Not IsPostBack Then
                For Each name As String In System.Enum.GetNames(GetType(ScrollBarMode))
                    HorzScrollCombo.Items.Add(name)
                    VertScrollCombo.Items.Add(name)
                Next name
                HorzScrollCombo.Text = ScrollBarMode.Auto.ToString()
                VertScrollCombo.Text = ScrollBarMode.Auto.ToString()

                treeList.DataBind()
                treeList.ExpandAll()
            End If

            treeList.Settings.HorizontalScrollBarMode = DirectCast(System.Enum.Parse(GetType(ScrollBarMode), HorzScrollCombo.Text), ScrollBarMode)
            treeList.Settings.VerticalScrollBarMode = DirectCast(System.Enum.Parse(GetType(ScrollBarMode), VertScrollCombo.Text), ScrollBarMode)
            DemoHelper.Instance.ControlAreaMaxWidth = Unit.Pixel(800)
            HorzScrollCombo.Theme = DemoHelper.Instance.Theme
            VertScrollCombo.Theme = DemoHelper.Instance.Theme
        End Sub
    End Class
End Namespace

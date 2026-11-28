Imports DevExpress.Web
Imports DevExpress.Web.Demos
Imports System
Imports System.Collections.Generic
Imports System.Linq
Imports System.Web
Imports System.Web.UI
Imports System.Web.UI.WebControls

Namespace DevExpress.Web.Demos
    Partial Public Class DateTime_MonthYearPicker
        Inherits System.Web.UI.Page

        Protected Sub Page_Load(ByVal sender As Object, ByVal e As EventArgs)
            dateEdit1.Date = Date.Today
            dateEdit2.Date = Date.Today
            dateEdit3.Date = Date.Today
        End Sub
    End Class
End Namespace

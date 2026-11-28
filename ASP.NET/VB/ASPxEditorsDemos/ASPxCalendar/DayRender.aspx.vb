Imports System
Imports System.Collections.Generic
Imports System.Drawing
Imports System.Globalization
Imports System.IO
Imports System.Web
Imports System.Web.UI
Imports System.Xml
Imports DevExpress.Web

Namespace DevExpress.Web.Demos
    Partial Public Class ASPxCalendar_DayRender
        Inherits Page

        Private xml As XmlDocument

        Protected Sub Page_Load(ByVal sender As Object, ByVal e As EventArgs)
            Dim xmlContent As String = File.ReadAllText(MapPath("~/App_Data/CalendarNotes.xml"))
            Me.xml = DevExpress.Utils.SafeXml.CreateDocument(xmlContent)
        End Sub

        Protected Sub ASPxCalendar_DayCellInitialize(ByVal sender As Object, ByVal e As CalendarDayCellInitializeEventArgs)
            If GetNoteNodes(e.Date).Count > 0 Then
                e.IsWeekend = False
            Else
                e.IsWeekend = True
            End If
        End Sub

        Protected Sub ASPxCalendar_DayCellPrepared(ByVal sender As Object, ByVal e As CalendarDayCellPreparedEventArgs)
            If GetNoteNodes(e.Date).Count > 0 Then
                e.TextControl.CssClass = "highlightedDate"
                e.Cell.Attributes.Add("data-info", GetNote(e.Date))
            End If
        End Sub

        Private Function GetDateString(ByVal [date] As Date) As String
            Return [date].ToString("M/d/yyyy", CultureInfo.InvariantCulture)
        End Function

        Private Function GetNote(ByVal [date] As Date) As String
            Dim list As New List(Of String)()
            For Each node As XmlNode In GetNoteNodes([date])
                list.Add(HttpUtility.HtmlEncode(node.Attributes("Text").Value))
            Next node
            Return GetDateString([date]) & "|" & String.Join("<br/><br/>", list.ToArray())
        End Function

        Private Function GetNoteNodes(ByVal [date] As Date) As XmlNodeList
            Dim dateString = GetDateString([date])
'#pragma warning disable DX0025 ' use safe string formatting
            Return Me.xml.SelectNodes(String.Format("//Notes/Note[@Date='{0}']", dateString))
'#pragma warning restore DX0025
        End Function
    End Class
End Namespace

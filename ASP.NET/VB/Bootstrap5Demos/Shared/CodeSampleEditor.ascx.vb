Imports System
Imports System.Collections.Generic
Imports System.Text.RegularExpressions
Imports System.Web.UI

Namespace DevExpress.Web.Demos.Bootstrap
    Partial Public Class Shared_CodeSampleEditor
        Inherits System.Web.UI.UserControl

        Private Class CodeSample
            Public Sub New(ByVal _scenario As String, ByVal _codeSnippet As String)
                Scenario = _scenario
                CodeSnippet = _codeSnippet
            End Sub

            Public Property Scenario() As String
            Public Property CodeSnippet() As String
        End Class

        Public Sub SetCodeSamples(ByVal codeSamples As IEnumerable(Of Object))
            Dim codeSamplesList = New List(Of CodeSample)()
            For Each codeSample In codeSamples
                codeSamplesList.Add(New CodeSample(DataBinder.GetPropertyValue(codeSample, "Scenario").ToString(), DataBinder.GetPropertyValue(codeSample, "CodeSnippet").ToString()))
            Next codeSample
            If codeSamplesList.Count > 0 Then
                CodeSampleRepeater.DataSource = codeSamplesList
                CodeSampleRepeater.DataBind()
                DataBind()
            End If
        End Sub
    End Class
End Namespace

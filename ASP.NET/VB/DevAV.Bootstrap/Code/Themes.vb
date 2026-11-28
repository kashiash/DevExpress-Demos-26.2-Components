Imports System
Imports System.Collections.Generic
Imports System.IO
Imports System.Reflection
Imports System.Web
Imports System.Xml.Serialization
Imports DevExpress.Utils

Namespace DevExpress.Web.Demos.Bootstrap
    Public Class ThemeModel
        <XmlAttribute>
        Public Property Name() As String
        <XmlAttribute>
        Public Property Title() As String
    End Class

    <XmlRoot("Themes")>
    Public Class ThemesModel
        Private Shared _current As ThemesModel
        Private Shared ReadOnly _currentLock As New Object()

        Private _themes As New List(Of ThemeModel)()

        Public Shared ReadOnly Property Current() As ThemesModel
            Get
                SyncLock _currentLock
                    If _current Is Nothing Then
                        Dim path = HttpContext.Current.Server.MapPath("~/App_Data/Themes.xml")
                        Using stream As Stream = New FileStream(path, FileMode.Open)
                            _current = SafeXml.Deserialize(Of ThemesModel)(stream)
                        End Using
                    End If
                    Return _current
                End SyncLock
            End Get
        End Property

        <XmlElement("Theme")>
        Public ReadOnly Property Themes() As List(Of ThemeModel)
            Get
                Return _themes
            End Get
        End Property
    End Class

End Namespace

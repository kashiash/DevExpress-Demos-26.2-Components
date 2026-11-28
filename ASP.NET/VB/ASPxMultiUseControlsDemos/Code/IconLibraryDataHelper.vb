Imports System
Imports System.Collections.Generic
Imports System.ComponentModel
Imports System.Linq
Imports System.Text.RegularExpressions
Imports DevExpress.Web.ASPxThemes
Imports DevExpress.Web.Internal

Namespace DevExpress.Web.Demos
    Public Class IconInfo
        Public Sub New(ByVal name As String, ByVal fullIconID As String, ByVal iconGroup As String)
            IconName = name
            Me.FullIconID = fullIconID
            Me.IconGroup = iconGroup

            AdditionalIcons = New List(Of String)()
        End Sub
        Public Property IconGroup() As String
        Public Property IconName() As String
        Public Property FullIconID() As String

        Public Property AdditionalIcons() As List(Of String)
    End Class
    Public NotInheritable Class IconLibraryDataHelper

        Private Sub New()
        End Sub


        Public Shared Function GenerateIconList() As List(Of IconInfo)
            Dim list As New List(Of IconInfo)()
            Dim iconNames As List(Of String) = GetType(IconID).GetFields().Select(Function(x) x.GetValue("").ToString()).ToList()
            iconNames.Sort()

            Dim cache As New Dictionary(Of String, IconInfo)()

            For Each fullIconID In iconNames
                Dim iconGroup As String = GetIconGroup(fullIconID)
                If Not cache.ContainsKey(iconGroup) Then
                    Dim iconDisplayName As String = GetIconDisplayName(fullIconID)

                    Dim icon As New IconInfo(iconDisplayName, fullIconID, iconGroup)
                    cache.Add(iconGroup, icon)
                    list.Add(icon)
                Else
                    Dim currentIcon As IconInfo = cache(iconGroup)
                    If fullIconID.Contains("32x32") Then
                        currentIcon.AdditionalIcons.Add(currentIcon.FullIconID)
                        currentIcon.FullIconID = fullIconID
                    Else
                        currentIcon.AdditionalIcons.Add(fullIconID)
                    End If
                End If
            Next fullIconID
            Return list
        End Function

        Private Shared Function GetIconDisplayName(ByVal fullIconID As String) As String
            Dim iconNameParts As List(Of String) = fullIconID.Split("_"c).ToList()
            Dim keyWordsToRemove As New List(Of String)() From {"svg", "white", "gray", "dark", "16x16", "32x32"}

            iconNameParts.RemoveAll(Function(x) keyWordsToRemove.Contains(x) OrElse keyWordsToRemove.Exists(Function(e) x.StartsWith(e)))
            Dim iconName As String = ""

            If iconNameParts.Count > 3 Then
                iconName = iconNameParts(iconNameParts.Count - 2) & " " & iconNameParts(iconNameParts.Count - 1)
            Else
                iconName = iconNameParts(iconNameParts.Count - 1)
            End If

            Return If(iconName.Length > 30, iconName.Substring(0, 30), iconName)
        End Function

        Private Shared Function GetIconGroup(ByVal fullIconID As String) As String
            Return fullIconID.Replace("16x16", "").Replace("32x32", "")
        End Function
    End Class
End Namespace

Imports DevExpress.Web.Internal
Imports System.Collections
Imports System.IO
Imports System.Linq
Imports System.Web
Imports System.Web.UI.WebControls
Imports System.Xml.Linq

Namespace DevExpress.Web.Demos
    Public NotInheritable Class ImageDataLargeRepository

        Private Sub New()
        End Sub

        Public Shared Function GetData(ByVal xmlFileName As String) As IEnumerable
            Dim xml = File.ReadAllText(HttpContext.Current.Server.MapPath(xmlFileName))
            Dim doc As XDocument = DevExpress.Utils.SafeXml.CreateXDocument(xml)
            Dim items = From xe In doc.Element("items").Elements("item")
                        Select New With {Key .ImageUrl = xe.Attribute("ImageUrl").Value, Key .ThumbnailUrl = xe.Attribute("ThumbnailUrl").Value}
            Return Enumerable.Range(0, 100).Select(Function(l) items.Select(Function(f) New With {Key .ImageUrl = UrlUtils.MakeVirtualPathAppAbsolute(f.ImageUrl), Key .ThumbnailUrl = UrlUtils.MakeVirtualPathAppAbsolute(f.ThumbnailUrl)})).SelectMany(Function(l) l).ToList()
        End Function
    End Class
End Namespace

<%@ Page Language="C#" AutoEventWireup="true" Inherits="DevExpress.Web.Demos.Adaptivity_AdaptiveLayoutPage" Codebehind="AdaptiveLayoutPage.aspx.cs" %>
<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <meta name="viewport" content="width=device-width, user-scalable=no, maximum-scale=1.0, minimum-scale=1.0" />
    <title>Adaptive Layout - ASP.NET Diagram Control</title>
        <style>
        html, body, form
        {
            padding: 0;
            margin: 0;
            height: 100%;
        }
        form .diagram {
            border: none;
        }
    </style>
</head>
<body>
    <form id="form1" runat="server">
        <dx:ASPxDiagram ID="Diagram" runat="server" Width="100%" Height="100%" CssClass="diagram" AutoZoom="FitToWidth">
        </dx:ASPxDiagram>
    </form>
</body>
</html>

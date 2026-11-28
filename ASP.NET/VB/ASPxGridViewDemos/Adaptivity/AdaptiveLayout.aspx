<%@ Page Language="vb" MasterPageFile="~/DeviceViewer.master" CodeBehind="~/Adaptivity/AdaptiveLayout.aspx.vb" Inherits="DevExpress.Web.Demos.Adaptivity_AdaptiveLayout" AutoEventWireup="True" %>
<script runat="server">
    Protected Sub Page_Load(ByVal sender As Object, ByVal e As EventArgs)
        TryCast(Master, DeviceViewer).Url = "~/Adaptivity/AdaptiveLayoutPage.aspx"
    End Sub
</script>
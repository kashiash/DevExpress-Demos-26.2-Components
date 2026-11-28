<%@ Page Language="vb" MasterPageFile="~/DeviceViewer.master" CodeBehind="~/Adaptivity/AdaptiveLayoutWithFormLayout.aspx.vb" Inherits="DevExpress.Web.Demos.Adaptivity_AdaptiveLayoutWithFormLayout" AutoEventWireup="True" %>
<script runat="server">
    Protected Sub Page_Load(ByVal sender As Object, ByVal e As EventArgs)
        TryCast(Master, DeviceViewer).Url = "~/Adaptivity/AdaptiveLayoutWithFormLayoutPage.aspx"
    End Sub
</script>
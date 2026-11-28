<%@ Page Language="C#" MasterPageFile="~/DeviceViewer.master" CodeBehind="~/Adaptivity/AdaptiveLayoutWithFormLayout.aspx.cs" Inherits="DevExpress.Web.Demos.Adaptivity_AdaptiveLayoutWithFormLayout" AutoEventWireup="True" %>
<script runat="server">
    protected void Page_Load(object sender, EventArgs e) {
        (Master as DeviceViewer).Url = "~/Adaptivity/AdaptiveLayoutWithFormLayoutPage.aspx";
    }
</script>

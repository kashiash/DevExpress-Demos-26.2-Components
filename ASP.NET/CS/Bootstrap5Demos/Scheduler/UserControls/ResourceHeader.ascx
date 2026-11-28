<%@ Control Language="C#" AutoEventWireup="true" Inherits="DevExpress.Web.Demos.Bootstrap.ResourceHeader" Codebehind="ResourceHeader.ascx.cs" %>
<div class="scheduler-resource-header text-center">
    <dx:BootstrapBinaryImage runat="server" Width="80px"
        ContentBytes='<%# GetImageContent(TemplateContainer.Resource.Id) %>'
        AlternateText='<%# TemplateContainer.Resource.Caption %>' 
        ToolTip='<%# TemplateContainer.Resource.Caption %>'>
    </dx:BootstrapBinaryImage><br />
    <span><%# TemplateContainer.Resource.Caption %></span>
</div>

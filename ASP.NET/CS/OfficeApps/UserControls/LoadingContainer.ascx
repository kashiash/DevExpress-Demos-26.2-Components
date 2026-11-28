<%@ Control Language="C#" AutoEventWireup="true" Inherits="DevExpress.Web.Demos.LoadingContainer" Codebehind="LoadingContainer.ascx.cs" %>
<div class="loading-container">
    <div class="app-info">
        <img runat="server" class="app-icon" ID="AppIcon" src="./" />
        <span runat="server" class="app-title" ID="AppTitle"></span>
    </div>
    <div class="progress-bar-container">
        <div class="progress-bar">
        </div>
    </div>
</div>

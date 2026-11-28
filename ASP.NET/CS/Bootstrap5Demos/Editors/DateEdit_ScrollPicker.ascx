<%--BeginHide--%>
<%@ Control Language="C#" AutoEventWireup="true" Inherits="DevExpress.Web.Demos.Bootstrap.Editors_DateEdit_ScrollPicker" Codebehind="DateEdit_ScrollPicker.ascx.cs" %>
<div class="container mt-2">
<%--EndHide--%>
    <dx:BootstrapDateEdit ID="DateEditScrollPicker" runat="server" PickerDisplayMode="Auto" Caption="Choose a date">
        <SettingsAdaptivity Mode="OnWindowInnerWidth" SwitchToModalAtWindowInnerWidth="750" />
        <TimeSectionProperties Visible="true" />
        <CalendarProperties HighlightToday="false" ShowTodayButton="false" ShowClearButton="false" />
    </dx:BootstrapDateEdit>
<%--BeginHide--%>
</div>
<%--EndHide--%>

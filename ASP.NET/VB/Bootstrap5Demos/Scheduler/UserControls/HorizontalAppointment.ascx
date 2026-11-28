<%@ Control Language="vb" AutoEventWireup="true"
    Inherits="DevExpress.Web.Demos.Bootstrap.HorizontalAppointment" Codebehind="HorizontalAppointment.ascx.vb" %>
<div class="scheduler-apt-template-bg">
    <div class="bg-primary card">
    </div>
</div>
<div class="scheduler-apt-template-text horizontal text-white">
  <p><%#GetStartTime()%></p>
  <p class="subject">
      <%
      If TemplateContainer.AppointmentViewInfo.Appointment.IsRecurring Then
      %>
        <span class="fa fa-sync"></span>
      <%
      End If
      %>
      <span class="font-weight-bold"><%#GetSubject()%></span>
      <span><%#GetLocationText()%></span>
  </p>
  <p><%#GetEndTime()%></p>
</div>
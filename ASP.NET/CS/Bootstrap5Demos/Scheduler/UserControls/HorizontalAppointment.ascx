<%@ Control Language="C#" AutoEventWireup="true"
    Inherits="DevExpress.Web.Demos.Bootstrap.HorizontalAppointment" Codebehind="HorizontalAppointment.ascx.cs" %>
<div class="scheduler-apt-template-bg">
    <div class="bg-primary card">
    </div>
</div>
<div class="scheduler-apt-template-text horizontal text-white">
  <p><%# GetStartTime() %></p>
  <p class="subject">
      <% if(TemplateContainer.AppointmentViewInfo.Appointment.IsRecurring) { %>
        <span class="fa fa-sync"></span>
      <% } %>
      <span class="font-weight-bold"><%# GetSubject() %></span>
      <span><%# GetLocationText() %></span>
  </p>
  <p><%# GetEndTime() %></p>
</div>

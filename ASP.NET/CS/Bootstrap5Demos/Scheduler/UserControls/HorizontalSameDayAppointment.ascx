<%@ Control Language="C#" AutoEventWireup="true"
    Inherits="DevExpress.Web.Demos.Bootstrap.HorizontalSameDayAppointment" Codebehind="HorizontalSameDayAppointment.ascx.cs" %>
<div class="scheduler-apt-template-bg">
    <div class="bg-primary card">
    </div>
</div>
<div class="scheduler-apt-template-text text-white">
  <p><%# GetStartTime() %> - <%# GetEndTime() %></p>
  <p>
      <span class="font-weight-bold"><%# GetSubject() %></span>
      <span><%# GetLocationText() %></span>
  </p>
  <p><%# GetDescription() %></p>
  <% if(TemplateContainer.AppointmentViewInfo.Appointment.IsRecurring) { %>
    <p class="images text-right"><span class="fa fa-sync"></span></p>
  <% } %>
</div>

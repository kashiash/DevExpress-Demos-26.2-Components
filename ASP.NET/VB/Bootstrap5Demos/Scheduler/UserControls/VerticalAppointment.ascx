<%@ Control Language="vb" AutoEventWireup="true"
    Inherits="DevExpress.Web.Demos.Bootstrap.VerticalAppointment" Codebehind="VerticalAppointment.ascx.vb" %>
<div class="scheduler-apt-template-bg">
    <div class="bg-primary card">
    </div>
</div>
<div class="scheduler-apt-template-text text-white">
  <p>
      <span class="font-weight-bold"><%#GetSubject()%></span>
      <span><%#GetLocationText()%></span>
  </p>
  <p><%#GetDescription()%></p>
  <%
  If TemplateContainer.AppointmentViewInfo.Appointment.IsRecurring Then
  %>
    <p class="images text-right"><span class="fa fa-sync"></span></p>
  <%
  End If
  %>
</div>
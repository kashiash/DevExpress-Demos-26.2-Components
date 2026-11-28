<%@ Control Language="C#" AutoEventWireup="true"
    Inherits="DevExpress.Web.Demos.Bootstrap.HorizontalAlldayAreaAppointment" Codebehind="HorizontalAlldayAreaAppointment.ascx.cs" %>
<div class="scheduler-apt-template-bg">
    <div class="bg-primary card">
    </div>
</div>
<div class="scheduler-apt-template-text horizontal-all-day text-white">
    <p class="subject">
        <% if(TemplateContainer.AppointmentViewInfo.Appointment.IsRecurring) { %>
        <span class="fa fa-sync"></span>
        <% } %>
        <span class="font-weight-bold"><%# GetSubject() %></span>
        <span><%# GetLocationText() %></span>
    </p>
</div>

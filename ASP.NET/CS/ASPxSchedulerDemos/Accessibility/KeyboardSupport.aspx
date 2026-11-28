<%@ Page Language="C#" MasterPageFile="~/Site.master" AutoEventWireup="true"
    Inherits="DevExpress.Web.Demos.KeyboardSupport" Codebehind="KeyboardSupport.aspx.cs" %>
<asp:Content ContentPlaceHolderID="ContentHolder" runat="server">
    <script type="text/javascript">
        function onShortcut(scheduler, args) {
            if (args.commandName == "inplaceEditForm") {
                var selectedInterval = scheduler.GetSelectedInterval()
                scheduler.ShowInplaceEditor(selectedInterval.GetStart(), selectedInterval.GetEnd(), scheduler.GetSelectedResource());
                args.handled = true;
            }
        }
    </script>
    <dx:ASPxScheduler ID="ASPxScheduler1" ClientInstanceName="ASPxClientScheduler1" runat="server" Width="100%" ActiveViewType="Day"
        AppointmentDataSourceID="AppointmentDataSource" ResourceDataSourceID="efResourceDataSource">
        <ClientSideEvents Shortcut="onShortcut"/>
    </dx:ASPxScheduler>
    <demo:SchedulerDemoDataSource runat="server" ID="AppointmentDataSource" DataSourceID="efAppointmentDataSource" IsSiteMode="True"></demo:SchedulerDemoDataSource>
    <ef:EntityDataSource ID="efAppointmentDataSource" runat="server" ContextTypeName="DevExpress.Web.Demos.MedicsSchedulingDBContext" EntitySetName="MedicalAppointments"
        EnableInsert="true" EnableUpdate="true" EnableDelete="true" EnableFlattening="false" />
    <ef:EntityDataSource ID="efResourceDataSource" runat="server" ContextTypeName="DevExpress.Web.Demos.MedicsSchedulingDBContext" EntitySetName="Medics" EnableFlattening="false" />
</asp:Content>

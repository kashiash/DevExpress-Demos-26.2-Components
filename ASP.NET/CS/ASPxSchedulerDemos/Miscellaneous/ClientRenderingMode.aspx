<%@ Page Language="C#" MasterPageFile="~/Site.master" AutoEventWireup="true" Inherits="DevExpress.Web.Demos.Miscellaneous_ClientRenderingMode" Codebehind="ClientRenderingMode.aspx.cs" %>
<asp:Content ID="ControlOptionsTopContent" ContentPlaceHolderID="ControlOptionsTopHolder" runat="server">
    <script type="text/javascript">
        function UpdateScheduler(s, e) {
            DemoScheduler.Refresh();
        }
        function OnBeginCallback(s, e) {
            ClientCommandNameLabel.SetText(e.command);
            ClientTimeLabel.SetText("working...");
            this.startCallbackTime = performance.now();
        }
        function OnEndCallback(s, e) {
            ClientTimeLabel.SetText(Math.round(performance.now() - this.startCallbackTime));
        }
    </script>
    <div class="options">
        <div class="options-item">
            <dx:ASPxCheckBox ID="cbEnableClientRender" runat="server" Text="EnableClientRender" >
                <ClientSideEvents CheckedChanged="UpdateScheduler" />
            </dx:ASPxCheckBox>
        </div>
        <div class="options-item">
            <dx:ASPxFormLayout ID="FormLayout" runat="server" ShowItemCaptionColon="false" Width="100%" ColCount="1">
                <Items>
                    <dx:LayoutItem Caption="Command:">
                        <LayoutItemNestedControlCollection>
                            <dx:LayoutItemNestedControlContainer runat="server">
                                <dx:ASPxLabel runat="server" ID="CommandNameLabel" ClientInstanceName="ClientCommandNameLabel" Text="" />
                            </dx:LayoutItemNestedControlContainer>
                        </LayoutItemNestedControlCollection>
                    </dx:LayoutItem>
                    <dx:LayoutItem Caption="Time taken (ms):">
                        <LayoutItemNestedControlCollection>
                            <dx:LayoutItemNestedControlContainer runat="server">
                                <dx:ASPxLabel runat="server" ID="TimeLabel" ClientInstanceName="ClientTimeLabel" Text="..." />
                            </dx:LayoutItemNestedControlContainer>
                        </LayoutItemNestedControlCollection>
                    </dx:LayoutItem>
                </Items>
            </dx:ASPxFormLayout>
        </div>
    </div>
</asp:Content>
<asp:Content ContentPlaceHolderID="ContentHolder" runat="server">
    <dx:ASPxScheduler ID="DemoScheduler" runat="server" Width="100%" ClientInstanceName="DemoScheduler" ActiveViewType="FullWeek" GroupType="Resource"
        AppointmentDataSourceID="AppointmentDataSource" ResourceDataSourceID="efResourceDataSource">
        <ClientSideEvents 
            BeginCallback="OnBeginCallback"
            EndCallback="OnEndCallback"
        />
        <Views>
            <DayView ResourcesPerPage="3">
                <DayViewStyles ScrollAreaHeight="500px" />
            </DayView>
            <WorkWeekView ResourcesPerPage="3">
                <WorkWeekViewStyles ScrollAreaHeight="500px" />
            </WorkWeekView>
            <FullWeekView Enabled="true" ResourcesPerPage="3">
                <FullWeekViewStyles ScrollAreaHeight="500px" />
            </FullWeekView>
            <WeekView ResourcesPerPage="3" />
            <MonthView ResourcesPerPage="3" />
            <TimelineView ResourcesPerPage="3" />
        </Views>
        <Storage EnableReminders="false">
        </Storage>
    </dx:ASPxScheduler>
    <demo:SchedulerDemoDataSource runat="server" ID="AppointmentDataSource" DataSourceID="efAppointmentDataSource" IsSiteMode="True"></demo:SchedulerDemoDataSource>
    <ef:EntityDataSource ID="efAppointmentDataSource" runat="server" ContextTypeName="DevExpress.Web.Demos.MedicsSchedulingDBContext" EntitySetName="MedicalAppointments" 
        EnableInsert="true" EnableUpdate="true" EnableDelete="true" EnableFlattening="false" />
    <ef:EntityDataSource ID="efResourceDataSource" runat="server" ContextTypeName="DevExpress.Web.Demos.MedicsSchedulingDBContext" EntitySetName="Medics" EnableFlattening="false" />
</asp:Content>

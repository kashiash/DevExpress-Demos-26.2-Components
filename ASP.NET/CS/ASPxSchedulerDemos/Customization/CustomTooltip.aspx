<%@ Page Language="C#" MasterPageFile="~/Site.master" AutoEventWireup="true"
    Inherits="DevExpress.Web.Demos.Customization_CustomTooltip" Codebehind="CustomTooltip.aspx.cs" %>
<asp:Content runat="server" ContentPlaceHolderID="CustomHeadHolder">
    <%--start highlighted block--%>
    <link href="../Content/CustomToolTip/styles.css" rel="stylesheet" type="text/css" />
    <script type="text/javascript">
        var globalMouseX = 0;
        var globalMouseY = 0;
        var mouseUpDetected = false;
        var selectionChangedDetected = false;
        function OnMouseMove(evt) {
            globalMouseX = ASPx.Evt.GetEventX(evt);
            globalMouseY = ASPx.Evt.GetEventY(evt);
            selectionChangedDetected = false;
            mouseUpDetected = false;
        }
        function OnMouseUp(evt) {
            mouseUpDetected = true;
            ShowToolTip();
        }
        function createEventHandler(funcName) {
            return new Function("event", funcName + "(event);");
        }
        function OnSelectionChanged(s, e) {
            if(!scheduler.isAllowEvent)
                return;
            selectionChangedDetected = true;
            ShowToolTip();
        }
        function ShowToolTip() {
            if(selectionChangedDetected && mouseUpDetected && scheduler.GetSelectedAppointmentIds().length === 0) {
                scheduler.ShowSelectionToolTip(globalMouseX, globalMouseY);
                selectionChangedDetected = false;
                mouseUpDetected = false;
            }
        }
        function OnBeginCallback() {
            delete scheduler.isAllowEvent;
        }
        function OnEndCallback() {
            scheduler.isAllowEvent = true;
        }
        function OnControlInitialized() {
            ASPx.Evt.AttachEventToElement(document, "mousemove", createEventHandler("OnMouseMove"));
            ASPx.Evt.AttachEventToElement(document, "mouseup", createEventHandler("OnMouseUp"));
            scheduler.isAllowEvent = true;
        }
    </script>
    <%--end highlighted block--%>
</asp:Content>
<asp:Content ID="ControlOptionsTopContent" ContentPlaceHolderID="ControlOptionsTopHolder" runat="server">
    <div class="options">
        <div class="options-item">
            <dx:ASPxCheckBox ID="chkEnableSelectionToolTip" runat="server" Text="Enable Selection ToolTip" Checked="True" >
                <ClientSideEvents CheckedChanged="function(s, e) { scheduler.RaiseCallback('EnableToolTipCallback|selection=' + s.GetChecked()); }" />
            </dx:ASPxCheckBox>
        </div>
        <div class="options-item">
            <dx:ASPxCheckBox ID="chkEnableAppointmentToolTip" runat="server" Text="Enable Appointment ToolTip" Checked="True" >
                <ClientSideEvents CheckedChanged="function(s, e) { scheduler.RaiseCallback('EnableToolTipCallback|appointment=' + s.GetChecked()); }" />
            </dx:ASPxCheckBox>
        </div>
        <div class="options-item">
            <dx:ASPxCheckBox ID="chkEnableAppointmentDragToolTip" runat="server" Text="Enable Appointment Drag ToolTip" Checked="True" >
                <ClientSideEvents CheckedChanged="function(s, e) { scheduler.RaiseCallback('EnableToolTipCallback|drag=' + s.GetChecked()); }" />
            </dx:ASPxCheckBox>
        </div>
    </div>
</asp:Content>
<asp:Content ContentPlaceHolderID="ContentHolder" runat="server">
    <dx:ASPxScheduler ID="ASPxScheduler1" runat="server" GroupType="Resource" ActiveViewType="WorkWeek"
        ClientInstanceName="scheduler" OnBeforeExecuteCallbackCommand="OnSchedulerBeforeExecuteCallbackCommand"
        AppointmentDataSourceID="AppointmentDataSource" ResourceDataSourceID="efResourceDataSource">
        <ResourceNavigator EnableIncreaseDecrease="false" />
        <ClientSideEvents SelectionChanged="function(s,e) { OnSelectionChanged(s, e); }"
            BeginCallback="function(s,e) { OnBeginCallback(s, e); }" EndCallback="function(s,e) {OnEndCallback(s,e); }" />
        <Storage EnableReminders="False">
            <Appointments>
                <CustomFieldMappings>
                    <dx:ASPxAppointmentCustomFieldMapping Member="ContactInfo" Name="ContactInfo"></dx:ASPxAppointmentCustomFieldMapping>
                </CustomFieldMappings>
            </Appointments>
        </Storage>
        <OptionsToolTips AppointmentToolTipUrl="~/UserForms/CustomAppointmentTooltip.ascx"
            AppointmentDragToolTipUrl="~/UserForms/CustomDragAppointmentTooltip.ascx" SelectionToolTipUrl="~/UserForms/CustomSelectionTooltip.ascx"
            AppointmentToolTipCornerType="None" SelectionToolTipCornerType="None" />
        <Views>
            <DayView ResourcesPerPage="3" />
            <WorkWeekView ResourcesPerPage="1" />
            <FullWeekView Enabled="true" ResourcesPerPage="1" />
            <WeekView Enabled="false"/>
            <TimelineView ResourcesPerPage="1" />
        </Views>
    </dx:ASPxScheduler>
    <demo:SchedulerDemoDataSource runat="server" ID="AppointmentDataSource" DataSourceID="efAppointmentDataSource" IsSiteMode="True"></demo:SchedulerDemoDataSource>
    <ef:EntityDataSource ID="efAppointmentDataSource" runat="server" ContextTypeName="DevExpress.Web.Demos.MedicsSchedulingDBContext" EntitySetName="MedicalAppointments" 
        EnableInsert="true" EnableUpdate="true" EnableDelete="true" EnableFlattening="false" />
    <ef:EntityDataSource ID="efResourceDataSource" runat="server" ContextTypeName="DevExpress.Web.Demos.MedicsSchedulingDBContext" EntitySetName="Medics" EnableFlattening="false" />
    <dx:ASPxGlobalEvents ID="ASPxGlobalEvents1" runat="server">
        <ClientSideEvents ControlsInitialized="function(s, e) { OnControlInitialized(s,e); }" />
    </dx:ASPxGlobalEvents>
</asp:Content>

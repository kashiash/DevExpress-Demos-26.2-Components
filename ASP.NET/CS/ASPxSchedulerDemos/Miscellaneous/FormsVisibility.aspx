<%@ Page Language="C#" MasterPageFile="~/Site.master" AutoEventWireup="true"
    Inherits="DevExpress.Web.Demos.Miscellaneous_FormsVisibility" Codebehind="FormsVisibility.aspx.cs" %>
<asp:Content ID="ControlOptionsTopContent" ContentPlaceHolderID="ControlOptionsTopHolder" runat="server">
    <div class="options">
        <div class="options-item">
            <dx:ASPxRadioButtonList ID="rbVisibility" runat="server" ValueType="System.Int32" 
                SelectedIndex="1" RepeatDirection="Horizontal" TextWrap="False" Caption="Form Display Mode" CaptionSettings-Position="Top"
                ItemSpacing="10px">
                <Border BorderStyle="None" />
                <Items>
                    <dx:ListEditItem Text="None" Value="0" />
                    <dx:ListEditItem Text="Popup Window" Value="1" />
                    <dx:ListEditItem Text="Fill Control Area" Value="2" />
                </Items>
                <Paddings Padding="0px" PaddingTop="0px" />
                <ClientSideEvents SelectedIndexChanged="function(s, e) { ASPxClientScheduler1.Refresh(); }" />
            </dx:ASPxRadioButtonList>
        </div>
    </div>
</asp:Content>
<asp:Content ContentPlaceHolderID="ContentHolder" runat="server">
    <dx:ASPxScheduler ID="ASPxScheduler1" ClientInstanceName="ASPxClientScheduler1" runat="server" GroupType="Resource"
        Width="100%" AppointmentDataSourceID="AppointmentDataSource" ResourceDataSourceID="efResourceDataSource">
        <ResourceNavigator EnableIncreaseDecrease="false" />
        <Views>
            <WorkWeekView ResourcesPerPage="2"/>
            <FullWeekView Enabled="true" ResourcesPerPage="2" />
            <WeekView Enabled="false" />
            <MonthView Enabled="false" />
            <TimelineView ResourcesPerPage="2">
                <TimelineViewStyles>
                    <TimelineCellBody Height="300px" />
                </TimelineViewStyles>
            </TimelineView>
        </Views>
        <Storage EnableReminders="false" />
    </dx:ASPxScheduler>
    <demo:SchedulerDemoDataSource runat="server" ID="AppointmentDataSource" DataSourceID="efAppointmentDataSource" IsSiteMode="True"></demo:SchedulerDemoDataSource>
    <ef:EntityDataSource ID="efAppointmentDataSource" runat="server" ContextTypeName="DevExpress.Web.Demos.MedicsSchedulingDBContext" EntitySetName="MedicalAppointments" 
        EnableInsert="true" EnableUpdate="true" EnableDelete="true" EnableFlattening="false" />
    <ef:EntityDataSource ID="efResourceDataSource" runat="server" ContextTypeName="DevExpress.Web.Demos.MedicsSchedulingDBContext" EntitySetName="Medics" EnableFlattening="false" />
</asp:Content>

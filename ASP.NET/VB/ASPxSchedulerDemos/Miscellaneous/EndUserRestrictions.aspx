<%@ Page Language="vb" MasterPageFile="~/Site.master" AutoEventWireup="true"
    Inherits="DevExpress.Web.Demos.Miscellaneous_EndUserRestrictions" Codebehind="EndUserRestrictions.aspx.vb" %>
<asp:Content ID="ControlOptionsTopContent" ContentPlaceHolderID="ControlOptionsTopHolder" runat="server">
    <div class="options">
        <div class="options-item">
            <dx:ASPxRadioButtonList ID="rbGroupType" runat="server" ValueType="System.Int32" Caption="Group Type" CaptionSettings-Position="Top" 
                SelectedIndex="1" RepeatDirection="Horizontal" TextWrap="False"
                ItemSpacing="10px" EnableClientSideAPI="True">
                <Border BorderStyle="None" />
                <Items>
                    <dx:ListEditItem Text="None" Value="0" />
                    <dx:ListEditItem Text="Date" Value="1" />
                    <dx:ListEditItem Text="Resource" Value="2" />
                </Items>
                <Paddings Padding="0px" />
                <ClientSideEvents SelectedIndexChanged="function(s, e) {
                    switch(s.savedSelectedIndex) {
                        case 0:
                            ASPxClientScheduler1.SetGroupType(ASPxSchedulerGroupType.None);
                            break;
                        case 1:
                            ASPxClientScheduler1.SetGroupType(ASPxSchedulerGroupType.Date);
                            break;
                        case 2:
                            ASPxClientScheduler1.SetGroupType(ASPxSchedulerGroupType.Resource);
                            break;
                        }
                    }" 
                />
            </dx:ASPxRadioButtonList>
        </div>
    </div>
</asp:Content>
<asp:Content ContentPlaceHolderID="ContentHolder" runat="server">
    <dx:ASPxLoadingPanel ID="LoadingPanel" runat="server" ClientInstanceName="LoadingPanel" ContainerElementId="ASPxRoundPanel1"
        Modal="true">
    </dx:ASPxLoadingPanel>
    <dx:ASPxScheduler ID="ASPxScheduler1" runat="server" Width="100%" ActiveViewType="Day" GroupType="Date" ClientInstanceName="ASPxClientScheduler1"
        AppointmentDataSourceID="AppointmentDataSource" ResourceDataSourceID="efResourceDataSource">
        <Views>
            <DayView ResourcesPerPage="2" DayCount="3" />
            <WorkWeekView ResourcesPerPage="2" />
            <FullWeekView Enabled="true" ResourcesPerPage="2" />
            <WeekView Enabled="false" />
            <MonthView ResourcesPerPage="2" AppointmentDisplayOptions-ShowRecurrence="true" WeekCount="4">
                <MonthViewStyles>
                    <DateCellBody Height="100px" />
                </MonthViewStyles>
            </MonthView>
            <TimelineView ResourcesPerPage="2">
                <TimelineViewStyles>
                    <TimelineCellBody Height="300px" />
                </TimelineViewStyles>
            </TimelineView>
            <AgendaView Enabled="false" />
        </Views>
        <Storage EnableReminders="false" />
        <ClientSideEvents EndCallback="function(s,e) { EnableEditors(); }" />
    </dx:ASPxScheduler>
    <demo:SchedulerDemoDataSource runat="server" ID="AppointmentDataSource" DataSourceID="efAppointmentDataSource" IsSiteMode="True"></demo:SchedulerDemoDataSource>
    <ef:EntityDataSource ID="efAppointmentDataSource" runat="server" ContextTypeName="DevExpress.Web.Demos.MedicsSchedulingDBContext" EntitySetName="MedicalAppointments" 
        EnableInsert="true" EnableUpdate="true" EnableDelete="true" EnableFlattening="false" />
    <ef:EntityDataSource ID="efResourceDataSource" runat="server" ContextTypeName="DevExpress.Web.Demos.MedicsSchedulingDBContext" EntitySetName="Medics" EnableFlattening="false" />
</asp:Content>
<asp:Content ID="ControlOptions" ContentPlaceHolderID="ControlOptionsHolder" runat="server">
    <script type="text/javascript">
        function UpdateScheduler() {
            LoadingPanel.Show();
            ASPxClientScheduler1.Refresh();            
        }
        function EnableEditors() {
            LoadingPanel.Hide();
        }
    </script>
    <dx:ASPxFormLayout ID="OptionsFormLayout" runat="server">
        <Items>
            <dx:LayoutGroup Caption="Allow appointment">
                <Items>
                    <dx:LayoutItem Caption="Create">
                        <LayoutItemNestedControlCollection>
                            <dx:LayoutItemNestedControlContainer>
                                <dx:ASPxCheckBox ID="chkAllowCreate" runat="server" Checked="True">
                                    <ClientSideEvents CheckedChanged="function(s, e) { UpdateScheduler(); }" />
                                </dx:ASPxCheckBox>
                            </dx:LayoutItemNestedControlContainer>
                        </LayoutItemNestedControlCollection>
                    </dx:LayoutItem>
                    <dx:LayoutItem Caption="Edit">
                        <LayoutItemNestedControlCollection>
                            <dx:LayoutItemNestedControlContainer>
                                <dx:ASPxCheckBox ID="chkAllowEdit" runat="server" Checked="True">
                                    <ClientSideEvents CheckedChanged="function(s, e) { UpdateScheduler(); }" />
                                </dx:ASPxCheckBox>
                            </dx:LayoutItemNestedControlContainer>
                        </LayoutItemNestedControlCollection>
                    </dx:LayoutItem>
                    <dx:LayoutItem Caption="Resize">
                        <LayoutItemNestedControlCollection>
                            <dx:LayoutItemNestedControlContainer>
                                <dx:ASPxCheckBox ID="chkAllowResize" runat="server" Checked="True">
                                    <ClientSideEvents CheckedChanged="function(s, e) { UpdateScheduler(); }" />
                                </dx:ASPxCheckBox>
                            </dx:LayoutItemNestedControlContainer>
                        </LayoutItemNestedControlCollection>
                    </dx:LayoutItem>
                    <dx:LayoutItem Caption="Conflicts">
                        <LayoutItemNestedControlCollection>
                            <dx:LayoutItemNestedControlContainer>
                                <dx:ASPxCheckBox ID="chkAllowConflicts" runat="server" Checked="True">
                                    <ClientSideEvents CheckedChanged="function(s, e) { UpdateScheduler(); }" />
                                </dx:ASPxCheckBox>
                            </dx:LayoutItemNestedControlContainer>
                        </LayoutItemNestedControlCollection>
                    </dx:LayoutItem>
                    <dx:LayoutItem Caption="Drag Between Resources">
                        <LayoutItemNestedControlCollection>
                            <dx:LayoutItemNestedControlContainer>
                                <dx:ASPxCheckBox ID="chkAllowDragBetweenResources" runat="server" Checked="True">
                                    <ClientSideEvents CheckedChanged="function(s, e) { UpdateScheduler(); }" />
                                </dx:ASPxCheckBox>
                            </dx:LayoutItemNestedControlContainer>
                        </LayoutItemNestedControlCollection>
                    </dx:LayoutItem>
                    <dx:LayoutItem Caption="Delete">
                        <LayoutItemNestedControlCollection>
                            <dx:LayoutItemNestedControlContainer>
                                <dx:ASPxCheckBox ID="chkAllowDelete" runat="server" Checked="True">
                                    <ClientSideEvents CheckedChanged="function(s, e) { UpdateScheduler(); }" />
                                </dx:ASPxCheckBox>
                            </dx:LayoutItemNestedControlContainer>
                        </LayoutItemNestedControlCollection>
                    </dx:LayoutItem>
                    <dx:LayoutItem Caption="Copy">
                        <LayoutItemNestedControlCollection>
                            <dx:LayoutItemNestedControlContainer>
                                <dx:ASPxCheckBox ID="chkAllowCopy" runat="server" Checked="True">
                                    <ClientSideEvents CheckedChanged="function(s, e) { UpdateScheduler(); }" />
                                </dx:ASPxCheckBox>
                            </dx:LayoutItemNestedControlContainer>
                        </LayoutItemNestedControlCollection>
                    </dx:LayoutItem>
                    <dx:LayoutItem Caption="Drag">
                        <LayoutItemNestedControlCollection>
                            <dx:LayoutItemNestedControlContainer>
                                <dx:ASPxCheckBox ID="chkAllowDrag" runat="server" Checked="True">
                                    <ClientSideEvents CheckedChanged="function(s, e) { UpdateScheduler(); }" />
                                </dx:ASPxCheckBox>
                            </dx:LayoutItemNestedControlContainer>
                        </LayoutItemNestedControlCollection>
                    </dx:LayoutItem>
                    <dx:LayoutItem Caption="Multi Select">
                        <LayoutItemNestedControlCollection>
                            <dx:LayoutItemNestedControlContainer>
                                <dx:ASPxCheckBox ID="chkAllowMultiSelect" runat="server" Checked="True">
                                    <ClientSideEvents CheckedChanged="function(s, e) { UpdateScheduler(); }" />
                                </dx:ASPxCheckBox>
                            </dx:LayoutItemNestedControlContainer>
                        </LayoutItemNestedControlCollection>
                    </dx:LayoutItem>
                    <dx:LayoutItem Caption="Inplace Editor">
                        <LayoutItemNestedControlCollection>
                            <dx:LayoutItemNestedControlContainer>
                                <dx:ASPxCheckBox ID="chkAllowInplaceEditor" runat="server" Checked="True">
                                    <ClientSideEvents CheckedChanged="function(s, e) { UpdateScheduler(); }" />
                                </dx:ASPxCheckBox>
                            </dx:LayoutItemNestedControlContainer>
                        </LayoutItemNestedControlCollection>
                    </dx:LayoutItem>
                </Items>
            </dx:LayoutGroup>
        </Items>
    </dx:ASPxFormLayout>
</asp:Content>
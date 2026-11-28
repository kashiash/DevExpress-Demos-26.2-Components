<%@ Page Language="C#" MasterPageFile="~/Site.master" AutoEventWireup="true"
    Inherits="DevExpress.Web.Demos.Miscellaneous_Holidays" Codebehind="Holidays.aspx.cs" %>
<asp:Content ID="ControlOptionsTopContent" ContentPlaceHolderID="ControlOptionsTopHolder" runat="server">
    <script type="text/javascript">
        function OnLocationChanged(combo) {
            ASPxClientScheduler1.Refresh();
            clientBtnGenerate.SetEnabled(combo.GetSelectedIndex() > 0);
            clientBtnClear.SetEnabled(combo.GetSelectedIndex() > 0);
        }
    </script>
    <div class="options">
        <div class="options-item">
            <dx:ASPxDateNavigator runat="server" ID="ASPxDateNavigator1" MasterControlID="ASPxScheduler1" >
                <Properties Columns="2" DayNameFormat="FirstLetter" />
            </dx:ASPxDateNavigator>
        </div>
        <div class="options-item">
            <dx:ASPxFormLayout ID="FormLayout" runat="server" ShowItemCaptionColon="false" Width="100%" ColCount="2">
                <Items>
                    <dx:LayoutItem ShowCaption="False" ColSpan="2">
                        <LayoutItemNestedControlCollection>
                            <dx:LayoutItemNestedControlContainer runat="server" >
                                <dx:ASPxComboBox ID="cbLocation" runat="server" Width="100%" SelectedIndex="1" ValueType="System.Int32" >
                                    <ClientSideEvents SelectedIndexChanged="function(s, e) { OnLocationChanged(s); }" />
                                    <Items>
                                        <dx:ListEditItem Text="Choose a location..." Value="0" />
                                        <dx:ListEditItem Text="United States" Value="1" />
                                        <dx:ListEditItem Text="United Kingdom" Value="2" />
                                        <dx:ListEditItem Text="United Arab Emirates" Value="3" />
                                        <dx:ListEditItem Text="Russia" Value="4" />
                                        <dx:ListEditItem Text="Japan" Value="5" />
                                        <dx:ListEditItem Text="India" Value="6" />
                                        <dx:ListEditItem Text="Brazil" Value="7" />
                                        <dx:ListEditItem Text="Australia" Value="8" />
                                    </Items>
                                </dx:ASPxComboBox>
                            </dx:LayoutItemNestedControlContainer>
                        </LayoutItemNestedControlCollection>
                    </dx:LayoutItem>
                    <dx:LayoutItem ShowCaption="False">
                        <LayoutItemNestedControlCollection>
                            <dx:LayoutItemNestedControlContainer runat="server">
                                <dx:ASPxButton ID="btnGenerate" runat="server" Text="Generate&nbsp;Appointments"
                                    ClientEnabled="false" ClientInstanceName="clientBtnGenerate" AutoPostBack="False" 
                                    UseSubmitBehavior="False">
                                    <ClientSideEvents Click="function(s, e) { ASPxClientScheduler1.RaiseCallback(&quot;HOLGNR|&quot;); }" />
                                </dx:ASPxButton>
                            </dx:LayoutItemNestedControlContainer>
                        </LayoutItemNestedControlCollection>
                    </dx:LayoutItem>
                    <dx:LayoutItem ShowCaption="False">
                        <LayoutItemNestedControlCollection>
                            <dx:LayoutItemNestedControlContainer runat="server">
                                <dx:ASPxButton ID="btnClear" runat="server" Text="Clear&nbsp;Appointments" ClientEnabled="false" 
                                    ClientInstanceName="clientBtnClear" AutoPostBack="False" UseSubmitBehavior="False">
                                    <ClientSideEvents Click="function(s, e) { ASPxClientScheduler1.RaiseCallback(&quot;HOLCLEAR|&quot;); }" />
                                </dx:ASPxButton>
                            </dx:LayoutItemNestedControlContainer>
                        </LayoutItemNestedControlCollection>
                    </dx:LayoutItem>
                </Items>
            </dx:ASPxFormLayout>
        </div>
    </div>
</asp:Content>
<asp:Content ContentPlaceHolderID="ContentHolder" runat="server">
    <dx:ASPxScheduler ID="ASPxScheduler1" runat="server" ActiveViewType="Agenda" ClientInstanceName="ASPxClientScheduler1"
        OnBeforeExecuteCallbackCommand="ASPxScheduler1_BeforeExecuteCallbackCommand">
        <Views>
            <DayView ShowWorkTimeOnly="True">
                <DayViewStyles ScrollAreaHeight="395px" />
            </DayView>
            <WorkWeekView ShowWorkTimeOnly="True" ShowFullWeek="True">
                <WorkWeekViewStyles ScrollAreaHeight="395px" />
            </WorkWeekView>
            <WeekView Enabled="false" />
            <FullWeekView Enabled="true" ResourcesPerPage="2">
                <FullWeekViewStyles ScrollAreaHeight="395" />
            </FullWeekView>
            <MonthView>
                <MonthViewStyles>
                    <DateCellBody Height="50px" />
                </MonthViewStyles>
            </MonthView>
            <TimelineView IntervalCount="4">
                <TimelineViewStyles>
                    <TimelineCellBody Height="400px" />
                </TimelineViewStyles>
                <Scales>
                    <dx:TimeScaleYear />
                    <dx:TimeScaleQuarter Enabled="False" />
                    <dx:TimeScaleMonth />
                    <dx:TimeScaleWeek Enabled="False" />
                    <dx:TimeScaleDay Enabled="False" />
                    <dx:TimeScaleHour Enabled="False" />
                    <dx:TimeScaleFixedInterval Enabled="False" />
                </Scales>
                <AppointmentDisplayOptions EndTimeVisibility="Never" StartTimeVisibility="Never" />
            </TimelineView>
            <AgendaView DayCount="7" />
        </Views>
        <OptionsBehavior ShowViewVisibleInterval="true" />
        <Storage EnableReminders="false">
        </Storage>
    </dx:ASPxScheduler>
    <demo:DefaultObjectDataSource runat="server" ID="DataSource1" SessionName="Holidays" />
</asp:Content>

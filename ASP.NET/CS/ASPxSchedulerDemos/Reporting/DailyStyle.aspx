<%@ Page Language="C#" MasterPageFile="~/Site.master" AutoEventWireup="true"
    Inherits="DevExpress.Web.Demos.Reporting_DailyStyle" Codebehind="DailyStyle.aspx.cs" %>
<asp:Content ID="Content1" ContentPlaceHolderID="ContentHolder" runat="server">
    <demo:ReportsDataSource runat="server" ID="ReportsDataSource1" />
    <dx:ASPxCallbackPanel ID="ReportCallbackPanel" runat="server" ClientInstanceName="ClientReportCallbackPanel" Width="100%">
        <ClientSideEvents BeginCallback="function(s, e) { if(window.ClientDocumentViewer) ClientDocumentViewer.Close(); }" />
        <PanelCollection>
            <dx:PanelContent runat="server">
                <dx:ASPxWebDocumentViewer ID="DocumentViewer" runat="server" ClientInstanceName="ClientDocumentViewer" Width="100%" Height="600px">
                    <ClientSideEvents CustomizeMenuActions="function(s, e) { DevExpress.Reporting.Viewer.Settings.EditablePreviewEnabled(false); }" />
                </dx:ASPxWebDocumentViewer>
            </dx:PanelContent>
        </PanelCollection>
    </dx:ASPxCallbackPanel>
    <script type="text/javascript">
        function ValidateDates() {
            var startDate = clientEdtStart.GetDate();
            var endDate = clientEdtEnd.GetDate();
            var delta = endDate - startDate;
            var monthDuration = 2678400000;
            if (delta < 0)
                clientEdtEnd.SetDate(startDate);
            else if (delta > monthDuration) {
                clientEdtEnd.SetDate(new Date(startDate.valueOf() + monthDuration));
            }
        }
    </script>
</asp:Content>
<asp:Content ID="ControlOptions" ContentPlaceHolderID="ControlOptionsHolder" runat="server">
    <dx:ASPxFormLayout ID="OptionsFormLayout" runat="server">
        <Items>
            <dx:LayoutGroup Caption="Daily Style Options">
                <Items>
                    <dx:LayoutItem Caption="Start">
                        <LayoutItemNestedControlCollection>
                            <dx:LayoutItemNestedControlContainer>
                                <dx:ASPxDateEdit ID="edtStart" runat="server" ClientInstanceName="clientEdtStart">
                                    <ClientSideEvents DateChanged="function(s, e) { ValidateDates(); ClientReportCallbackPanel.PerformCallback(); }"></ClientSideEvents>
                                </dx:ASPxDateEdit>
                            </dx:LayoutItemNestedControlContainer>
                        </LayoutItemNestedControlCollection>
                    </dx:LayoutItem>
                    <dx:LayoutItem Caption="End">
                        <LayoutItemNestedControlCollection>
                            <dx:LayoutItemNestedControlContainer>
                                <dx:ASPxDateEdit ID="edtEnd" runat="server" ClientInstanceName="clientEdtEnd">
                                    <ClientSideEvents DateChanged="function(s, e) { ValidateDates(); ClientReportCallbackPanel.PerformCallback(); }"></ClientSideEvents>
                                </dx:ASPxDateEdit>
                            </dx:LayoutItemNestedControlContainer>
                        </LayoutItemNestedControlCollection>
                    </dx:LayoutItem>
                    <dx:LayoutItem Caption="Resource Count">
                        <LayoutItemNestedControlCollection>
                            <dx:LayoutItemNestedControlContainer>
                                <dx:ASPxComboBox ID="cbResourceCount" runat="server" ValueType="System.Int32" SelectedIndex="1">
                                    <ClientSideEvents SelectedIndexChanged="function(s, e) { ClientReportCallbackPanel.PerformCallback(); }" />
                                    <Items>
                                        <dx:ListEditItem Text="1" Value="1"></dx:ListEditItem>
                                        <dx:ListEditItem Text="2" Value="2"></dx:ListEditItem>
                                        <dx:ListEditItem Text="3" Value="3"></dx:ListEditItem>
                                        <dx:ListEditItem Text="4" Value="4"></dx:ListEditItem>
                                    </Items>
                                </dx:ASPxComboBox>
                            </dx:LayoutItemNestedControlContainer>
                        </LayoutItemNestedControlCollection>
                    </dx:LayoutItem>
                    <dx:LayoutItem Caption="Day Count">
                        <LayoutItemNestedControlCollection>
                            <dx:LayoutItemNestedControlContainer>
                                <dx:ASPxComboBox ID="cbDayCount" runat="server" ValueType="System.Int32" SelectedIndex="1">
                                    <ClientSideEvents SelectedIndexChanged="function(s, e) { ClientReportCallbackPanel.PerformCallback(); }" />
                                    <Items>
                                        <dx:ListEditItem Text="1" Value="1"></dx:ListEditItem>
                                        <dx:ListEditItem Text="2" Value="2"></dx:ListEditItem>
                                        <dx:ListEditItem Text="3" Value="3"></dx:ListEditItem>
                                        <dx:ListEditItem Text="4" Value="4"></dx:ListEditItem>
                                    </Items>
                                </dx:ASPxComboBox>
                            </dx:LayoutItemNestedControlContainer>
                        </LayoutItemNestedControlCollection>
                    </dx:LayoutItem>
                    <dx:LayoutItem Caption="Time Scale">
                        <LayoutItemNestedControlCollection>
                            <dx:LayoutItemNestedControlContainer>
                                <dx:ASPxComboBox ID="cbTimeScale" runat="server" ValueType="System.Int32" SelectedIndex="3">
                                    <ClientSideEvents SelectedIndexChanged="function(s, e) { ClientReportCallbackPanel.PerformCallback(); }" />
                                    <Items>
                                        <dx:ListEditItem Text="5 minutes" Value="5"></dx:ListEditItem>
                                        <dx:ListEditItem Text="10 minutes" Value="10"></dx:ListEditItem>
                                        <dx:ListEditItem Text="15 minutes" Value="15"></dx:ListEditItem>
                                        <dx:ListEditItem Text="30 minutes" Value="30"></dx:ListEditItem>
                                        <dx:ListEditItem Text="1 hour" Value="60"></dx:ListEditItem>
                                        <dx:ListEditItem Text="2 hours" Value="120"></dx:ListEditItem>
                                        <dx:ListEditItem Text="3 hours" Value="180"></dx:ListEditItem>
                                        <dx:ListEditItem Text="4 hours" Value="240"></dx:ListEditItem>
                                    </Items>
                                </dx:ASPxComboBox>
                            </dx:LayoutItemNestedControlContainer>
                        </LayoutItemNestedControlCollection>
                    </dx:LayoutItem>
                    <dx:LayoutItem Caption="Print All Appointments">
                        <LayoutItemNestedControlCollection>
                            <dx:LayoutItemNestedControlContainer>
                                <dx:ASPxCheckBox ID="chkPrintAllAppointments" runat="server" Checked="True">
                                    <ClientSideEvents CheckedChanged="function(s, e) { ClientReportCallbackPanel.PerformCallback(); }" />
                                </dx:ASPxCheckBox>
                            </dx:LayoutItemNestedControlContainer>
                        </LayoutItemNestedControlCollection>
                    </dx:LayoutItem>
                </Items>
            </dx:LayoutGroup>
        </Items>
    </dx:ASPxFormLayout>
</asp:Content>

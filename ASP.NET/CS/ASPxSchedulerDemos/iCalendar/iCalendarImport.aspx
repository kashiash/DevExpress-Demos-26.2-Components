<%@ Page Language="C#" MasterPageFile="~/Site.master" AutoEventWireup="true"
    Inherits="DevExpress.Web.Demos.iCalendar_iCalendarImport" Codebehind="iCalendarImport.aspx.cs" %>
<asp:Content runat="server" ContentPlaceHolderID="CustomHeadHolder">
    <script type="text/javascript">
        function Uploader_TextChanged() {
            uploader.UploadFile();
        }
        function Uploader_FileUploadStart() {
            scheduler.ShowLoadingPanel();
        }
        function Uploader_FileUploadComplete() {
            scheduler.HideLoadingPanel();
            scheduler.RaiseCallback("IMPRTAPT|");
        }
    </script>
</asp:Content>
<asp:Content ID="ControlOptionsTopContent" ContentPlaceHolderID="ControlOptionsTopHolder" runat="server">
    <div class="options">
        <div class="options-item">
            <div style="padding-bottom: 10px;">
                <dx:ASPxLabel ID="lblSelectImage" runat="server" Text="Select iCalendar file:&nbsp;" >
                </dx:ASPxLabel>
            </div>
            <dx:ASPxUploadControl ID="ASPxUploadControl1" runat="server" OnFileUploadComplete="ASPxUploadControl1_FileUploadComplete" ClientInstanceName="uploader">
                <ValidationSettings MaxFileSize="1048576">
                </ValidationSettings>
                <ClientSideEvents TextChanged="function(s, e) { Uploader_TextChanged(); }" FilesUploadComplete="function(s, e) {Uploader_FileUploadComplete(); }"
                    FilesUploadStart="function(s, e) {Uploader_FileUploadStart(); }" />
            </dx:ASPxUploadControl>
        </div>
        <div class="options-item" style="vertical-align: bottom;">
            <dx:ASPxCheckBox ID="ASPxCheckBox1" runat="server" Text="Clear existing appointments before import" />
        </div>
    </div>
</asp:Content>
<asp:Content ID="Content1" ContentPlaceHolderID="ContentHolder" runat="server">
    <dx:ASPxScheduler ID="ASPxScheduler1" runat="server" Width="100%" ActiveViewType="WorkWeek"
        ClientInstanceName="scheduler" OnBeforeExecuteCallbackCommand="ASPxScheduler1_BeforeExecuteCallbackCommand">
        <Storage EnableReminders="false"/>
        <Views>
            <DayView>
                <DayViewStyles ScrollAreaHeight="400px" />
            </DayView>
            <WorkWeekView>
                <WorkWeekViewStyles ScrollAreaHeight="400px" />
            </WorkWeekView>
            <FullWeekView Enabled="true">
                <FullWeekViewStyles ScrollAreaHeight="400px" />
            </FullWeekView>
            <WeekView Enabled="false"></WeekView>
        </Views>
    </dx:ASPxScheduler>
    <demo:DefaultDataSources runat="server" ID="DataSource1" UniqueSessionPrefix="iCalendarImport" InitAppointments="false" />
</asp:Content>

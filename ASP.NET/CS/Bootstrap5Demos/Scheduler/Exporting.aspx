<%@ Page Language="C#" AutoEventWireup="true" Inherits="DevExpress.Web.Demos.Bootstrap.Scheduler_Exporting" MasterPageFile="~/Shared/DemoLayout.master" Codebehind="Exporting.aspx.cs" %>
<asp:Content ID="ContentHolder" ContentPlaceHolderID="Content" runat="server">
    <demo:BootstrapDemoItem runat="server" ID="iCalendarExport">
        <script type="text/javascript">
            function OnMenuClick(s, e) {
                if(e.item.GetItemCount() <= 0) {
                    if(e.item.name == "ExportAppointment")
                        buttonExport.DoClick();
                    else
                        schedulerExport.RaiseCallback("MNUAPT|" + e.item.name);
                }
            }
        </script>
        <script runat="server">
            protected void ButtonExport_Click(object sender, EventArgs e) {
                iCalendarExporter exporter = SchedulerExport.SelectedAppointments.Count > 0 ? 
                    new iCalendarExporter(SchedulerExport.Storage, SchedulerExport.SelectedAppointments) : 
                    new iCalendarExporter(SchedulerExport.Storage);
                PostCalendarFile(exporter);
            }
            protected void SchedulerExport_PopupMenuShowing(object sender, BootstrapSchedulerPopupMenuShowingEventArgs e) {
                BootstrapSchedulerPopupMenu menu = e.Menu;
                if (menu.MenuId.Equals(SchedulerMenuItemId.AppointmentMenu)) {
                    DevExpress.Web.MenuItem item = new BootstrapMenuItem("Export Appointment", "ExportAppointment");
                    menu.Items.Insert(1, item);
                    menu.ClientSideEvents.ItemClick = "function(s, e) { OnMenuClick(s,e); }";
                }
            }
            void PostCalendarFile(iCalendarExporter exporter) {
                using(MemoryStream memoryStream = new MemoryStream()) {
                    exporter.Export(memoryStream);
                    Stream outputStream = Response.OutputStream;
                    memoryStream.WriteTo(outputStream);
                    outputStream.Flush();
                }
                Response.ContentType = "text/calendar";
                Response.AddHeader("Content-Disposition", "attachment; filename=appointments.ics");
                Response.End();
            }
        </script>
        <dx:BootstrapButton ID="ButtonExport" runat="server" Text="Export appointments" ClientInstanceName="buttonExport"
            AutoPostBack="true" OnClick="ButtonExport_Click">
            <%--BeginHide--%>
            <CssClasses Control="mb-3" />
            <%--EndHide--%>
        </dx:BootstrapButton>
        
        <dx:BootstrapScheduler ID="SchedulerExport" runat="server" ActiveViewType="WorkWeek" ClientInstanceName="schedulerExport"
            OnPopupMenuShowing="SchedulerExport_PopupMenuShowing"> 
            <Views>
                <%--BeginCollapse--%>
                <DayView DayCount="2" ScrollAreaHeight="400">
                </DayView>
                <WorkWeekView ScrollAreaHeight="400">
                </WorkWeekView>
                <WeekView Enabled="false"></WeekView>
                <TimelineView Enabled="false"></TimelineView>
                <%--EndCollapse--%>
            </Views>
        </dx:BootstrapScheduler>
        <%--BeginHide--%>
        <demo:DefaultDataSources runat="server" ID="DataSourceExport" />
        <%--EndHide--%>
    </demo:BootstrapDemoItem>
    <demo:BootstrapDemoItem runat="server" ID="iCalendarImport">
        <script type="text/javascript">
            function UploadControlImport_TextChanged() {
                uploadControlImport.UploadFile();
            }
            function UploadControlImport_FileUploadStart() {
                schedulerImport.ShowLoadingPanel();
            }
            function UploadControlImport_FileUploadComplete() {
                schedulerImport.HideLoadingPanel();
                schedulerImport.PerformCallback("IMPRTAPT");
            }
        </script>
        <script runat="server">
            protected void UploadControlImport_FileUploadComplete(object sender, DevExpress.Web.FileUploadCompleteEventArgs e) {
                var uploadControl = (BootstrapUploadControl)sender;
                var uploadedFile = uploadControl.UploadedFiles[0];
                if(!IsFileNameCorrect(uploadedFile.FileName)) {
                    e.IsValid = false;
                    e.ErrorText = "Incorrect file type";
                }
                else if(uploadedFile.IsValid)
                    Session["UploadedFile"] = GetBytes(uploadedFile.FileContent);
            }
            protected void SchedulerImport_CustomCallback(object sender, DevExpress.Web.CallbackEventArgsBase e) {
                if(e.Parameter != "IMPRTAPT")
                    return;
                using(Stream stream = GetStream()) {
                    if(stream == null)
                        return;
                    SchedulerImport.Storage.Appointments.Clear();
                    iCalendarImporter importer = new iCalendarImporter(SchedulerImport.Storage);
                    importer.Import(stream);
                    Session["UploadedFile"] = null;
                }
            }
            Stream GetStream() {
                byte[] buf = Session["UploadedFile"] as byte[];
                if(buf == null)
                    return null;
                Stream stream = new MemoryStream(buf);
                return stream;
            }
            bool IsFileNameCorrect(string fileName) {
                int length = fileName.Length;
                return fileName.Substring(length - 4, 4) == ".ics";
            }
            byte[] GetBytes(Stream stream) {
                stream.Position = 0;
                byte[] buf = new byte[stream.Length];
                stream.Read(buf, 0, (int)stream.Length);
                return buf;
            }
        </script>
        <dx:BootstrapUploadControl ID="UploadControlImport" ClientInstanceName="uploadControlImport" runat="server" 
            OnFileUploadComplete="UploadControlImport_FileUploadComplete">
            <ValidationSettings MaxFileSize="1048576" />
            <ClientSideEvents TextChanged="function(s, e) { UploadControlImport_TextChanged(); }" 
                FilesUploadComplete="function(s, e) { UploadControlImport_FileUploadComplete(); }"
                FilesUploadStart="function(s, e) { UploadControlImport_FileUploadStart(); }" />
            <%--BeginHide--%>
            <CssClasses Control="ctrl-fixed-width mb-3" />
            <%--EndHide--%>
        </dx:BootstrapUploadControl>
        <dx:BootstrapScheduler ID="SchedulerImport" ClientInstanceName="schedulerImport" runat="server" ActiveViewType="WorkWeek"
            OnCustomCallback="SchedulerImport_CustomCallback">
            <Views>
                <%--BeginCollapse--%>
                <DayView DayCount="2" ScrollAreaHeight="400">
                </DayView>
                <WorkWeekView ScrollAreaHeight="400">
                </WorkWeekView>
                <WeekView Enabled="false"></WeekView>
                <TimelineView Enabled="false"></TimelineView>
                <%--EndCollapse--%>
            </Views>
        </dx:BootstrapScheduler>
        <%--BeginHide--%>
        <demo:DefaultDataSources runat="server" ID="DataSourceImport" UniqueSessionPrefix="iCalendarImport" InitAppointments="false" />
        <%--EndHide--%>
    </demo:BootstrapDemoItem>
</asp:Content>

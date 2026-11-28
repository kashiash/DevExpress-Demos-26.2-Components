Imports System
Imports DevExpress.XtraScheduler
Imports DevExpress.XtraScheduler.Reporting

Namespace DevExpress.Web.Demos
    Public Class SmartSyncPrintingReport
        Inherits DevExpress.XtraScheduler.Reporting.XtraSchedulerReport

        Private Detail As DevExpress.XtraReports.UI.DetailBand
        Private reportWeekView1 As DevExpress.XtraScheduler.Reporting.ReportWeekView
        Private WithEvents resourceInfo1 As DevExpress.XtraScheduler.Reporting.ResourceInfo
        Private xrLine1 As DevExpress.XtraReports.UI.XRLine
        Private dayViewTimeRuler1 As DevExpress.XtraScheduler.Reporting.DayViewTimeRuler
        Private dayViewTimeCells1 As DevExpress.XtraScheduler.Reporting.DayViewTimeCells
        Private reportDayView1 As DevExpress.XtraScheduler.Reporting.ReportDayView
        Private fullWeek1 As DevExpress.XtraScheduler.Reporting.FullWeek
        Private horizontalWeek1 As DevExpress.XtraScheduler.Reporting.HorizontalWeek
        Private reportMonthView1 As DevExpress.XtraScheduler.Reporting.ReportMonthView
        Private dayOfWeekHeaders1 As DevExpress.XtraScheduler.Reporting.DayOfWeekHeaders
        Private timeIntervalInfo3 As DevExpress.XtraScheduler.Reporting.TimeIntervalInfo
        Private timeIntervalInfo2 As DevExpress.XtraScheduler.Reporting.TimeIntervalInfo
        Private timeIntervalInfo1 As DevExpress.XtraScheduler.Reporting.TimeIntervalInfo

        ''' <summary>
        ''' Required designer variable.
        ''' </summary>
        Private components As System.ComponentModel.Container = Nothing
        ''' <summary>
        ''' Clean up any resources being used.
        ''' </summary>


        Public Sub New()
            InitializeComponent()
        End Sub


        Protected Overrides Sub Dispose(ByVal disposing As Boolean)
            If disposing Then
                If components IsNot Nothing Then
                    components.Dispose()
                End If
            End If
            MyBase.Dispose(disposing)
        End Sub

        #Region "Component Designer generated code"
        ''' <summary>
        ''' Required method for Designer support - do not modify
        ''' the contents of this method with the code editor.
        ''' </summary>
        Private Sub InitializeComponent()
            Dim timeOfDayInterval1 As New DevExpress.XtraScheduler.TimeOfDayInterval()
            Me.Detail = New DevExpress.XtraReports.UI.DetailBand()
            Me.timeIntervalInfo3 = New DevExpress.XtraScheduler.Reporting.TimeIntervalInfo()
            Me.horizontalWeek1 = New DevExpress.XtraScheduler.Reporting.HorizontalWeek()
            Me.reportMonthView1 = New DevExpress.XtraScheduler.Reporting.ReportMonthView()
            Me.timeIntervalInfo2 = New DevExpress.XtraScheduler.Reporting.TimeIntervalInfo()
            Me.fullWeek1 = New DevExpress.XtraScheduler.Reporting.FullWeek()
            Me.reportWeekView1 = New DevExpress.XtraScheduler.Reporting.ReportWeekView()
            Me.timeIntervalInfo1 = New DevExpress.XtraScheduler.Reporting.TimeIntervalInfo()
            Me.dayViewTimeCells1 = New DevExpress.XtraScheduler.Reporting.DayViewTimeCells()
            Me.reportDayView1 = New DevExpress.XtraScheduler.Reporting.ReportDayView()
            Me.dayOfWeekHeaders1 = New DevExpress.XtraScheduler.Reporting.DayOfWeekHeaders()
            Me.dayViewTimeRuler1 = New DevExpress.XtraScheduler.Reporting.DayViewTimeRuler()
            Me.xrLine1 = New DevExpress.XtraReports.UI.XRLine()
            Me.resourceInfo1 = New DevExpress.XtraScheduler.Reporting.ResourceInfo()
            CType(Me.reportMonthView1, System.ComponentModel.ISupportInitialize).BeginInit()
            CType(Me.reportWeekView1, System.ComponentModel.ISupportInitialize).BeginInit()
            CType(Me.reportDayView1, System.ComponentModel.ISupportInitialize).BeginInit()
            CType(Me, System.ComponentModel.ISupportInitialize).BeginInit()
            ' 
            ' Detail
            ' 
            Me.Detail.Controls.AddRange(New DevExpress.XtraReports.UI.XRControl() { Me.timeIntervalInfo3, Me.timeIntervalInfo2, Me.timeIntervalInfo1, Me.dayOfWeekHeaders1, Me.dayViewTimeRuler1, Me.fullWeek1, Me.horizontalWeek1, Me.dayViewTimeCells1, Me.xrLine1, Me.resourceInfo1})
            Me.Detail.HeightF = 792.25F
            Me.Detail.Name = "Detail"
            Me.Detail.Padding = New DevExpress.XtraPrinting.PaddingInfo(0, 0, 0, 0, 100F)
            Me.Detail.PageBreak = DevExpress.XtraReports.UI.PageBreak.AfterBand
            Me.Detail.TextAlignment = DevExpress.XtraPrinting.TextAlignment.TopLeft
            ' 
            ' timeIntervalInfo3
            ' 
            Me.timeIntervalInfo3.LocationFloat = New DevExpress.Utils.PointFloat(611F, 57.00002F)
            Me.timeIntervalInfo3.Name = "timeIntervalInfo3"
            Me.timeIntervalInfo3.SizeF = New System.Drawing.SizeF(279F, 44.79166F)
            Me.timeIntervalInfo3.TimeCells = Me.horizontalWeek1
            ' 
            ' horizontalWeek1
            ' 
            Me.horizontalWeek1.LocationFloat = New DevExpress.Utils.PointFloat(611.0002F, 139.5F)
            Me.horizontalWeek1.Name = "horizontalWeek1"
            Me.horizontalWeek1.SizeF = New System.Drawing.SizeF(279F, 505.9167F)
            Me.horizontalWeek1.View = Me.reportMonthView1
            ' 
            ' timeIntervalInfo2
            ' 
            Me.timeIntervalInfo2.LocationFloat = New DevExpress.Utils.PointFloat(317.7081F, 56.95831F)
            Me.timeIntervalInfo2.Name = "timeIntervalInfo2"
            Me.timeIntervalInfo2.SizeF = New System.Drawing.SizeF(280.2085F, 44.79168F)
            Me.timeIntervalInfo2.TimeCells = Me.fullWeek1
            ' 
            ' fullWeek1
            ' 
            Me.fullWeek1.LocationFloat = New DevExpress.Utils.PointFloat(317.7084F, 113.4583F)
            Me.fullWeek1.Name = "fullWeek1"
            Me.fullWeek1.SizeF = New System.Drawing.SizeF(280.2084F, 531.9584F)
            Me.fullWeek1.View = Me.reportWeekView1
            ' 
            ' timeIntervalInfo1
            ' 
            Me.timeIntervalInfo1.LocationFloat = New DevExpress.Utils.PointFloat(1.041476F, 56.95831F)
            Me.timeIntervalInfo1.Name = "timeIntervalInfo1"
            Me.timeIntervalInfo1.SizeF = New System.Drawing.SizeF(305.1251F, 44.79168F)
            Me.timeIntervalInfo1.TimeCells = Me.dayViewTimeCells1
            ' 
            ' dayViewTimeCells1
            ' 
            Me.dayViewTimeCells1.ExtraCells.MinCount = 1
            Me.dayViewTimeCells1.LocationFloat = New DevExpress.Utils.PointFloat(51.04167F, 113.5F)
            Me.dayViewTimeCells1.Name = "dayViewTimeCells1"
            Me.dayViewTimeCells1.ShowWorkTimeOnly = True
            Me.dayViewTimeCells1.SizeF = New System.Drawing.SizeF(255.1251F, 531.9584F)
            Me.dayViewTimeCells1.TimeScale = System.TimeSpan.Parse("01:00:00")
            Me.dayViewTimeCells1.View = Me.reportDayView1
            timeOfDayInterval1.End = System.TimeSpan.Parse("18:00:00")
            timeOfDayInterval1.Start = System.TimeSpan.Parse("09:00:00")
            Me.dayViewTimeCells1.VisibleTime = timeOfDayInterval1
            ' 
            ' dayOfWeekHeaders1
            ' 
            Me.dayOfWeekHeaders1.LocationFloat = New DevExpress.Utils.PointFloat(611.0002F, 113.5F)
            Me.dayOfWeekHeaders1.Name = "dayOfWeekHeaders1"
            Me.dayOfWeekHeaders1.SizeF = New System.Drawing.SizeF(279F, 26F)
            Me.dayOfWeekHeaders1.TimeCells = Me.horizontalWeek1
            Me.dayOfWeekHeaders1.View = Me.reportWeekView1
            ' 
            ' dayViewTimeRuler1
            ' 
            Me.dayViewTimeRuler1.LocationFloat = New DevExpress.Utils.PointFloat(1.041667F, 113.5F)
            Me.dayViewTimeRuler1.Name = "dayViewTimeRuler1"
            Me.dayViewTimeRuler1.SizeF = New System.Drawing.SizeF(50F, 531.9166F)
            Me.dayViewTimeRuler1.TimeCells = Me.dayViewTimeCells1
            Me.dayViewTimeRuler1.View = Me.reportDayView1
            ' 
            ' xrLine1
            ' 
            Me.xrLine1.LocationFloat = New DevExpress.Utils.PointFloat(0F, 42.00001F)
            Me.xrLine1.Name = "xrLine1"
            Me.xrLine1.SizeF = New System.Drawing.SizeF(890F, 8F)
            Me.xrLine1.StylePriority.UseBorderWidth = False
            ' 
            ' resourceInfo1
            ' 
            Me.resourceInfo1.Font = New Drawing.DXFont("Times New Roman", 24F)
            Me.resourceInfo1.ForeColor = System.Drawing.Color.Navy
            Me.resourceInfo1.LocationFloat = New DevExpress.Utils.PointFloat(0F, 1F)
            Me.resourceInfo1.Name = "resourceInfo1"
            Me.resourceInfo1.SizeF = New System.Drawing.SizeF(872.2085F, 33F)
            Me.resourceInfo1.TimeCells = Me.dayViewTimeCells1
            ' 
            ' Report
            ' 
            Me.Bands.AddRange(New DevExpress.XtraReports.UI.Band() { Me.Detail})
            Me.Landscape = True
            Me.PageHeight = 850
            Me.PageWidth = 1100
            Me.Version = "10.1"
            Me.Views.AddRange(New DevExpress.XtraScheduler.Reporting.ReportViewBase() { Me.reportMonthView1, Me.reportWeekView1, Me.reportDayView1})
            CType(Me.reportMonthView1, System.ComponentModel.ISupportInitialize).EndInit()
            CType(Me.reportWeekView1, System.ComponentModel.ISupportInitialize).EndInit()
            CType(Me.reportDayView1, System.ComponentModel.ISupportInitialize).EndInit()
            CType(Me, System.ComponentModel.ISupportInitialize).EndInit()

        End Sub
        #End Region

        Private Sub resourceInfo1_CustomizeText(ByVal sender As Object, ByVal e As TextCustomizingEventArgs) Handles resourceInfo1.CustomizeText
            Dim args As ResourceTextCustomizingEventArgs = CType(e, ResourceTextCustomizingEventArgs)
            If (args.Resources.Count = 1) AndAlso (args.Resources(0).Id = EmptyResourceId.Id) Then
                args.Text = "Total Report"
            End If
        End Sub

    End Class
End Namespace

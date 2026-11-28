using System;
using System.Collections.Generic;

public static class DateTimeExtensions {
    public static DateTime TrimMinutes(this DateTime Date) {
        return new DateTime(
            Date.Year,
            Date.Month,
            Date.Day,
            Date.Hour,
            0,
            0,
            0,
            Date.Kind
        );
    }

    public static DateTime SetHours(this DateTime Date, int Hours, int Minutes) {
        return new DateTime(
            Date.Year,
            Date.Month,
            Date.Day,
            Hours,
            Minutes,
            0,
            0,
            Date.Kind
        );
    }
}

namespace DevExtreme.NETCore.Demos.Models.SampleData {
    public partial class SampleData {
        public static DateTime Get30DaysInFutureDate() {
            return DateTime.UtcNow.TrimMinutes().AddDays(30);
        }

        public static IEnumerable<AppointmentWithResources> GetAppointmentsDuringTheMonth() {
            DateTime Now = DateTime.UtcNow.TrimMinutes();
            DateTime StartOfTheWeek = Now.AddDays(- (int)Now.DayOfWeek);
            DateTime CurrentDate = Get30DaysInFutureDate();
            DateTime CurrentStartOfTheWeek = CurrentDate.AddDays(- (int)CurrentDate.DayOfWeek);

            return new[] {
                new AppointmentWithResources {
                    Text = "Website Re-Design Plan",
                    AssigneeId = new int[] { 4 },
                    StartDate = StartOfTheWeek.AddDays(1).SetHours(16, 30).ToString("o"),
                    EndDate = StartOfTheWeek.AddDays(1).SetHours(18, 30).ToString("o"),
                },
                new AppointmentWithResources {
                    Text = "Book Flights to San Fran for Sales Trip",
                    AssigneeId = new int[] { 2 },
                    StartDate = StartOfTheWeek.AddDays(2).SetHours(19, 0).ToString("o"),
                    EndDate = StartOfTheWeek.AddDays(2).SetHours(20, 0).ToString("o"),
                    AllDay = true,
                },
                new AppointmentWithResources {
                    Text = "Install New Router in Dev Room",
                    AssigneeId = new int[] { 1 },
                    StartDate = StartOfTheWeek.AddDays(2).SetHours(21, 30).ToString("o"),
                    EndDate = StartOfTheWeek.AddDays(2).SetHours(22, 30).ToString("o"),
                },
                new AppointmentWithResources {
                    Text = "Approve Personal Computer Upgrade Plan",
                    AssigneeId = new int[] { 3 },
                    StartDate = StartOfTheWeek.AddDays(3).SetHours(17, 0).ToString("o"),
                    EndDate = StartOfTheWeek.AddDays(3).SetHours(18, 0).ToString("o"),
                },
                new AppointmentWithResources {
                    Text = "Final Budget Review",
                    AssigneeId = new int[] { 1 },
                    StartDate = StartOfTheWeek.AddDays(3).SetHours(19, 0).ToString("o"),
                    EndDate = StartOfTheWeek.AddDays(3).SetHours(20, 35).ToString("o"),
                },
                new AppointmentWithResources {
                    Text = "New Brochures",
                    AssigneeId = new int[] { 4 },
                    StartDate = StartOfTheWeek.AddDays(3).SetHours(21, 30).ToString("o"),
                    EndDate = StartOfTheWeek.AddDays(3).SetHours(22, 45).ToString("o"),
                },
                new AppointmentWithResources {
                    Text = "Install New Database",
                    AssigneeId = new int[] { 2 },
                    StartDate = StartOfTheWeek.AddDays(4).SetHours(16, 45).ToString("o"),
                    EndDate = StartOfTheWeek.AddDays(4).SetHours(18, 15).ToString("o"),
                },
                new AppointmentWithResources {
                    Text = "Approve New Online Marketing Strategy",
                    AssigneeId = new int[] { 4 },
                    StartDate = CurrentStartOfTheWeek.AddDays(1).SetHours(19, 0).ToString("o"),
                    EndDate = CurrentStartOfTheWeek.AddDays(1).SetHours(21, 0).ToString("o"),
                },
                new AppointmentWithResources {
                    Text = "Upgrade Personal Computers",
                    AssigneeId = new int[] { 2 },
                    StartDate = CurrentStartOfTheWeek.AddDays(1).SetHours(22, 15).ToString("o"),
                    EndDate = CurrentStartOfTheWeek.AddDays(1).SetHours(23, 30).ToString("o"),
                },
                new AppointmentWithResources {
                    Text = "Customer Workshop",
                    AssigneeId = new int[] { 3 },
                    StartDate = StartOfTheWeek.AddDays(5).SetHours(18, 0).ToString("o"),
                    EndDate = StartOfTheWeek.AddDays(5).SetHours(19, 0).ToString("o"),
                    RecurrenceRule = "FREQ=WEEKLY;INTERVAL=1",
                },
                new AppointmentWithResources {
                    Text = "Prepare 2021 Marketing Plan",
                    AssigneeId = new int[] { 1 },
                    StartDate = CurrentStartOfTheWeek.AddDays(2).SetHours(18, 0).ToString("o"),
                    EndDate = CurrentStartOfTheWeek.AddDays(2).SetHours(20, 30).ToString("o"),
                },
                new AppointmentWithResources {
                    Text = "Brochure Design Review",
                    AssigneeId = new int[] { 4 },
                    StartDate = StartOfTheWeek.AddDays(5).SetHours(21, 0).ToString("o"),
                    EndDate = StartOfTheWeek.AddDays(5).SetHours(22, 30).ToString("o"),
                },
                new AppointmentWithResources {
                    Text = "Create Icons for Website",
                    AssigneeId = new int[] { 3 },
                    StartDate = CurrentStartOfTheWeek.AddDays(5).SetHours(17, 0).ToString("o"),
                    EndDate = CurrentStartOfTheWeek.AddDays(5).SetHours(18, 30).ToString("o"),
                },
                new AppointmentWithResources {
                    Text = "Upgrade Server Hardware",
                    AssigneeId = new int[] { 4 },
                    StartDate = CurrentStartOfTheWeek.AddDays(2).SetHours(16, 0).ToString("o"),
                    EndDate = CurrentStartOfTheWeek.AddDays(2).SetHours(17, 30).ToString("o"),
                },
                new AppointmentWithResources {
                    Text = "Submit New Website Design",
                    AssigneeId = new int[] { 1 },
                    StartDate = CurrentStartOfTheWeek.AddDays(5).SetHours(23, 30).ToString("o"),
                    EndDate = CurrentStartOfTheWeek.AddDays(6).SetHours(1, 0).ToString("o"),
                },
                new AppointmentWithResources {
                    Text = "Launch New Website",
                    AssigneeId = new int[] { 2 },
                    StartDate = CurrentStartOfTheWeek.AddDays(4).SetHours(19, 0).ToString("o"),
                    EndDate = CurrentStartOfTheWeek.AddDays(4).SetHours(21, 0).ToString("o"),
                },
           };
        }
    }
}

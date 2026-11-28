using System;
using System.Collections.Generic;
using System.Linq;

using DevExtreme.NETCore.Demos.Models.SampleData;

namespace DevExtreme.NETCore.Demos.Models.Scheduler.ResolveTimeConflicts {
    public class ResolveTimeConflictsData {
        public static readonly IEnumerable<AssigneeResource> AssigneeResources = new[] {
            new AssigneeResource {
                Id = 1,
                Text = "Samantha Bright",
                Color = "#A7E3A5"
            },
            new AssigneeResource {
                Id = 2,
                Text = "John Heart",
                Color = "#CFE4FA"
            },
            new AssigneeResource {
                Id = 3,
                Text = "Todd Hoffman",
                Color = "#F9E2AE"
            },
            new AssigneeResource {
                Id = 4,
                Text = "Sandra Johnson",
                Color = "#F1BBBC"
            }
        };

        public static readonly IEnumerable<AppointmentWithResources> Appointments = new[] {
            new AppointmentWithResources {
                AppointmentId = 1,
                Text = "Website Re-Design Plan",
                AssigneeId = new int[] { 2 },
                StartDate = "2026-02-09T09:30:00.000",
                EndDate = "2026-02-09T11:30:00.000"
            },
            new AppointmentWithResources {
                AppointmentId = 2,
                Text = "Install New Router in Dev Room",
                AssigneeId = new int[] { 3 },
                StartDate = "2026-02-09T14:30:00.000",
                EndDate = "2026-02-09T15:30:00.000"
            },
            new AppointmentWithResources {
                AppointmentId = 3,
                Text = "Approve Personal Computer Upgrade Plan",
                AssigneeId = new int[] { 1 },
                StartDate = "2026-02-10T10:00:00.000",
                EndDate = "2026-02-10T11:00:00.000"
            },
            new AppointmentWithResources {
                AppointmentId = 4,
                Text = "Final Budget Review",
                AssigneeId = new int[] { 1 },
                StartDate = "2026-02-10T12:00:00.000",
                EndDate = "2026-02-10T13:35:00.000"
            },
            new AppointmentWithResources {
                AppointmentId = 5,
                Text = "Install New Database",
                AssigneeId = new int[] { 4 },
                StartDate = "2026-02-11T09:45:00.000",
                EndDate = "2026-02-11T11:15:00.000"
            },
            new AppointmentWithResources {
                AppointmentId = 6,
                Text = "Approve New Online Marketing Strategy",
                AssigneeId = new int[] { 2 },
                StartDate = "2026-02-11T12:00:00.000",
                EndDate = "2026-02-11T14:00:00.000"
            },
            new AppointmentWithResources {
                AppointmentId = 7,
                Text = "Prepare 2021 Marketing Plan",
                AssigneeId = new int[] { 3 },
                StartDate = "2026-02-12T11:00:00.000",
                EndDate = "2026-02-12T13:30:00.000"
            },
            new AppointmentWithResources {
                AppointmentId = 8,
                Text = "Brochure Design Review",
                AssigneeId = new int[] { 2 },
                StartDate = "2026-02-12T14:00:00.000",
                EndDate = "2026-02-12T15:30:00.000"
            },
            new AppointmentWithResources {
                AppointmentId = 9,
                Text = "Create Icons for Website",
                AssigneeId = new int[] { 1 },
                StartDate = "2026-02-13T10:00:00.000",
                EndDate = "2026-02-13T11:30:00.000"
            },
            new AppointmentWithResources {
                AppointmentId = 10,
                Text = "Launch New Website",
                AssigneeId = new int[] { 4 },
                StartDate = "2026-02-13T12:20:00.000",
                EndDate = "2026-02-13T14:00:00.000"
            },
            new AppointmentWithResources {
                AppointmentId = 11,
                Text = "Upgrade Server Hardware",
                AssigneeId = new int[] { 2 },
                StartDate = "2026-02-13T14:30:00.000",
                EndDate = "2026-02-13T16:00:00.000"
            }
        };
    }
}

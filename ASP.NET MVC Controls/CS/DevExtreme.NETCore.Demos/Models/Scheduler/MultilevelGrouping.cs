using System.Collections.Generic;

namespace DevExtreme.NETCore.Demos.Models.Scheduler.MultilevelGrouping {
    public class MultilevelGroupingAssignee {
        public object Id { get; set; }
        public string Text { get; set; }
        public object ParentId { get; set; }
        public string ShortText { get; set; }
        public string Color { get; set; }
    }

    public class MultilevelGroupingAppointment {
        public string Text { get; set; }
        public int[] AssigneeId { get; set; }
        public string StartDate { get; set; }
        public string EndDate { get; set; }
    }

    public class MultilevelGroupingData {
        public static readonly IEnumerable<MultilevelGroupingAssignee> Assignees = new[] {
            new MultilevelGroupingAssignee {
                Id = "room-1", Text = "🏢 Room 1", ShortText = "Room 1", ParentId = null
            },
            new MultilevelGroupingAssignee {
                Id = 1, Text = "Samantha Bright", ParentId = "room-1", Color = "#A7E3A5"
            },
            new MultilevelGroupingAssignee {
                Id = 2, Text = "John Heart", ParentId = "room-1", Color = "#F9E2AE"
            },
            new MultilevelGroupingAssignee {
                Id = "room-2", Text = "🏢 Room 2", ShortText = "Room 2", ParentId = null
            },
            new MultilevelGroupingAssignee {
                Id = 3, Text = "Todd Hoffman", ParentId = "room-2", Color = "#F1BBBC"
            },
            new MultilevelGroupingAssignee {
                Id = 4, Text = "Sandra Johnson", ParentId = "room-2", Color = "#CFE4FA"
            }
        };

        public static readonly IEnumerable<MultilevelGroupingAppointment> Appointments = new[] {
            new MultilevelGroupingAppointment {
                Text = "Upgrade Personal Computers",
                AssigneeId = new[] { 1 },
                StartDate = "2026-07-13T09:30:00.000",
                EndDate = "2026-07-13T11:30:00.000"
            },
            new MultilevelGroupingAppointment {
                Text = "Install New Database",
                AssigneeId = new[] { 1 },
                StartDate = "2026-07-13T13:00:00.000",
                EndDate = "2026-07-13T15:30:00.000"
            },
            new MultilevelGroupingAppointment {
                Text = "Install New Router in Dev Room",
                AssigneeId = new[] { 1 },
                StartDate = "2026-07-14T09:00:00.000",
                EndDate = "2026-07-14T12:15:00.000"
            },
            new MultilevelGroupingAppointment {
                Text = "Brochure Design Review",
                AssigneeId = new[] { 1 },
                StartDate = "2026-07-15T11:00:00.000",
                EndDate = "2026-07-15T13:30:00.000"
            },
            new MultilevelGroupingAppointment {
                Text = "Book Flights to San Fran for Sales Trip",
                AssigneeId = new[] { 1 },
                StartDate = "2026-07-16T10:00:00.000",
                EndDate = "2026-07-16T12:00:00.000"
            },
            new MultilevelGroupingAppointment {
                Text = "Upgrade Server Hardware",
                AssigneeId = new[] { 1 },
                StartDate = "2026-07-17T09:00:00.000",
                EndDate = "2026-07-17T15:00:00.000"
            },
            new MultilevelGroupingAppointment {
                Text = "Google AdWords Strategy",
                AssigneeId = new[] { 2 },
                StartDate = "2026-07-13T09:00:00.000",
                EndDate = "2026-07-13T12:00:00.000"
            },
            new MultilevelGroupingAppointment {
                Text = "Rollout of New Website and Marketing Brochures",
                AssigneeId = new[] { 2 },
                StartDate = "2026-07-13T13:00:00.000",
                EndDate = "2026-07-13T15:30:00.000"
            },
            new MultilevelGroupingAppointment {
                Text = "Update NDA Agreement",
                AssigneeId = new[] { 2 },
                StartDate = "2026-07-14T11:00:00.000",
                EndDate = "2026-07-14T14:15:00.000"
            },
            new MultilevelGroupingAppointment {
                Text = "Submit Questions Regarding New NDA",
                AssigneeId = new[] { 2 },
                StartDate = "2026-07-15T10:00:00.000",
                EndDate = "2026-07-15T11:30:00.000"
            },
            new MultilevelGroupingAppointment {
                Text = "Submit Signed NDA",
                AssigneeId = new[] { 2 },
                StartDate = "2026-07-15T13:00:00.000",
                EndDate = "2026-07-15T15:00:00.000"
            },
            new MultilevelGroupingAppointment {
                Text = "Review Training Course for any Omissions",
                AssigneeId = new[] { 2 },
                StartDate = "2026-07-16T11:00:00.000",
                EndDate = "2026-07-16T14:00:00.000"
            },
            new MultilevelGroupingAppointment {
                Text = "Update Employee Files with New NDA",
                AssigneeId = new[] { 2 },
                StartDate = "2026-07-17T09:00:00.000",
                EndDate = "2026-07-17T11:45:00.000"
            },
            new MultilevelGroupingAppointment {
                Text = "Website Re-Design Plan",
                AssigneeId = new[] { 3 },
                StartDate = "2026-07-13T09:30:00.000",
                EndDate = "2026-07-13T11:30:00.000"
            },
            new MultilevelGroupingAppointment {
                Text = "New Brochures",
                AssigneeId = new[] { 3 },
                StartDate = "2026-07-13T13:00:00.000",
                EndDate = "2026-07-13T15:15:00.000"
            },
            new MultilevelGroupingAppointment {
                Text = "Approve Personal Computer Upgrade Plan",
                AssigneeId = new[] { 3 },
                StartDate = "2026-07-14T10:00:00.000",
                EndDate = "2026-07-14T11:00:00.000"
            },
            new MultilevelGroupingAppointment {
                Text = "Final Budget Review",
                AssigneeId = new[] { 3 },
                StartDate = "2026-07-14T12:00:00.000",
                EndDate = "2026-07-14T13:35:00.000"
            },
            new MultilevelGroupingAppointment {
                Text = "Approve New Online Marketing Strategy",
                AssigneeId = new[] { 3 },
                StartDate = "2026-07-15T12:00:00.000",
                EndDate = "2026-07-15T14:00:00.000"
            },
            new MultilevelGroupingAppointment {
                Text = "Prepare 2026 Marketing Plan",
                AssigneeId = new[] { 3 },
                StartDate = "2026-07-16T11:00:00.000",
                EndDate = "2026-07-16T13:30:00.000"
            },
            new MultilevelGroupingAppointment {
                Text = "Create Icons for Website",
                AssigneeId = new[] { 3 },
                StartDate = "2026-07-17T10:00:00.000",
                EndDate = "2026-07-17T11:30:00.000"
            },
            new MultilevelGroupingAppointment {
                Text = "Launch New Website",
                AssigneeId = new[] { 3 },
                StartDate = "2026-07-17T12:20:00.000",
                EndDate = "2026-07-17T14:00:00.000"
            },
            new MultilevelGroupingAppointment {
                Text = "Comment on Revenue Projections",
                AssigneeId = new[] { 4 },
                StartDate = "2026-07-13T10:00:00.000",
                EndDate = "2026-07-13T13:00:00.000"
            },
            new MultilevelGroupingAppointment {
                Text = "Approve Hiring of John Jeffers",
                AssigneeId = new[] { 4 },
                StartDate = "2026-07-14T09:00:00.000",
                EndDate = "2026-07-14T12:00:00.000"
            },
            new MultilevelGroupingAppointment {
                Text = "Non-Compete Agreements",
                AssigneeId = new[] { 4 },
                StartDate = "2026-07-14T13:00:00.000",
                EndDate = "2026-07-14T15:45:00.000"
            },
            new MultilevelGroupingAppointment {
                Text = "Review Revenue Projections",
                AssigneeId = new[] { 4 },
                StartDate = "2026-07-15T11:00:00.000",
                EndDate = "2026-07-15T14:00:00.000"
            },
            new MultilevelGroupingAppointment {
                Text = "Review Changes to Health Insurance Coverage",
                AssigneeId = new[] { 4 },
                StartDate = "2026-07-16T09:00:00.000",
                EndDate = "2026-07-16T13:00:00.000"
            },
            new MultilevelGroupingAppointment {
                Text = "Provide New Health Insurance Docs",
                AssigneeId = new[] { 4 },
                StartDate = "2026-07-17T12:00:00.000",
                EndDate = "2026-07-17T15:00:00.000"
            }
        };
    }
}

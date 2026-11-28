using System;
using System.Collections.Generic;
using DevExtreme.NETCore.Demos.Models.Chat;

namespace DevExtreme.NETCore.Demos.Models.SampleData {
    public partial class SampleData {
        public static readonly PageLevelAIAssistantEmployee PageLevelAIAssistantEmployee = new PageLevelAIAssistantEmployee {
            ID = 1,
            Prefix = "Mr.",
            FirstName = "John",
            LastName = "Heart",
            Position = "CEO",
            State = "California",
            BirthDate = new DateTime(1964, 3, 16),
        };

        public static readonly IEnumerable<PageLevelAIAssistantTask> PageLevelAIAssistantTasks = new[] {
            new PageLevelAIAssistantTask {
                ID = 5,
                Subject = "Choose between PPO and HMO Health Plan",
                StartDate = new DateTime(2026, 2, 15),
                DueDate = new DateTime(2026, 4, 15),
                Status = "In Progress",
                Priority = "Low",
                Completion = 75,
                EmployeeID = 1,
            },
            new PageLevelAIAssistantTask {
                ID = 6,
                Subject = "Google AdWords Strategy",
                StartDate = new DateTime(2026, 2, 16),
                DueDate = new DateTime(2026, 2, 28),
                Status = "Completed",
                Priority = "High",
                Completion = 100,
                EmployeeID = 1,
            },
            new PageLevelAIAssistantTask {
                ID = 7,
                Subject = "New Brochures",
                StartDate = new DateTime(2026, 2, 17),
                DueDate = new DateTime(2026, 2, 24),
                Status = "Completed",
                Priority = "Normal",
                Completion = 100,
                EmployeeID = 1,
            },
            new PageLevelAIAssistantTask {
                ID = 22,
                Subject = "Update NDA Agreement",
                StartDate = new DateTime(2026, 3, 14),
                DueDate = new DateTime(2026, 3, 16),
                Status = "Completed",
                Priority = "High",
                Completion = 100,
                EmployeeID = 1,
            },
            new PageLevelAIAssistantTask {
                ID = 52,
                Subject = "Review Product Recall Report by Engineering Team",
                StartDate = new DateTime(2026, 5, 17),
                DueDate = new DateTime(2026, 5, 20),
                Status = "Completed",
                Priority = "High",
                Completion = 100,
                EmployeeID = 1,
            },
        };
    }
}

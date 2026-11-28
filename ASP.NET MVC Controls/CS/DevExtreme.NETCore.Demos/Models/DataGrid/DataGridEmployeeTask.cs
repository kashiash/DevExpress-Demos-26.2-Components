using System;
using System.Collections.Generic;

namespace DevExtreme.NETCore.Demos.Models.DataGrid {
    public class DataGridEmployeeTask {
        public int Task_ID { get; set; }
        public string Task_Subject { get; set; }
        public DateTime Task_Start_Date { get; set; }
        public DateTime Task_Due_Date { get; set; }
        public string Task_Status { get; set; }
        public int Task_Priority { get; set; }
        public int Task_Completion { get; set; }
        public string Employee_Full_Name { get; set; }
        public string Task_Description { get; set; }
    }

    public enum Priority {
        Low = 1,
        Normal = 2,
        Urgent = 3,
        High = 4,
    };

    public static class DataGridTasksSampleData {
        public static readonly IEnumerable<DataGridEmployeeTask> Tasks = new[]
        {
            new DataGridEmployeeTask
            {
                Task_ID = 1,
                Task_Subject = "Prepare 2023 Financial",
                Task_Start_Date = new DateTime(2023, 1, 15, 0, 0, 0),
                Task_Due_Date = new DateTime(2023, 1, 31, 0, 0, 0),
                Task_Status = "Completed",
                Task_Priority = 4,
                Task_Completion = 100,
                Employee_Full_Name = "Sandra Johnson",
                Task_Description = @"IMPORTANT: The document must be fully formatted in Excel.",
            },
            new DataGridEmployeeTask
            {
                Task_ID = 2,
                Task_Subject = "Prepare 2023 Marketing Plan",
                Task_Start_Date = new DateTime(2023, 1, 1, 0, 0, 0),
                Task_Due_Date = new DateTime(2023, 1, 31, 0, 0, 0),
                Task_Status = "Completed",
                Task_Priority = 4,
                Task_Completion = 100,
                Employee_Full_Name = "Robert Reagan",
                Task_Description = @"We need to double revenues in 2023 and our marketing strategy is going to be key here. R&D is improving existing products and creating new products so we can deliver great AV equipment to our customers.

Robert, please make certain to create a PowerPoint presentation for the members of the executive team.",
            },
            new DataGridEmployeeTask
            {
                Task_ID = 3,
                Task_Subject = "Update Personnel Files",
                Task_Start_Date = new DateTime(2023, 2, 3, 0, 0, 0),
                Task_Due_Date = new DateTime(2023, 2, 28, 0, 0, 0),
                Task_Status = "Completed",
                Task_Priority = 4,
                Task_Completion = 100,
                Employee_Full_Name = "Samantha Bright",
                Task_Description = @"In an audit I conducted of personnel files this, I found documentation to be lacking. Samantha, you need to review my report and get this fixed.

Samantha Bright: John, I've completed this review and sent my report to you.",
            },
            new DataGridEmployeeTask
            {
                Task_ID = 4,
                Task_Subject = "Review Health Insurance Options Under the Affordable Care Act",
                Task_Start_Date = new DateTime(2023, 2, 12, 0, 0, 0),
                Task_Due_Date = new DateTime(2023, 4, 25, 0, 0, 0),
                Task_Status = "In Progress",
                Task_Priority = 4,
                Task_Completion = 50,
                Employee_Full_Name = "Samantha Bright",
                Task_Description = @"The changes in health insurance laws require that we review our existing coverage and update it to meet regulations.  Samantha Bright will be point on this.

Samantha Bright: Update - still working with the insurance company to update our coverages.",
            },
            new DataGridEmployeeTask
            {
                Task_ID = 5,
                Task_Subject = "Choose between PPO and HMO Health Plan",
                Task_Start_Date = new DateTime(2023, 2, 15, 0, 0, 0),
                Task_Due_Date = new DateTime(2023, 4, 15, 0, 0, 0),
                Task_Status = "In Progress",
                Task_Priority = 4,
                Task_Completion = 75,
                Employee_Full_Name = "John Heart",
                Task_Description = @"We need a final decision on whether we are planning on staying with a PPO Health Plan or we plan on switching to an HMO. We cannot proceed with compliance with the Affordable Health Act until we make this decision.

John Heart: Samantha, I'm still reviewing costs. I am not in a position to make a final decision at this point.",
            },
            new DataGridEmployeeTask
            {
                Task_ID = 6,
                Task_Subject = "Google AdWords Strategy",
                Task_Start_Date = new DateTime(2023, 2, 16, 0, 0, 0),
                Task_Due_Date = new DateTime(2023, 2, 28, 0, 0, 0),
                Task_Status = "Completed",
                Task_Priority = 4,
                Task_Completion = 100,
                Employee_Full_Name = "John Heart",
                Task_Description = @"Make final decision on whether we are going to increase our Google AdWord spend based on our 2023 marketing plan.

We must seriously consider a higher spend if we are going to double revenues this year.",
            },
            new DataGridEmployeeTask
            {
                Task_ID = 7,
                Task_Subject = "New Brochures",
                Task_Start_Date = new DateTime(2023, 2, 17, 0, 0, 0),
                Task_Due_Date = new DateTime(2023, 2, 24, 0, 0, 0),
                Task_Status = "Completed",
                Task_Priority = 2,
                Task_Completion = 100,
                Employee_Full_Name = "John Heart",
                Task_Description = @"Review and the new brochure designs and give final approval.

John Heart: I've reviewed them all and forwarded an email with all changes we need to make to the brochures to comply with local regulations.",
            },
            new DataGridEmployeeTask
            {
                Task_ID = 8,
                Task_Subject = "2023 Brochure Designs",
                Task_Start_Date = new DateTime(2023, 2, 19, 0, 0, 0),
                Task_Due_Date = new DateTime(2023, 2, 24, 0, 0, 0),
                Task_Status = "Completed",
                Task_Priority = 3,
                Task_Completion = 100,
                Employee_Full_Name = "Morgan Kennedy",
                Task_Description = @"The changes we need to make to our 2023 brochures have been forwarded via Email please review and send updated versions to Robert Reagan.

Morgan Kennedy: This task has been completed. New designs are published on our server.",
            },
            new DataGridEmployeeTask
            {
                Task_ID = 9,
                Task_Subject = "Brochure Design Review",
                Task_Start_Date = new DateTime(2023, 2, 19, 0, 0, 0),
                Task_Due_Date = new DateTime(2023, 2, 22, 0, 0, 0),
                Task_Status = "Completed",
                Task_Priority = 2,
                Task_Completion = 100,
                Employee_Full_Name = "Violet Bailey",
                Task_Description = @"We have been instructed by management to modify brochure designs for 2023. All specifications and change requests are on the server.

Violet Bailey: What did you want me to do besides create the icons we'll be using in the brochure?

Morgan Kennedy: That's it. Thanks",
            },
            new DataGridEmployeeTask
            {
                Task_ID = 10,
                Task_Subject = "Website Re-Design Plan",
                Task_Start_Date = new DateTime(2023, 2, 19, 0, 0, 0),
                Task_Due_Date = new DateTime(2023, 2, 24, 0, 0, 0),
                Task_Status = "Completed",
                Task_Priority = 4,
                Task_Completion = 100,
                Employee_Full_Name = "Violet Bailey",
                Task_Description = @"The changes in our brochure designs for 2023 require us to update key areas of our website.

Violet Bailey: I've completed the plan and have submitted it to Robert for his approval.",
            },
            new DataGridEmployeeTask
            {
                Task_ID = 11,
                Task_Subject = "Rollout of New Website and Marketing Brochures",
                Task_Start_Date = new DateTime(2023, 2, 20, 0, 0, 0),
                Task_Due_Date = new DateTime(2023, 2, 28, 0, 0, 0),
                Task_Status = "Completed",
                Task_Priority = 4,
                Task_Completion = 100,
                Employee_Full_Name = "Robert Reagan",
                Task_Description = @"The designs for new brochures and website have been approved. Launch date is set for Feb 28.

Robert Reagan: Designers and IT departments have implemented all requirements. The rollout is complete.",
            },
            new DataGridEmployeeTask
            {
                Task_ID = 12,
                Task_Subject = "Update Sales Strategy Documents",
                Task_Start_Date = new DateTime(2023, 2, 20, 0, 0, 0),
                Task_Due_Date = new DateTime(2023, 2, 22, 0, 0, 0),
                Task_Status = "Completed",
                Task_Priority = 2,
                Task_Completion = 100,
                Employee_Full_Name = "Ed Holmes",
                Task_Description = @"Changes in marketing strategy require an update to our direct sales strategy. The report has to be completed by month's end to submission to the CEO.

Ed Holmes: As you will see in my report, I do not recommend any major changes.",
            },
            new DataGridEmployeeTask
            {
                Task_ID = 13,
                Task_Subject = "Create 2022 Sales Report",
                Task_Start_Date = new DateTime(2023, 2, 20, 0, 0, 0),
                Task_Due_Date = new DateTime(2023, 2, 21, 0, 0, 0),
                Task_Status = "Completed",
                Task_Priority = 2,
                Task_Completion = 100,
                Employee_Full_Name = "Jim Packard",
                Task_Description = @"2022 Sales Report has to be completed so we can determine if major changes are required to sales strategy.

Jim Packard: I've forwarded everything I have via Email. If you need anything else, please let em know.",
            },
            new DataGridEmployeeTask
            {
                Task_ID = 14,
                Task_Subject = "Direct vs Online Sales Comparison Report",
                Task_Start_Date = new DateTime(2023, 2, 20, 0, 0, 0),
                Task_Due_Date = new DateTime(2023, 2, 22, 0, 0, 0),
                Task_Status = "Completed",
                Task_Priority = 4,
                Task_Completion = 100,
                Employee_Full_Name = "Hannah Brookly",
                Task_Description = @"To better understand 2023 sales strategy, we need to report 2022 direct vs online sales information to management.

Hannah Brookly: Jim, I created this a long time ago and I've forwarded it to you again. Let me know if it's sufficient.",
            },
            new DataGridEmployeeTask
            {
                Task_ID = 15,
                Task_Subject = "Review 2022 Sales Report and Approve 2023 Plans",
                Task_Start_Date = new DateTime(2023, 2, 23, 0, 0, 0),
                Task_Due_Date = new DateTime(2023, 2, 28, 0, 0, 0),
                Task_Status = "Completed",
                Task_Priority = 2,
                Task_Completion = 100,
                Employee_Full_Name = "Robert Reagan",
                Task_Description = @"2022 Sales Reports along with detailed market comparisons are complete. Management needs to review and provide additional guidance.

Robert Reagan: We are in agreement with the recommendations in the report. You are go to execute plans.",
            },
            new DataGridEmployeeTask
            {
                Task_ID = 16,
                Task_Subject = "Deliver R&D Plans for 2023",
                Task_Start_Date = new DateTime(2023, 3, 1, 0, 0, 0),
                Task_Due_Date = new DateTime(2023, 3, 10, 0, 0, 0),
                Task_Status = "Completed",
                Task_Priority = 4,
                Task_Completion = 100,
                Employee_Full_Name = "Arthur Miller",
                Task_Description = @"Marketing strategy is set. R&D needs to deliver a detailed report on product development plans along with final decisions as to which product lines will be terminated.

Arther Miller: I've submitted your reports. Need final approval.",
            },
            new DataGridEmployeeTask
            {
                Task_ID = 17,
                Task_Subject = "Create 2023 R&D Plans",
                Task_Start_Date = new DateTime(2023, 3, 1, 0, 0, 0),
                Task_Due_Date = new DateTime(2023, 3, 7, 0, 0, 0),
                Task_Status = "Completed",
                Task_Priority = 2,
                Task_Completion = 100,
                Employee_Full_Name = "Bart Arnaz",
                Task_Description = @"Create 2023 R&D Plan Report for CEO and include information on products under consideration and final decisions as to which products will be depracated.

Bart Arnaz: Done. You should review this Arthur as there are issues we need to consider.",
            },
            new DataGridEmployeeTask
            {
                Task_ID = 18,
                Task_Subject = "2023 QA Strategy Report",
                Task_Start_Date = new DateTime(2023, 3, 2, 0, 0, 0),
                Task_Due_Date = new DateTime(2023, 3, 5, 0, 0, 0),
                Task_Status = "Completed",
                Task_Priority = 2,
                Task_Completion = 100,
                Employee_Full_Name = "Leah Simpson",
                Task_Description = @"In final stages of the 2023 R&D Report to Management. Need QA strategy report asap. Remember, 2022 was a difficult year product quality-wise and we must step it up in 2023.

Leah Simpson: Bart, my apologies about 2022. My report includes remedies to issues we encountered.",
            },
            new DataGridEmployeeTask
            {
                Task_ID = 19,
                Task_Subject = "2023 Training Events",
                Task_Start_Date = new DateTime(2023, 3, 2, 0, 0, 0),
                Task_Due_Date = new DateTime(2023, 3, 4, 0, 0, 0),
                Task_Status = "Completed",
                Task_Priority = 4,
                Task_Completion = 100,
                Employee_Full_Name = "Nat Maguiree",
                Task_Description = @"Need to finalize 2023 Training Events. QA is under pressure to step it up in 2023 and without an effective training strategy for the field, QA problems will persist.

Nat Maguiree: Leah, we've forwarded our 2023 training schedule. We'll do our best to minimize issues in 2023.",
            },
            new DataGridEmployeeTask
            {
                Task_ID = 20,
                Task_Subject = "Approve Hiring of John Jeffers",
                Task_Start_Date = new DateTime(2023, 3, 2, 0, 0, 0),
                Task_Due_Date = new DateTime(2023, 3, 12, 0, 0, 0),
                Task_Status = "Completed",
                Task_Priority = 2,
                Task_Completion = 100,
                Employee_Full_Name = "Greta Sims",
                Task_Description = @"Review resume and non-compete with previous employer and give final approval to hire John Jeffers.

Greta Sims: We are unable to hire John. His non-compete is rock solid and he will not be able to perform his role as a product trainer for our company.",
            },
            new DataGridEmployeeTask
            {
                Task_ID = 21,
                Task_Subject = "Non-Compete Agreements",
                Task_Start_Date = new DateTime(2023, 3, 12, 0, 0, 0),
                Task_Due_Date = new DateTime(2023, 3, 14, 0, 0, 0),
                Task_Status = "Completed",
                Task_Priority = 1,
                Task_Completion = 100,
                Employee_Full_Name = "Samantha Bright",
                Task_Description = @"Make final decision on whether our employees should sign non-compete agreements.

Samantha Bright: Greta, we discussed this and we feel it is unnecessary to require non-compete agreements for employees.",
            },
            new DataGridEmployeeTask
            {
                Task_ID = 22,
                Task_Subject = "Update NDA Agreement",
                Task_Start_Date = new DateTime(2023, 3, 14, 0, 0, 0),
                Task_Due_Date = new DateTime(2023, 3, 16, 0, 0, 0),
                Task_Status = "Completed",
                Task_Priority = 4,
                Task_Completion = 100,
                Employee_Full_Name = "John Heart",
                Task_Description = @"Need sign-off on the new NDA agreement. It's important that this is done quickly to prevent any unauthorized leaks.

John Heart: Done. Please have Greta update employee files.",
            },
            new DataGridEmployeeTask
            {
                Task_ID = 23,
                Task_Subject = "Update Employee Files with New NDA",
                Task_Start_Date = new DateTime(2023, 3, 16, 0, 0, 0),
                Task_Due_Date = new DateTime(2023, 3, 26, 0, 0, 0),
                Task_Status = "Need Assistance",
                Task_Priority = 2,
                Task_Completion = 90,
                Employee_Full_Name = "Greta Sims",
                Task_Description = @"Management has approved new NDA. All employees must sign the new NDA and their employee files must be updated.

Greta Sims: Having difficulty with a few employees. Will follow up by Email.",
            },
            new DataGridEmployeeTask
            {
                Task_ID = 24,
                Task_Subject = "Sign Updated NDA",
                Task_Start_Date = new DateTime(2023, 3, 20, 0, 0, 0),
                Task_Due_Date = new DateTime(2023, 3, 25, 0, 0, 0),
                Task_Status = "Completed",
                Task_Priority = 3,
                Task_Completion = 100,
                Employee_Full_Name = "Brett Wade",
                Task_Description = @"You must sign updated NDA. Documents have been emailed to you. Once documents have been signed, please retain one copy for your records and return one to HR for filing.",
            },
            new DataGridEmployeeTask
            {
                Task_ID = 25,
                Task_Subject = "Sign Updated NDA",
                Task_Start_Date = new DateTime(2023, 3, 20, 0, 0, 0),
                Task_Due_Date = new DateTime(2023, 3, 25, 0, 0, 0),
                Task_Status = "Completed",
                Task_Priority = 3,
                Task_Completion = 100,
                Employee_Full_Name = "Sandra Johnson",
                Task_Description = @"You must sign updated NDA. Documents have been emailed to you. Once documents have been signed, please retain one copy for your records and return one to HR for filing.",
            },
            new DataGridEmployeeTask
            {
                Task_ID = 26,
                Task_Subject = "Sign Updated NDA",
                Task_Start_Date = new DateTime(2023, 3, 20, 0, 0, 0),
                Task_Due_Date = new DateTime(2023, 3, 25, 0, 0, 0),
                Task_Status = "Need Assistance",
                Task_Priority = 3,
                Task_Completion = 25,
                Employee_Full_Name = "Ed Holmes",
                Task_Description = @"You must sign updated NDA. Documents have been emailed to you. Once documents have been signed, please retain one copy for your records and return one to HR for filing.

Ed Holmes: As discussed, I don't believe the new NDA is helpful for our sales strategy.",
            },
            new DataGridEmployeeTask
            {
                Task_ID = 27,
                Task_Subject = "Sign Updated NDA",
                Task_Start_Date = new DateTime(2023, 3, 20, 0, 0, 0),
                Task_Due_Date = new DateTime(2023, 3, 25, 0, 0, 0),
                Task_Status = "In Progress",
                Task_Priority = 3,
                Task_Completion = 100,
                Employee_Full_Name = "Barb Banks",
                Task_Description = @"You must sign updated NDA. Documents have been emailed to you. Once documents have been signed, please retain one copy for your records and return one to HR for filing.",
            },
            new DataGridEmployeeTask
            {
                Task_ID = 28,
                Task_Subject = "Submit Questions Regarding New NDA",
                Task_Start_Date = new DateTime(2023, 3, 21, 0, 0, 0),
                Task_Due_Date = new DateTime(2023, 3, 24, 0, 0, 0),
                Task_Status = "Completed",
                Task_Priority = 4,
                Task_Completion = 100,
                Employee_Full_Name = "Kelly Rodriguez",
                Task_Description = @"The new NDA is now required for employment. I need a list of questions or issues so we can submit all paperwork to HR.

Kelly Rodriguez: I don't have any questions. Thank you.",
            },
            new DataGridEmployeeTask
            {
                Task_ID = 29,
                Task_Subject = "Submit Questions Regarding New NDA",
                Task_Start_Date = new DateTime(2023, 3, 21, 0, 0, 0),
                Task_Due_Date = new DateTime(2023, 3, 24, 0, 0, 0),
                Task_Status = "Completed",
                Task_Priority = 4,
                Task_Completion = 100,
                Employee_Full_Name = "James Anderson",
                Task_Description = @"The new NDA is now required for employment. I need a list of questions or issues so we can submit all paperwork to HR.",
            },
            new DataGridEmployeeTask
            {
                Task_ID = 30,
                Task_Subject = "Submit Questions Regarding New NDA",
                Task_Start_Date = new DateTime(2023, 3, 21, 0, 0, 0),
                Task_Due_Date = new DateTime(2023, 3, 24, 0, 0, 0),
                Task_Status = "Need Assistance",
                Task_Priority = 4,
                Task_Completion = 25,
                Employee_Full_Name = "Antony Remmen",
                Task_Description = @"The new NDA is now required for employment. I need a list of questions or issues so we can submit all paperwork to HR.

Anthony Remmen: My attorney suggests that I not sign this.",
            },
            new DataGridEmployeeTask
            {
                Task_ID = 31,
                Task_Subject = "Submit Signed NDA",
                Task_Start_Date = new DateTime(2023, 3, 22, 0, 0, 0),
                Task_Due_Date = new DateTime(2023, 3, 24, 0, 0, 0),
                Task_Status = "Completed",
                Task_Priority = 3,
                Task_Completion = 100,
                Employee_Full_Name = "Victor Norris",
                Task_Description = @"The new NDA must be signed for continued employment at DevAV. Do not ignore this task as you will be terminated if not signed.

The sensitive nature of our job responsibilities demands that we hold ourselves to the highest standards.",
            },
            new DataGridEmployeeTask
            {
                Task_ID = 32,
                Task_Subject = "Submit Signed NDA",
                Task_Start_Date = new DateTime(2023, 3, 22, 0, 0, 0),
                Task_Due_Date = new DateTime(2023, 3, 24, 0, 0, 0),
                Task_Status = "Completed",
                Task_Priority = 3,
                Task_Completion = 100,
                Employee_Full_Name = "Davey Jones",
                Task_Description = @"The new NDA must be signed for continued employment at DevAV. Do not ignore this task as you will be terminated if not signed.

The sensitive nature of our job responsibilities demands that we hold ourselves to the highest standards.",
            },
            new DataGridEmployeeTask
            {
                Task_ID = 33,
                Task_Subject = "Submit Signed NDA",
                Task_Start_Date = new DateTime(2023, 3, 22, 0, 0, 0),
                Task_Due_Date = new DateTime(2023, 3, 24, 0, 0, 0),
                Task_Status = "Completed",
                Task_Priority = 3,
                Task_Completion = 100,
                Employee_Full_Name = "Mary Stern",
                Task_Description = @"The new NDA must be signed for continued employment at DevAV. Do not ignore this task as you will be terminated if not signed.

The sensitive nature of our job responsibilities demands that we hold ourselves to the highest standards.",
            },
            new DataGridEmployeeTask
            {
                Task_ID = 34,
                Task_Subject = "Submit Signed NDA",
                Task_Start_Date = new DateTime(2023, 3, 22, 0, 0, 0),
                Task_Due_Date = new DateTime(2023, 3, 24, 0, 0, 0),
                Task_Status = "Completed",
                Task_Priority = 3,
                Task_Completion = 100,
                Employee_Full_Name = "Robin Cosworth",
                Task_Description = @"The new NDA must be signed for continued employment at DevAV. Do not ignore this task as you will be terminated if not signed.

The sensitive nature of our job responsibilities demands that we hold ourselves to the highest standards.",
            },
            new DataGridEmployeeTask
            {
                Task_ID = 35,
                Task_Subject = "Update Revenue Projections",
                Task_Start_Date = new DateTime(2023, 3, 24, 0, 0, 0),
                Task_Due_Date = new DateTime(2023, 4, 7, 0, 0, 0),
                Task_Status = "Completed",
                Task_Priority = 2,
                Task_Completion = 100,
                Employee_Full_Name = "Sandra Johnson",
                Task_Description = @"Meeting with Board has been scheduled. Need final sales projections for 2023.

Sandra Johnson: Report has been emailed to all stakeholders.",
            },
            new DataGridEmployeeTask
            {
                Task_ID = 36,
                Task_Subject = "Review Revenue Projections",
                Task_Start_Date = new DateTime(2023, 3, 25, 0, 0, 0),
                Task_Due_Date = new DateTime(2023, 4, 6, 0, 0, 0),
                Task_Status = "Completed",
                Task_Priority = 4,
                Task_Completion = 100,
                Employee_Full_Name = "Ed Holmes",
                Task_Description = @"Board requires 2023 Revenue Projection Report. Review sales reports and my projections and give final approval before I proceed.

Ed Holmes: Done. You are 100% on target with the data.",
            },
            new DataGridEmployeeTask
            {
                Task_ID = 37,
                Task_Subject = "Comment on Revenue Projections",
                Task_Start_Date = new DateTime(2023, 3, 25, 0, 0, 0),
                Task_Due_Date = new DateTime(2023, 4, 3, 0, 0, 0),
                Task_Status = "Completed",
                Task_Priority = 3,
                Task_Completion = 100,
                Employee_Full_Name = "Jim Packard",
                Task_Description = @"Board requires 2023 Revenue Projection Report. Comment on sales reports and my projections and provide any additional information that might be relevant to management.",
            },
            new DataGridEmployeeTask
            {
                Task_ID = 38,
                Task_Subject = "Comment on Revenue Projections",
                Task_Start_Date = new DateTime(2023, 3, 25, 0, 0, 0),
                Task_Due_Date = new DateTime(2023, 4, 3, 0, 0, 0),
                Task_Status = "Completed",
                Task_Priority = 3,
                Task_Completion = 100,
                Employee_Full_Name = "Hannah Brookly",
                Task_Description = @"Board requires 2023 Revenue Projection Report. Comment on sales reports and my projections and provide any additional information that might be relevant to management.",
            },
            new DataGridEmployeeTask
            {
                Task_ID = 39,
                Task_Subject = "Comment on Revenue Projections",
                Task_Start_Date = new DateTime(2023, 3, 25, 0, 0, 0),
                Task_Due_Date = new DateTime(2023, 4, 3, 0, 0, 0),
                Task_Status = "Deferred",
                Task_Priority = 3,
                Task_Completion = 25,
                Employee_Full_Name = "Todd Hoffman",
                Task_Description = @"Board requires 2023 Revenue Projection Report. Comment on sales reports and my projections and provide any additional information that might be relevant to management.

Sandra Johnson: Todd, I need this information from you. You are holding up my report. I will have to go without your input if I do not receive it.",
            },
            new DataGridEmployeeTask
            {
                Task_ID = 40,
                Task_Subject = "Provide New Health Insurance Docs",
                Task_Start_Date = new DateTime(2023, 3, 28, 0, 0, 0),
                Task_Due_Date = new DateTime(2023, 4, 7, 0, 0, 0),
                Task_Status = "Completed",
                Task_Priority = 2,
                Task_Completion = 100,
                Employee_Full_Name = "Greta Sims",
                Task_Description = @"Need to get employees to sign new health insurance documents. Need final paperwork from agents.

Greta Sims: Cindy, this information was already sent to you. Do not create unnecessary tasks for me.",
            },
            new DataGridEmployeeTask
            {
                Task_ID = 41,
                Task_Subject = "Review Changes to Health Insurance Coverage",
                Task_Start_Date = new DateTime(2023, 4, 7, 0, 0, 0),
                Task_Due_Date = new DateTime(2023, 4, 30, 0, 0, 0),
                Task_Status = "Completed",
                Task_Priority = 2,
                Task_Completion = 100,
                Employee_Full_Name = "Kevin Carter",
                Task_Description = @"Shipping department must review new health insurance policy and submit paperwork by the end of the month. If not submitted, coverage will terminate.

Kevin Carter: All employees have submitted paperwork.",
            },
            new DataGridEmployeeTask
            {
                Task_ID = 42,
                Task_Subject = "Scan Health Insurance Forms",
                Task_Start_Date = new DateTime(2023, 4, 15, 0, 0, 0),
                Task_Due_Date = new DateTime(2023, 4, 20, 0, 0, 0),
                Task_Status = "Completed",
                Task_Priority = 2,
                Task_Completion = 100,
                Employee_Full_Name = "Victor Norris",
                Task_Description = @"HR needs scanned copies of all signed documents for personnel files. Victor, you have to scan them for me as I'm just too busy.

Victor Norris: Done and forwarded by Email.",
            },
            new DataGridEmployeeTask
            {
                Task_ID = 43,
                Task_Subject = "Sign Health Insurance Forms",
                Task_Start_Date = new DateTime(2023, 4, 16, 0, 0, 0),
                Task_Due_Date = new DateTime(2023, 4, 19, 0, 0, 0),
                Task_Status = "Completed",
                Task_Priority = 4,
                Task_Completion = 100,
                Employee_Full_Name = "Mary Stern",
                Task_Description = @"Kevin asked me to collect all signed health insurance forms for him - he is too busy. Please get this done asap so I can get back to my regular job.

Mary Stern: Done and Email sent.",
            },
            new DataGridEmployeeTask
            {
                Task_ID = 44,
                Task_Subject = "Sign Health Insurance Forms",
                Task_Start_Date = new DateTime(2023, 4, 16, 0, 0, 0),
                Task_Due_Date = new DateTime(2023, 4, 19, 0, 0, 0),
                Task_Status = "Completed",
                Task_Priority = 4,
                Task_Completion = 100,
                Employee_Full_Name = "Davey Jones",
                Task_Description = @"Kevin asked me to collect all signed health insurance forms for him - he is too busy. Please get this done asap so I can get back to my regular job.

Davey Jones: Done and Email sent.",
            },
            new DataGridEmployeeTask
            {
                Task_ID = 45,
                Task_Subject = "Sign Health Insurance Forms",
                Task_Start_Date = new DateTime(2023, 4, 16, 0, 0, 0),
                Task_Due_Date = new DateTime(2023, 4, 19, 0, 0, 0),
                Task_Status = "Deferred",
                Task_Priority = 4,
                Task_Completion = 100,
                Employee_Full_Name = "Robin Cosworth",
                Task_Description = @"Kevin asked me to collect all signed health insurance forms for him - he is too busy. Please get this done asap so I can get back to my regular job.

Robin Cosworth: I'm going with my husband's plan. This new plan is terrible and I don't want it.",
            },
            new DataGridEmployeeTask
            {
                Task_ID = 46,
                Task_Subject = "Follow up with West Coast Stores",
                Task_Start_Date = new DateTime(2023, 4, 18, 0, 0, 0),
                Task_Due_Date = new DateTime(2024, 2, 4, 0, 0, 0),
                Task_Status = "In Progress",
                Task_Priority = 3,
                Task_Completion = 95,
                Employee_Full_Name = "James Anderson",
                Task_Description = @"The problem with the TVs has been confirmed with R&D. We need to immediately follow up with West Coast Retailers and let them know so we do not get any returns.

James Anderson: This is going to take me a long time to finish.",
            },
            new DataGridEmployeeTask
            {
                Task_ID = 47,
                Task_Subject = "Follow up with East Coast Stores",
                Task_Start_Date = new DateTime(2023, 4, 18, 0, 0, 0),
                Task_Due_Date = new DateTime(2024, 1, 4, 0, 0, 0),
                Task_Status = "In Progress",
                Task_Priority = 3,
                Task_Completion = 85,
                Employee_Full_Name = "Kelly Rodriguez",
                Task_Description = @"The problem with the TVs has been confirmed with R&D. We need to immediately follow up with West Coast Retailers and let them know so we do not get any returns.

Kelly Rodriguez: Still working on this. Taking so much time.",
            },
            new DataGridEmployeeTask
            {
                Task_ID = 48,
                Task_Subject = "Send Email to Customers about Recall",
                Task_Start_Date = new DateTime(2023, 4, 18, 0, 0, 0),
                Task_Due_Date = new DateTime(2023, 4, 30, 0, 0, 0),
                Task_Status = "Completed",
                Task_Priority = 4,
                Task_Completion = 100,
                Employee_Full_Name = "Antony Remmen",
                Task_Description = @"The problem with the TVs has been confirmed with R&D. We need to send an email to all customers who purchased the TV in the last 30 days.

Anthony Remmen: Done. Over 100 emails have been sent.",
            },
            new DataGridEmployeeTask
            {
                Task_ID = 49,
                Task_Subject = "Submit Refund Report for 2023 Recall",
                Task_Start_Date = new DateTime(2023, 4, 25, 0, 0, 0),
                Task_Due_Date = new DateTime(2023, 5, 5, 0, 0, 0),
                Task_Status = "Completed",
                Task_Priority = 3,
                Task_Completion = 100,
                Employee_Full_Name = "Barb Banks",
                Task_Description = @"Need a report on all customers who've been promised a refund as a result of the 2023 TV recall.

Barb Banks: Sent by Email. I know, this is going to hurt our bottom-line.",
            },
            new DataGridEmployeeTask
            {
                Task_ID = 50,
                Task_Subject = "Give Final Approval for Refunds",
                Task_Start_Date = new DateTime(2023, 5, 5, 0, 0, 0),
                Task_Due_Date = new DateTime(2023, 5, 15, 0, 0, 0),
                Task_Status = "Completed",
                Task_Priority = 2,
                Task_Completion = 100,
                Employee_Full_Name = "Samantha Bright",
                Task_Description = @"Refunds as a result of our 2023 TV recalls have been submitted. Need final approval to cut checks to customers.

Samantha Bright: You can send the checks out mid-May.",
            },
            new DataGridEmployeeTask
            {
                Task_ID = 51,
                Task_Subject = "Prepare Product Recall Report",
                Task_Start_Date = new DateTime(2023, 5, 10, 0, 0, 0),
                Task_Due_Date = new DateTime(2023, 5, 16, 0, 0, 0),
                Task_Status = "Completed",
                Task_Priority = 2,
                Task_Completion = 100,
                Employee_Full_Name = "Bart Arnaz",
                Task_Description = @"Bart, this recall was an absolute disaster. Your report better be on my desk tomorrow. This is killing our bottom-line.

Bart Arnaz: Yes, it's unacceptable.",
            },
            new DataGridEmployeeTask
            {
                Task_ID = 52,
                Task_Subject = "Review Product Recall Report by Engineering Team",
                Task_Start_Date = new DateTime(2023, 5, 17, 0, 0, 0),
                Task_Due_Date = new DateTime(2023, 5, 20, 0, 0, 0),
                Task_Status = "Completed",
                Task_Priority = 4,
                Task_Completion = 100,
                Employee_Full_Name = "John Heart",
                Task_Description = @"John, everyone in Engineering is working hard to avoid any future recalls. Can you please review this report and send me your thoughts.

John Heart: Very difficult situation. It should never have happened.",
            },
            new DataGridEmployeeTask
            {
                Task_ID = 53,
                Task_Subject = "Create Training Course for New TVs",
                Task_Start_Date = new DateTime(2023, 5, 29, 0, 0, 0),
                Task_Due_Date = new DateTime(2023, 6, 29, 0, 0, 0),
                Task_Status = "Completed",
                Task_Priority = 2,
                Task_Completion = 100,
                Employee_Full_Name = "Nat Maguiree",
                Task_Description = @"After the recall, customers have option to purchase new version of TV. You need to prepare training course for our retail partners so they can better understand the design changes.",
            },
            new DataGridEmployeeTask
            {
                Task_ID = 54,
                Task_Subject = "Review Training Course for any Omissions",
                Task_Start_Date = new DateTime(2023, 6, 1, 0, 0, 0),
                Task_Due_Date = new DateTime(2023, 6, 15, 0, 0, 0),
                Task_Status = "Completed",
                Task_Priority = 3,
                Task_Completion = 100,
                Employee_Full_Name = "Leah Simpson",
                Task_Description = @"Leah, consider this most important item on your agenda. I need this new training material reviewed so it can be submitted to management.

Leah Simpson: I only found a few spelling mistakes.",
            },
            new DataGridEmployeeTask
            {
                Task_ID = 55,
                Task_Subject = "Review Overtime Report",
                Task_Start_Date = new DateTime(2023, 6, 10, 0, 0, 0),
                Task_Due_Date = new DateTime(2023, 6, 14, 0, 0, 0),
                Task_Status = "Completed",
                Task_Priority = 2,
                Task_Completion = 100,
                Employee_Full_Name = "Brett Wade",
                Task_Description = @"Brett, way too much overtime being submitted by the IT department please review numbers and get with management and tell me long term decision on this matter.",
            },
            new DataGridEmployeeTask
            {
                Task_ID = 56,
                Task_Subject = "Submit Overtime Request Forms",
                Task_Start_Date = new DateTime(2023, 6, 11, 0, 0, 0),
                Task_Due_Date = new DateTime(2023, 6, 12, 0, 0, 0),
                Task_Status = "Completed",
                Task_Priority = 2,
                Task_Completion = 100,
                Employee_Full_Name = "Taylor Riley",
                Task_Description = @"Taylor, you are working too many hours and management wants to stop it. You cannot work this much overtime. Send me the report so I can kick it up to HR.

They need you to justify your hours.",
            },
            new DataGridEmployeeTask
            {
                Task_ID = 57,
                Task_Subject = "Submit Overtime Request Forms",
                Task_Start_Date = new DateTime(2023, 6, 11, 0, 0, 0),
                Task_Due_Date = new DateTime(2023, 6, 12, 0, 0, 0),
                Task_Status = "Completed",
                Task_Priority = 2,
                Task_Completion = 100,
                Employee_Full_Name = "Amelia Harper",
                Task_Description = @"Amelia, you are working too many hours and management wants to stop it. You cannot work this much overtime. Send me the report so I can kick it up to HR.

They need you to justify your hours.",
            },
            new DataGridEmployeeTask
            {
                Task_ID = 58,
                Task_Subject = "Submit Overtime Request Forms",
                Task_Start_Date = new DateTime(2023, 6, 11, 0, 0, 0),
                Task_Due_Date = new DateTime(2023, 6, 12, 0, 0, 0),
                Task_Status = "Completed",
                Task_Priority = 2,
                Task_Completion = 100,
                Employee_Full_Name = "Wally Hobbs",
                Task_Description = @"Wally, you are working too many hours and management wants to stop it. You cannot work this much overtime. Send me the report so I can kick it up to HR.

They need you to justify your hours.",
            },
            new DataGridEmployeeTask
            {
                Task_ID = 59,
                Task_Subject = "Overtime Approval Guidelines",
                Task_Start_Date = new DateTime(2023, 6, 15, 0, 0, 0),
                Task_Due_Date = new DateTime(2023, 6, 20, 0, 0, 0),
                Task_Status = "Completed",
                Task_Priority = 2,
                Task_Completion = 100,
                Employee_Full_Name = "Samantha Bright",
                Task_Description = @"Samantha, we cannot keep going like this. Everytime my people send overtime request, we get hassled. Can you please send me the definitive guide as to when people can submit overtime?

Samantha Bright: Done. Check Email.",
            },
            new DataGridEmployeeTask
            {
                Task_ID = 60,
                Task_Subject = "Refund Request Template",
                Task_Start_Date = new DateTime(2023, 6, 17, 0, 0, 0),
                Task_Due_Date = new DateTime(2024, 4, 1, 0, 0, 0),
                Task_Status = "Deferred",
                Task_Priority = 2,
                Task_Completion = 0,
                Employee_Full_Name = "Ed Holmes",
                Task_Description = @"We need to update the refund request template as I keep getting asked questions from confused customers. Is this something we can do this week?

Ed Holmes: I've asked for input from legal. For now it's status quo.",
            },
            new DataGridEmployeeTask
            {
                Task_ID = 61,
                Task_Subject = "Recall Rebate Form",
                Task_Start_Date = new DateTime(2023, 6, 17, 0, 0, 0),
                Task_Due_Date = new DateTime(2024, 4, 1, 0, 0, 0),
                Task_Status = "Deferred",
                Task_Priority = 2,
                Task_Completion = 0,
                Employee_Full_Name = "Ed Holmes",
                Task_Description = @"I don't think we can keep sending our existing rebate forms. Like the refund request forms, customers are confused by all the legal language and they refuse to sign it.

Ed Holmes: We have nothing from legal on this and so we have to keep doing what we've been doing.",
            },
            new DataGridEmployeeTask
            {
                Task_ID = 62,
                Task_Subject = "Create Report on Customer Feedback",
                Task_Start_Date = new DateTime(2023, 6, 20, 0, 0, 0),
                Task_Due_Date = new DateTime(2023, 6, 30, 0, 0, 0),
                Task_Status = "Completed",
                Task_Priority = 4,
                Task_Completion = 100,
                Employee_Full_Name = "Sammy Hill",
                Task_Description = @"Ed asked me to get with you and prepare a full report of all questions being asked by customers about the recall and refund request forms. Legal does not want to take any action until we submit this.

Sammy Hill: This is crazy. I don't understand why legal does not change the language.",
            },
            new DataGridEmployeeTask
            {
                Task_ID = 63,
                Task_Subject = "Review Customer Feedback Report",
                Task_Start_Date = new DateTime(2023, 6, 30, 0, 0, 0),
                Task_Due_Date = new DateTime(2023, 7, 3, 0, 0, 0),
                Task_Status = "Completed",
                Task_Priority = 2,
                Task_Completion = 100,
                Employee_Full_Name = "Ed Holmes",
                Task_Description = @"The problems with our recall and refund request forms are real. Sale staff are overwhelmed and are answering the same questions over and over again. Need a solution from legal.",
            },
            new DataGridEmployeeTask
            {
                Task_ID = 64,
                Task_Subject = "Customer Feedback Report Analysis",
                Task_Start_Date = new DateTime(2023, 7, 5, 0, 0, 0),
                Task_Due_Date = new DateTime(2024, 4, 9, 0, 0, 0),
                Task_Status = "Deferred",
                Task_Priority = 2,
                Task_Completion = 0,
                Employee_Full_Name = "John Heart",
                Task_Description = @"We've analyzed all complaints submitted to sales staff. The problems are real and a solution is needed. Kicking this up to you John as legal simply will not budge.

John Heart: Ed, I'm with legal on this. Tell the sales staff to keep doing what they are doing.",
            },
            new DataGridEmployeeTask
            {
                Task_ID = 65,
                Task_Subject = "Prepare Shipping Cost Analysis Report",
                Task_Start_Date = new DateTime(2023, 7, 10, 0, 0, 0),
                Task_Due_Date = new DateTime(2023, 7, 15, 0, 0, 0),
                Task_Status = "Completed",
                Task_Priority = 2,
                Task_Completion = 100,
                Employee_Full_Name = "Kevin Carter",
                Task_Description = @"Management needs to see which shipping company is giving us the best bang for our buck. Need the report asap as we have to commit to one shipper soon.

Kevin Carter: They are all the same, but the report has been prepared nonetheless.",
            },
            new DataGridEmployeeTask
            {
                Task_ID = 66,
                Task_Subject = "Provide Feedback on Shippers",
                Task_Start_Date = new DateTime(2023, 7, 11, 0, 0, 0),
                Task_Due_Date = new DateTime(2023, 7, 14, 0, 0, 0),
                Task_Status = "Completed",
                Task_Priority = 2,
                Task_Completion = 100,
                Employee_Full_Name = "Davey Jones",
                Task_Description = @"Need to know which shipping companies you prefer to work. Looks like costs are all coming in the same so I think we just need to pick the one that offers the best services.",
            },
            new DataGridEmployeeTask
            {
                Task_ID = 67,
                Task_Subject = "Provide Feedback on Shippers",
                Task_Start_Date = new DateTime(2023, 7, 11, 0, 0, 0),
                Task_Due_Date = new DateTime(2023, 7, 14, 0, 0, 0),
                Task_Status = "Completed",
                Task_Priority = 2,
                Task_Completion = 100,
                Employee_Full_Name = "Mary Stern",
                Task_Description = @"Need to know which shipping companies you prefer to work. Looks like costs are all coming in the same so I think we just need to pick the one that offers the best services.",
            },
            new DataGridEmployeeTask
            {
                Task_ID = 68,
                Task_Subject = "Provide Feedback on Shippers",
                Task_Start_Date = new DateTime(2023, 7, 11, 0, 0, 0),
                Task_Due_Date = new DateTime(2023, 7, 14, 0, 0, 0),
                Task_Status = "Completed",
                Task_Priority = 2,
                Task_Completion = 100,
                Employee_Full_Name = "Robin Cosworth",
                Task_Description = @"Need to know which shipping companies you prefer to work. Looks like costs are all coming in the same so I think we just need to pick the one that offers the best services.

Robin Cosworth: You already know my opinion Kevin. Why keep asking me about this?",
            },
            new DataGridEmployeeTask
            {
                Task_ID = 69,
                Task_Subject = "Select Preferred Shipper",
                Task_Start_Date = new DateTime(2023, 7, 16, 0, 0, 0),
                Task_Due_Date = new DateTime(2023, 7, 20, 0, 0, 0),
                Task_Status = "Completed",
                Task_Priority = 2,
                Task_Completion = 100,
                Employee_Full_Name = "Samantha Bright",
                Task_Description = @"All cost analysis reports have been prepared. I've also submitted personal opinions on all the shippers we've dealt with. We need a final decision so I can negotiate final contract.

Samantha Bright: This is not just up to me. Will take it CEO.",
            },
            new DataGridEmployeeTask
            {
                Task_ID = 70,
                Task_Subject = "Complete Shipper Selection Form",
                Task_Start_Date = new DateTime(2023, 7, 21, 0, 0, 0),
                Task_Due_Date = new DateTime(2024, 4, 11, 0, 0, 0),
                Task_Status = "Deferred",
                Task_Priority = 4,
                Task_Completion = 0,
                Employee_Full_Name = "John Heart",
                Task_Description = @"John, the natives are getting restless. You need to make a final decision on the shipper we are going to go with. I don't know why we can't choose a single shipper?

John Heart: Samantha, we've been through this. We need to work with multiple shippers",
            },
            new DataGridEmployeeTask
            {
                Task_ID = 71,
                Task_Subject = "Upgrade Server Hardware",
                Task_Start_Date = new DateTime(2023, 7, 22, 0, 0, 0),
                Task_Due_Date = new DateTime(2023, 7, 31, 0, 0, 0),
                Task_Status = "Completed",
                Task_Priority = 3,
                Task_Completion = 100,
                Employee_Full_Name = "Brett Wade",
                Task_Description = @"Website traffic has doubled. We must upgrade server hardware or customers will continue to experience difficulties ordering. We need a decision by end of month.

Brett Wade: You request has been approved.",
            },
            new DataGridEmployeeTask
            {
                Task_ID = 72,
                Task_Subject = "Upgrade Personal Computers",
                Task_Start_Date = new DateTime(2023, 7, 24, 0, 0, 0),
                Task_Due_Date = new DateTime(2024, 4, 30, 0, 0, 0),
                Task_Status = "In Progress",
                Task_Priority = 2,
                Task_Completion = 85,
                Employee_Full_Name = "Brett Wade",
                Task_Description = @"It's end-of-life for Windows XP. We either have to upgrade everyone's computers or upgrade the OS on existing customers. We need a final decision from management to proceed.

Brett Wade: We will upgrade computers one at a time through April 2024.",
            },
            new DataGridEmployeeTask
            {
                Task_ID = 73,
                Task_Subject = "Approve Personal Computer Upgrade Plan",
                Task_Start_Date = new DateTime(2023, 7, 24, 0, 0, 0),
                Task_Due_Date = new DateTime(2023, 7, 31, 0, 0, 0),
                Task_Status = "Completed",
                Task_Priority = 2,
                Task_Completion = 100,
                Employee_Full_Name = "Samantha Bright",
                Task_Description = @"Windows XP is finished and we need to know if we are going to upgrade hardware or simply update OS. IT department has a lot of work ahead of it and the sooner we know, the better it will be for everyone.",
            },
            new DataGridEmployeeTask
            {
                Task_ID = 74,
                Task_Subject = "Decide on Mobile Devices to Use in the Field",
                Task_Start_Date = new DateTime(2023, 7, 30, 0, 0, 0),
                Task_Due_Date = new DateTime(2023, 8, 2, 0, 0, 0),
                Task_Status = "Completed",
                Task_Priority = 4,
                Task_Completion = 100,
                Employee_Full_Name = "Arthur Miller",
                Task_Description = @"We need to decide whether we are going to use Surface tablets in the field or go with iPad. I've prepared the pros and cons based on feedback from everyon in the IT dept.

Arthur Miller: Surface",
            },
            new DataGridEmployeeTask
            {
                Task_ID = 75,
                Task_Subject = "Upgrade Apps to Windows RT or stay with WinForms",
                Task_Start_Date = new DateTime(2023, 8, 1, 0, 0, 0),
                Task_Due_Date = new DateTime(2023, 8, 5, 0, 0, 0),
                Task_Status = "Completed",
                Task_Priority = 2,
                Task_Completion = 100,
                Employee_Full_Name = "Brett Wade",
                Task_Description = @"Need to decide if we are going to re-write apps as Metro apps or simply touch-enable our existing apps. Obviously the former is going to take a lot of time.

Brett Wade: Definitely use DevExpress Controls and upgrade to touch-enabled - do not rewrite anything",
            },
            new DataGridEmployeeTask
            {
                Task_ID = 76,
                Task_Subject = "Estimate Time Required to Touch-Enable Apps",
                Task_Start_Date = new DateTime(2023, 8, 5, 0, 0, 0),
                Task_Due_Date = new DateTime(2023, 8, 7, 0, 0, 0),
                Task_Status = "Completed",
                Task_Priority = 2,
                Task_Completion = 100,
                Employee_Full_Name = "Karen Goodson",
                Task_Description = @"Management has decided to stick with existing apps. We simply need to make them touch-enabled for the new Surface Tablets being distributed to the field. Can you get me an estimate?

Karen Goodson: Bard, they are already touch-enabled. We are using DevExpress WinForms Controls",
            },
            new DataGridEmployeeTask
            {
                Task_ID = 77,
                Task_Subject = "Report on Tranistion to Touch-Based Apps",
                Task_Start_Date = new DateTime(2023, 8, 10, 0, 0, 0),
                Task_Due_Date = new DateTime(2023, 8, 11, 0, 0, 0),
                Task_Status = "Completed",
                Task_Priority = 2,
                Task_Completion = 100,
                Employee_Full_Name = "Wally Hobbs",
                Task_Description = @"Wally, I've given the approval to go with touch-based apps on WinForms vs complete re-write. I need your report as to when the apps are going to be ready to deploy to the field.

Wally Hobbs: Brett, the apps are already touch-enabled. We didn't have to do anything.",
            },
            new DataGridEmployeeTask
            {
                Task_ID = 78,
                Task_Subject = "Try New Touch-Enabled WinForms Apps",
                Task_Start_Date = new DateTime(2023, 8, 11, 0, 0, 0),
                Task_Due_Date = new DateTime(2023, 8, 15, 0, 0, 0),
                Task_Status = "Completed",
                Task_Priority = 2,
                Task_Completion = 100,
                Employee_Full_Name = "Arthur Miller",
                Task_Description = @"The field will get this rolled out next week. You should try the apps on the new Surface tablets and give me your thoughts. We did not re-write anything - the app was already touch-enabled because we used DevExpress UI Controls.

Arthur Miller: Works like a charm.",
            },
            new DataGridEmployeeTask
            {
                Task_ID = 79,
                Task_Subject = "Rollout New Touch-Enabled WinForms Apps",
                Task_Start_Date = new DateTime(2023, 8, 17, 0, 0, 0),
                Task_Due_Date = new DateTime(2024, 4, 30, 0, 0, 0),
                Task_Status = "In Progress",
                Task_Priority = 2,
                Task_Completion = 75,
                Employee_Full_Name = "Brad Jameson",
                Task_Description = @"We are go to rollout the new WinForms apps to all Surface tablets used in the field.

Brade Jameson: I'm going to mark this as an on-going task for me to do throughout 2023 and 2024.",
            },
            new DataGridEmployeeTask
            {
                Task_ID = 80,
                Task_Subject = "Site Up-Time Report",
                Task_Start_Date = new DateTime(2023, 8, 20, 0, 0, 0),
                Task_Due_Date = new DateTime(2023, 8, 24, 0, 0, 0),
                Task_Status = "Completed",
                Task_Priority = 4,
                Task_Completion = 100,
                Employee_Full_Name = "Brett Wade",
                Task_Description = @"Need to see site up-time reports. Online sales have taken a big dive and we think it's because the site is not reliable.

Brett Wade: The site has 100% uptime. Don't think this is the problem with sales.",
            },
            new DataGridEmployeeTask
            {
                Task_ID = 81,
                Task_Subject = "Review Site Up-Time Report",
                Task_Start_Date = new DateTime(2023, 8, 24, 0, 0, 0),
                Task_Due_Date = new DateTime(2023, 8, 30, 0, 0, 0),
                Task_Status = "Completed",
                Task_Priority = 3,
                Task_Completion = 100,
                Employee_Full_Name = "Robert Reagan",
                Task_Description = @"Robert, as you'll see by this report, the drop in online sales is not a result of site up-time. You should review this with John and tell me what you want us to do.",
            },
            new DataGridEmployeeTask
            {
                Task_ID = 82,
                Task_Subject = "Review Online Sales Report",
                Task_Start_Date = new DateTime(2023, 8, 30, 0, 0, 0),
                Task_Due_Date = new DateTime(2023, 9, 4, 0, 0, 0),
                Task_Status = "Completed",
                Task_Priority = 4,
                Task_Completion = 100,
                Employee_Full_Name = "John Heart",
                Task_Description = @"The dip in online sales is not a result of website reliability. The issue is a marketing one and we need to discuss how to update our marketing content so we can get sales back on track.

John Heart: You told me it was because of website reliability. This is not good Robert.",
            },
            new DataGridEmployeeTask
            {
                Task_ID = 83,
                Task_Subject = "Determine New Online Marketing Strategy",
                Task_Start_Date = new DateTime(2023, 9, 3, 0, 0, 0),
                Task_Due_Date = new DateTime(2023, 9, 10, 0, 0, 0),
                Task_Status = "Completed",
                Task_Priority = 2,
                Task_Completion = 100,
                Employee_Full_Name = "Ed Holmes",
                Task_Description = @"Online sales are a disaster. We need to rework our entire marketing message and spend a lot of money on ad-words to generate more traffic to our site. We have great products. I don't understand the problem.

Ed Holmes: You know the reason. We had a recall a couple of months back.",
            },
            new DataGridEmployeeTask
            {
                Task_ID = 84,
                Task_Subject = "New Online Marketing Strategy",
                Task_Start_Date = new DateTime(2023, 9, 5, 0, 0, 0),
                Task_Due_Date = new DateTime(2023, 9, 11, 0, 0, 0),
                Task_Status = "Completed",
                Task_Priority = 2,
                Task_Completion = 100,
                Employee_Full_Name = "Hannah Brookly",
                Task_Description = @"We need to do something to stop the fall in online sales right away. Management is putting a lot of pressure on me and I don't know exactly what to do. Send me a report with your opinions.

Hannah Brookly: Report Emailed to you.",
            },
            new DataGridEmployeeTask
            {
                Task_ID = 85,
                Task_Subject = "Approve New Online Marketing Strategy",
                Task_Start_Date = new DateTime(2023, 9, 15, 0, 0, 0),
                Task_Due_Date = new DateTime(2023, 9, 15, 0, 0, 0),
                Task_Status = "Completed",
                Task_Priority = 4,
                Task_Completion = 100,
                Employee_Full_Name = "Robert Reagan",
                Task_Description = @"We have prepared a detailed report of all options to improve online sales. We have 3 major recommendations and I need the ok to pursue this with the IT and design teams.

Robert Reagan: Approved, go ahead and start",
            },
            new DataGridEmployeeTask
            {
                Task_ID = 86,
                Task_Subject = "Submit New Website Design",
                Task_Start_Date = new DateTime(2023, 9, 17, 0, 0, 0),
                Task_Due_Date = new DateTime(2023, 9, 22, 0, 0, 0),
                Task_Status = "Completed",
                Task_Priority = 2,
                Task_Completion = 100,
                Employee_Full_Name = "Morgan Kennedy",
                Task_Description = @"New marketing strategy has been approved by management. I need a new website design.

Morgan Kennedy: We worked 24/7 and prepared this in record time.",
            },
            new DataGridEmployeeTask
            {
                Task_ID = 87,
                Task_Subject = "Create Icons for Website",
                Task_Start_Date = new DateTime(2023, 9, 17, 0, 0, 0),
                Task_Due_Date = new DateTime(2023, 9, 21, 0, 0, 0),
                Task_Status = "Completed",
                Task_Priority = 3,
                Task_Completion = 100,
                Employee_Full_Name = "Violet Bailey",
                Task_Description = @"Im in a tough spot as management wants the new design right away. I need you to take the lead and create all the icons we are going to need for the new site. Send it to me asap.

Violet Bailey: Done, sent by Email.",
            },
            new DataGridEmployeeTask
            {
                Task_ID = 88,
                Task_Subject = "Review PSDs for New Website",
                Task_Start_Date = new DateTime(2023, 9, 23, 0, 0, 0),
                Task_Due_Date = new DateTime(2023, 10, 15, 0, 0, 0),
                Task_Status = "Completed",
                Task_Priority = 4,
                Task_Completion = 100,
                Employee_Full_Name = "Brett Wade",
                Task_Description = @"Brett, we've done all we can in the design department. You have all the PSDs. It's now up to you to create and deploy the new online sales portal. Good luck.

Brett Wade: I'm on it. Thanks for all the hard work.",
            },
            new DataGridEmployeeTask
            {
                Task_ID = 89,
                Task_Subject = "Create New Shopping Cart",
                Task_Start_Date = new DateTime(2023, 9, 24, 0, 0, 0),
                Task_Due_Date = new DateTime(2023, 10, 1, 0, 0, 0),
                Task_Status = "Completed",
                Task_Priority = 2,
                Task_Completion = 100,
                Employee_Full_Name = "Brad Jameson",
                Task_Description = @"You have the PSDs from the design team. I need the cart updated. Management wants this done immediately so we can roll out by October 15.",
            },
            new DataGridEmployeeTask
            {
                Task_ID = 90,
                Task_Subject = "Create New Product Pages",
                Task_Start_Date = new DateTime(2023, 9, 24, 0, 0, 0),
                Task_Due_Date = new DateTime(2023, 10, 4, 0, 0, 0),
                Task_Status = "Completed",
                Task_Priority = 2,
                Task_Completion = 100,
                Employee_Full_Name = "Karen Goodson",
                Task_Description = @"You have the PSDs from the design team. I need the product pages updated. Management wants this done immediately so we can roll out by Octover 15.

Karen Goodson: I'm going to have a lot of overtime this week.",
            },
            new DataGridEmployeeTask
            {
                Task_ID = 91,
                Task_Subject = "Review New Product Pages",
                Task_Start_Date = new DateTime(2023, 10, 4, 0, 0, 0),
                Task_Due_Date = new DateTime(2023, 10, 10, 0, 0, 0),
                Task_Status = "Completed",
                Task_Priority = 2,
                Task_Completion = 100,
                Employee_Full_Name = "Ed Holmes",
                Task_Description = @"Karen published the new product pages on our sandbox server. Can you take a look and give your thoughts. Is it what you wanted? I'm not sure that I like it that much.

Ed Holmes: Yes, I love it.",
            },
            new DataGridEmployeeTask
            {
                Task_ID = 92,
                Task_Subject = "Approve Website Launch",
                Task_Start_Date = new DateTime(2023, 10, 10, 0, 0, 0),
                Task_Due_Date = new DateTime(2023, 10, 15, 0, 0, 0),
                Task_Status = "Completed",
                Task_Priority = 4,
                Task_Completion = 100,
                Employee_Full_Name = "Robert Reagan",
                Task_Description = @"Everything is in place Robert. You are the final approval for us to launch the new website. Please give me the OK so I can get this done.

Robert Reagan: You have the OK to go live.",
            },
            new DataGridEmployeeTask
            {
                Task_ID = 93,
                Task_Subject = "Launch New Website",
                Task_Start_Date = new DateTime(2023, 10, 15, 0, 0, 0),
                Task_Due_Date = new DateTime(2023, 10, 16, 0, 0, 0),
                Task_Status = "Completed",
                Task_Priority = 3,
                Task_Completion = 100,
                Employee_Full_Name = "Brett Wade",
                Task_Description = @"You are good to go Brett. Launch the website and track first day activities. Send me a report once you have everything ready.",
            },
            new DataGridEmployeeTask
            {
                Task_ID = 94,
                Task_Subject = "Update Customer Shipping Profiles",
                Task_Start_Date = new DateTime(2023, 10, 20, 0, 0, 0),
                Task_Due_Date = new DateTime(2023, 10, 22, 0, 0, 0),
                Task_Status = "Completed",
                Task_Priority = 4,
                Task_Completion = 100,
                Employee_Full_Name = "Victor Norris",
                Task_Description = @"Problems with new website. We did not update shipping profiles and customers have no idea how to update personal information. Can you get on this asap?",
            },
            new DataGridEmployeeTask
            {
                Task_ID = 95,
                Task_Subject = "Create New Shipping Return Labels",
                Task_Start_Date = new DateTime(2023, 10, 21, 0, 0, 0),
                Task_Due_Date = new DateTime(2023, 10, 30, 0, 0, 0),
                Task_Status = "Completed",
                Task_Priority = 2,
                Task_Completion = 100,
                Employee_Full_Name = "Brett Wade",
                Task_Description = @"Need a new RMA label for the website. I've requested this a few times but it keeps getting put off. Can we get this completed by the end of the month Brett? It's really important.",
            },
            new DataGridEmployeeTask
            {
                Task_ID = 96,
                Task_Subject = "Get Design for Shipping Return Labels",
                Task_Start_Date = new DateTime(2023, 10, 21, 0, 0, 0),
                Task_Due_Date = new DateTime(2023, 10, 30, 0, 0, 0),
                Task_Status = "Completed",
                Task_Priority = 2,
                Task_Completion = 100,
                Employee_Full_Name = "Wally Hobbs",
                Task_Description = @"Wally, you are point to create the new RMA labels for the website. We are under pressure from the shipping department to get this done by month's end. Get with the design department and deploy it by the end of the month.",
            },
            new DataGridEmployeeTask
            {
                Task_ID = 97,
                Task_Subject = "PSD needed for Shipping Return Labels",
                Task_Start_Date = new DateTime(2023, 10, 22, 0, 0, 0),
                Task_Due_Date = new DateTime(2023, 10, 27, 0, 0, 0),
                Task_Status = "Completed",
                Task_Priority = 2,
                Task_Completion = 100,
                Employee_Full_Name = "Violet Bailey",
                Task_Description = @"Violet, Im behind the 8 ball on this one. I need a new design for our RMA labels. Can you please send me the artwork. I've uploaded the specs to the server.

Violet Bailey: Not a problem Wally",
            },
            new DataGridEmployeeTask
            {
                Task_ID = 98,
                Task_Subject = "Request Bandwidth Increase from ISP",
                Task_Start_Date = new DateTime(2023, 11, 1, 0, 0, 0),
                Task_Due_Date = new DateTime(2023, 11, 5, 0, 0, 0),
                Task_Status = "Completed",
                Task_Priority = 2,
                Task_Completion = 100,
                Employee_Full_Name = "Brett Wade",
                Task_Description = @"Getting a lot of complaints from users about slow connection speeds. I've checked with our ISP and we can upgrade to a faster access plan.",
            },
            new DataGridEmployeeTask
            {
                Task_ID = 99,
                Task_Subject = "Submit D&B Number to ISP for Credit Approval",
                Task_Start_Date = new DateTime(2023, 11, 4, 0, 0, 0),
                Task_Due_Date = new DateTime(2023, 11, 7, 0, 0, 0),
                Task_Status = "Completed",
                Task_Priority = 4,
                Task_Completion = 100,
                Employee_Full_Name = "Sandra Johnson",
                Task_Description = @"Our ISP is not willing to upgrade our access plan because they are concerned about our payment history. Sandra, please get them our D&B # so they can check our credit history.

Sandra Johnson: They are crazy. We pay our bills on time. I'll deal with this.",
            },
            new DataGridEmployeeTask
            {
                Task_ID = 100,
                Task_Subject = "Contact ISP and Discuss Payment Options",
                Task_Start_Date = new DateTime(2023, 11, 5, 0, 0, 0),
                Task_Due_Date = new DateTime(2023, 11, 6, 0, 0, 0),
                Task_Status = "Completed",
                Task_Priority = 3,
                Task_Completion = 100,
                Employee_Full_Name = "Samantha Bright",
                Task_Description = @"ISP is being difficult and refusing to increase our bandwidth because they say our credit is not good. Can you please get in touch with Herb Heart and resolve this. I don't have much more information that I can provide them.

Samantha Brigh: We are good Sandra. They OK'd it.",
            },
            new DataGridEmployeeTask
            {
                Task_ID = 101,
                Task_Subject = "Prepare Year-End Support Summary Report",
                Task_Start_Date = new DateTime(2023, 11, 10, 0, 0, 0),
                Task_Due_Date = new DateTime(2023, 11, 15, 0, 0, 0),
                Task_Status = "Completed",
                Task_Priority = 2,
                Task_Completion = 100,
                Employee_Full_Name = "James Anderson",
                Task_Description = @"Need a summary of all major support issues we encountered this year. This report will be presented to management. You are the point person on this James.

James Anderson: I'm on it Barb.",
            },
            new DataGridEmployeeTask
            {
                Task_ID = 102,
                Task_Subject = "Analyze Support Traffic for 2023",
                Task_Start_Date = new DateTime(2023, 11, 11, 0, 0, 0),
                Task_Due_Date = new DateTime(2023, 11, 14, 0, 0, 0),
                Task_Status = "Completed",
                Task_Priority = 2,
                Task_Completion = 100,
                Employee_Full_Name = "Antony Remmen",
                Task_Description = @"Antony, we are being pushed to get the a support issues report delivered before year end. Can you aggragate all of our data so I can compile it and send it over to Barb?",
            },
            new DataGridEmployeeTask
            {
                Task_ID = 103,
                Task_Subject = "Review New Training Material",
                Task_Start_Date = new DateTime(2023, 11, 14, 0, 0, 0),
                Task_Due_Date = new DateTime(2023, 11, 18, 0, 0, 0),
                Task_Status = "Completed",
                Task_Priority = 2,
                Task_Completion = 100,
                Employee_Full_Name = "Leah Simpson",
                Task_Description = @"Just getting ready to push out some new training material for our customers so they can better understand how our product line fits together.  Can I get a review of the content so I can send it out to the printer?

Leah Simpson: Nat, I've reviewed everything and it looks really nice.",
            },
            new DataGridEmployeeTask
            {
                Task_ID = 104,
                Task_Subject = "Distribute Training Material to Support Staff",
                Task_Start_Date = new DateTime(2023, 11, 18, 0, 0, 0),
                Task_Due_Date = new DateTime(2023, 11, 30, 0, 0, 0),
                Task_Status = "Completed",
                Task_Priority = 2,
                Task_Completion = 100,
                Employee_Full_Name = "Nat Maguiree",
                Task_Description = @"Please distribute new training material to all support staff. The information is very useful and I believe it will help us address issues in a more effective manner.",
            },
            new DataGridEmployeeTask
            {
                Task_ID = 105,
                Task_Subject = "Training Material Distribution Schedule",
                Task_Start_Date = new DateTime(2023, 11, 30, 0, 0, 0),
                Task_Due_Date = new DateTime(2023, 12, 2, 0, 0, 0),
                Task_Status = "Completed",
                Task_Priority = 4,
                Task_Completion = 100,
                Employee_Full_Name = "Barb Banks",
                Task_Description = @"I am in the process of publishing my new training material. It will be posted to the server. Please see that all support engineers have access to them.

Barb Banks: This is great Nat, we've needed this for some time.",
            },
            new DataGridEmployeeTask
            {
                Task_ID = 106,
                Task_Subject = "Provide New Artwork to Support Team",
                Task_Start_Date = new DateTime(2023, 12, 3, 0, 0, 0),
                Task_Due_Date = new DateTime(2023, 12, 4, 0, 0, 0),
                Task_Status = "Completed",
                Task_Priority = 2,
                Task_Completion = 100,
                Employee_Full_Name = "Morgan Kennedy",
                Task_Description = @"We need to get new artwork and PDFs for the support team. We are currently using out-dated materials. Can you please publish them on our server…

Morgan Kennedy: I'll get my assistant to publish it for you.",
            },
            new DataGridEmployeeTask
            {
                Task_ID = 107,
                Task_Subject = "Publish New Art on the Server",
                Task_Start_Date = new DateTime(2023, 12, 3, 0, 0, 0),
                Task_Due_Date = new DateTime(2023, 12, 4, 0, 0, 0),
                Task_Status = "Completed",
                Task_Priority = 4,
                Task_Completion = 100,
                Employee_Full_Name = "Violet Bailey",
                Task_Description = @"Violet, please get all our new art published so that other teams can use them as necessary. I asked you to do this a week ago.

Violet Bailey: I already published it. I guess I put it in the wrong location.",
            },
            new DataGridEmployeeTask
            {
                Task_ID = 108,
                Task_Subject = "Replace Old Artwork with New Artwork",
                Task_Start_Date = new DateTime(2023, 12, 7, 0, 0, 0),
                Task_Due_Date = new DateTime(2023, 12, 15, 0, 0, 0),
                Task_Status = "Completed",
                Task_Priority = 2,
                Task_Completion = 100,
                Employee_Full_Name = "Sammy Hill",
                Task_Description = @"Sammy - please replace all artwork / brochures / media being used for sales presentations with new materials produced by the graphic design team. If you have questions, ask me.

Sammy Hill: Done",
            },
            new DataGridEmployeeTask
            {
                Task_ID = 109,
                Task_Subject = "Replace Old Artwork with New Artwork",
                Task_Start_Date = new DateTime(2023, 12, 7, 0, 0, 0),
                Task_Due_Date = new DateTime(2023, 12, 15, 0, 0, 0),
                Task_Status = "Completed",
                Task_Priority = 2,
                Task_Completion = 100,
                Employee_Full_Name = "Olivia Peyton",
                Task_Description = @"Olivia - please replace all artwork / brochures / media being used for sales presentations with new materials produced by the graphic design team. If you have questions, ask me.

Olivia Peyton: Done",
            },
            new DataGridEmployeeTask
            {
                Task_ID = 110,
                Task_Subject = "Replace Old Artwork with New Artwork",
                Task_Start_Date = new DateTime(2023, 12, 7, 0, 0, 0),
                Task_Due_Date = new DateTime(2023, 12, 15, 0, 0, 0),
                Task_Status = "Completed",
                Task_Priority = 2,
                Task_Completion = 100,
                Employee_Full_Name = "Lucy Ball",
                Task_Description = @"Lucy - please replace all artwork / brochures / media being used for sales presentations with new materials produced by the graphic design team. If you have questions, ask me.

Lucy Ball: Done",
            },
            new DataGridEmployeeTask
            {
                Task_ID = 111,
                Task_Subject = "Ship New Brochures to Field",
                Task_Start_Date = new DateTime(2023, 12, 19, 0, 0, 0),
                Task_Due_Date = new DateTime(2023, 12, 31, 0, 0, 0),
                Task_Status = "Completed",
                Task_Priority = 4,
                Task_Completion = 100,
                Employee_Full_Name = "Ed Holmes",
                Task_Description = @"Need to receive 1000 new brochures so I can begin distributing it out to customer accounts that I manage. I've stopped using old brochures. Please forward new brochures to me asap.

Ed Holmes: I will ask someone from shipping to send them out to you.",
            },
            new DataGridEmployeeTask
            {
                Task_ID = 112,
                Task_Subject = "Ship Brochures to Todd Hoffman",
                Task_Start_Date = new DateTime(2023, 12, 23, 0, 0, 0),
                Task_Due_Date = new DateTime(2023, 12, 31, 0, 0, 0),
                Task_Status = "Completed",
                Task_Priority = 3,
                Task_Completion = 100,
                Employee_Full_Name = "Victor Norris",
                Task_Description = @"Victor - we need new brochures sent out to Todd Hoffman. It's urgent as we are no longer using older brochures and he has sales calls to make.

Victor Norris: Overnighted 1000 brochures to him.",
            },
            new DataGridEmployeeTask
            {
                Task_ID = 113,
                Task_Subject = "Update Server with Service Packs",
                Task_Start_Date = new DateTime(2023, 12, 24, 0, 0, 0),
                Task_Due_Date = new DateTime(2023, 12, 24, 0, 0, 0),
                Task_Status = "Completed",
                Task_Priority = 3,
                Task_Completion = 100,
                Employee_Full_Name = "Amelia Harper",
                Task_Description = @"Going directly to you Amelia as Brett is out of the office. We have to update the server with newest service pack. This is highest priority.

Amelia Harper: Done",
            },
            new DataGridEmployeeTask
            {
                Task_ID = 114,
                Task_Subject = "Install New Database",
                Task_Start_Date = new DateTime(2023, 12, 27, 0, 0, 0),
                Task_Due_Date = new DateTime(2023, 12, 28, 0, 0, 0),
                Task_Status = "Completed",
                Task_Priority = 4,
                Task_Completion = 100,
                Employee_Full_Name = "Amelia Harper",
                Task_Description = @"We are go on the new database. I need you to get it installed so we can begin company wide roll-out.

Amelia Harper: Brett, I will take care of this, but you need to approve overtime.",
            },
            new DataGridEmployeeTask
            {
                Task_ID = 115,
                Task_Subject = "Approve Overtime for HR",
                Task_Start_Date = new DateTime(2023, 12, 29, 0, 0, 0),
                Task_Due_Date = new DateTime(2023, 12, 29, 0, 0, 0),
                Task_Status = "Completed",
                Task_Priority = 2,
                Task_Completion = 100,
                Employee_Full_Name = "Brett Wade",
                Task_Description = @"Submitted my overtime request to you for approval so I can walk it down to HR before the year end paycheck. I had no choice… I had to work overtime to get the database rolled out.

Brett Wade: Approved and Emailed.",
            },
            new DataGridEmployeeTask
            {
                Task_ID = 116,
                Task_Subject = "Review New HDMI Specification",
                Task_Start_Date = new DateTime(2024, 1, 2, 0, 0, 0),
                Task_Due_Date = new DateTime(2024, 1, 31, 0, 0, 0),
                Task_Status = "Deferred",
                Task_Priority = 2,
                Task_Completion = 50,
                Employee_Full_Name = "Bart Arnaz",
                Task_Description = @"Bart, this is already delayed too long. I need your report on the new HDMI specification and how we plan on getting to market.

Bart Arnaz: I understand and I'm working on it. Getting input from Industry types.",
            },
            new DataGridEmployeeTask
            {
                Task_ID = 117,
                Task_Subject = "Approval on Converting to New HDMI Specification",
                Task_Start_Date = new DateTime(2024, 1, 11, 0, 0, 0),
                Task_Due_Date = new DateTime(2024, 1, 31, 0, 0, 0),
                Task_Status = "Deferred",
                Task_Priority = 2,
                Task_Completion = 75,
                Employee_Full_Name = "Arthur Miller",
                Task_Description = @"My report is not complete and in order to complete it, I need approval to invest $250K on new tooling for HDMI 2.

Arthur Miller: We must delay this spend. Too much at this time.",
            },
            new DataGridEmployeeTask
            {
                Task_ID = 118,
                Task_Subject = "Create New Spike for Automation Server",
                Task_Start_Date = new DateTime(2024, 1, 15, 0, 0, 0),
                Task_Due_Date = new DateTime(2024, 1, 27, 0, 0, 0),
                Task_Status = "Completed",
                Task_Priority = 4,
                Task_Completion = 100,
                Employee_Full_Name = "Brad Jameson",
                Task_Description = @"I need to see if this is a market we should enter and unless I get a spike, I wont know what to report to CEO.

Brad Jameson: Ive forwarded information on what you need to execute the app.",
            },
            new DataGridEmployeeTask
            {
                Task_ID = 119,
                Task_Subject = "Report on Retail Sales Strategy for 2024",
                Task_Start_Date = new DateTime(2024, 1, 20, 0, 0, 0),
                Task_Due_Date = new DateTime(2024, 1, 31, 0, 0, 0),
                Task_Status = "Completed",
                Task_Priority = 4,
                Task_Completion = 100,
                Employee_Full_Name = "Jim Packard",
                Task_Description = @"Need a detailed report on retail sales strategy for 2024. Management wants to significantly increase revenues this year and retail is our primary focus.

Jim Packard: You have the report, let me know if you have questions.",
            },
            new DataGridEmployeeTask
            {
                Task_ID = 120,
                Task_Subject = "Code Review - New Automation Server",
                Task_Start_Date = new DateTime(2024, 1, 27, 0, 0, 0),
                Task_Due_Date = new DateTime(2024, 2, 15, 0, 0, 0),
                Task_Status = "In Progress",
                Task_Priority = 2,
                Task_Completion = 75,
                Employee_Full_Name = "Karen Goodson",
                Task_Description = @"Need your eyes on the new Automation Server product. I'm having performance issues and you have to figure out what is causing it.

Karen Goodson: We need time to figure this out.",
            },
            new DataGridEmployeeTask
            {
                Task_ID = 121,
                Task_Subject = "Feedback on New Training Course",
                Task_Start_Date = new DateTime(2024, 1, 28, 0, 0, 0),
                Task_Due_Date = new DateTime(2024, 2, 5, 0, 0, 0),
                Task_Status = "Completed",
                Task_Priority = 2,
                Task_Completion = 100,
                Employee_Full_Name = "Kelly Rodriguez",
                Task_Description = @"Kelly, I have not received your feedback on my new training course. Can you please send me an email asap so I can consider your comments?",
            },
            new DataGridEmployeeTask
            {
                Task_ID = 122,
                Task_Subject = "Send Monthly Invoices from Shippers",
                Task_Start_Date = new DateTime(2024, 2, 1, 0, 0, 0),
                Task_Due_Date = new DateTime(2024, 2, 7, 0, 0, 0),
                Task_Status = "Completed",
                Task_Priority = 2,
                Task_Completion = 100,
                Employee_Full_Name = "Kevin Carter",
                Task_Description = @"Im missing all invoices for this month and I cannot reconcile until I get them. Kevin, please remember to do this on a regular basis.

Kevin Carter: Im sorry. I will take care of it.",
            },
            new DataGridEmployeeTask
            {
                Task_ID = 123,
                Task_Subject = "Schedule Meeting with Sales Team",
                Task_Start_Date = new DateTime(2024, 2, 7, 0, 0, 0),
                Task_Due_Date = new DateTime(2024, 2, 9, 0, 0, 0),
                Task_Status = "Completed",
                Task_Priority = 2,
                Task_Completion = 100,
                Employee_Full_Name = "Lucy Ball",
                Task_Description = @"Need to discuss new retail strategies with sales team. Please coordinate everything and make sure everyone is present.",
            },
            new DataGridEmployeeTask
            {
                Task_ID = 124,
                Task_Subject = "Confirm Availability for Sales Meeting",
                Task_Start_Date = new DateTime(2024, 2, 9, 0, 0, 0),
                Task_Due_Date = new DateTime(2024, 2, 9, 0, 0, 0),
                Task_Status = "Completed",
                Task_Priority = 4,
                Task_Completion = 100,
                Employee_Full_Name = "Hannah Brookly",
                Task_Description = @"I've called you a few times Hannah, but no response. Retail sales meeting is mandatory but I'm told you are going to be out of town. Please advise.

Hannah Brookly: I will not be able to attend Lucy.",
            },
            new DataGridEmployeeTask
            {
                Task_ID = 125,
                Task_Subject = "Reschedule Sales Team Meeting",
                Task_Start_Date = new DateTime(2024, 2, 10, 0, 0, 0),
                Task_Due_Date = new DateTime(2024, 2, 10, 0, 0, 0),
                Task_Status = "Completed",
                Task_Priority = 4,
                Task_Completion = 100,
                Employee_Full_Name = "Gabe Jones",
                Task_Description = @"Hannah is unable to attend the meeting and unless you want to go without her, you will need to reschedule this.

Gabe Jones: Will reschedule.",
            },
            new DataGridEmployeeTask
            {
                Task_ID = 126,
                Task_Subject = "Send 2 Remotes for Giveaways",
                Task_Start_Date = new DateTime(2024, 2, 15, 0, 0, 0),
                Task_Due_Date = new DateTime(2024, 2, 17, 0, 0, 0),
                Task_Status = "Completed",
                Task_Priority = 3,
                Task_Completion = 100,
                Employee_Full_Name = "Lucy Ball",
                Task_Description = @"Running a contest in my region and will be giving away 2 remote controls. Can you send them to me asap.

Lucy Ball: Remotes on their way to you priority.",
            },
            new DataGridEmployeeTask
            {
                Task_ID = 127,
                Task_Subject = "Ship 2 Remotes Priority to Clark Morgan",
                Task_Start_Date = new DateTime(2024, 2, 16, 0, 0, 0),
                Task_Due_Date = new DateTime(2024, 2, 16, 0, 0, 0),
                Task_Status = "Completed",
                Task_Priority = 4,
                Task_Completion = 100,
                Employee_Full_Name = "Mary Stern",
                Task_Description = @"Please refer to my Email. We are doing a giveaway in Clark's region and we need to send 2 remotes.

Mary Stern: I already took care of this and have marked the task as completed.",
            },
            new DataGridEmployeeTask
            {
                Task_ID = 128,
                Task_Subject = "Discuss Product Giveaways with Management",
                Task_Start_Date = new DateTime(2024, 2, 19, 0, 0, 0),
                Task_Due_Date = new DateTime(2024, 2, 28, 0, 0, 0),
                Task_Status = "Deferred",
                Task_Priority = 2,
                Task_Completion = 75,
                Employee_Full_Name = "Olivia Peyton",
                Task_Description = @"Need a final decision if we are going to be doing more product giveaways at tradeshows so I can coordinate with shipping department.

Olivia Peyton: No decision has been made if this will be long-term strategy at tradeshows.",
            },
            new DataGridEmployeeTask
            {
                Task_ID = 129,
                Task_Subject = "Follow Up Email with Recent Online Purchasers",
                Task_Start_Date = new DateTime(2024, 2, 26, 0, 0, 0),
                Task_Due_Date = new DateTime(2024, 3, 15, 0, 0, 0),
                Task_Status = "In Progress",
                Task_Priority = 2,
                Task_Completion = 50,
                Employee_Full_Name = "Sammy Hill",
                Task_Description = @"Need you to send Emails to everyone who purchased a product online in the last week. We want to test whether this yields a sales improvement.

Sammy Hill: Working on it. Lot's of emails to send.",
            },
            new DataGridEmployeeTask
            {
                Task_ID = 130,
                Task_Subject = "Replace Desktops on the 3rd Floor",
                Task_Start_Date = new DateTime(2024, 2, 27, 0, 0, 0),
                Task_Due_Date = new DateTime(2024, 3, 15, 0, 0, 0),
                Task_Status = "Completed",
                Task_Priority = 4,
                Task_Completion = 100,
                Employee_Full_Name = "Taylor Riley",
                Task_Description = @"Been told that all desktops on the third floor have to be replaced. We are being asked to do it because of workload in IT dept.

Taylor Riley: Not a problem, Im taking care of it.",
            },
            new DataGridEmployeeTask
            {
                Task_ID = 131,
                Task_Subject = "Update Database with New Leads",
                Task_Start_Date = new DateTime(2024, 3, 1, 0, 0, 0),
                Task_Due_Date = new DateTime(2024, 3, 10, 0, 0, 0),
                Task_Status = "In Progress",
                Task_Priority = 2,
                Task_Completion = 80,
                Employee_Full_Name = "Todd Hoffman",
                Task_Description = @"Todd, I'm told you have all new leads from the tradeshow. Can you please update the database so I can begin my follow-ups.

Todd Hoffman: I've done the best I can with this, but I just have no time to finish it.",
            },
            new DataGridEmployeeTask
            {
                Task_ID = 132,
                Task_Subject = "Mail New Leads for Follow Up",
                Task_Start_Date = new DateTime(2024, 3, 10, 0, 0, 0),
                Task_Due_Date = new DateTime(2024, 3, 15, 0, 0, 0),
                Task_Status = "Completed",
                Task_Priority = 2,
                Task_Completion = 100,
                Employee_Full_Name = "Todd Hoffman",
                Task_Description = @"Todd, I know you have no time to update the database yourself, but can you please forward the leads to me by mail so I an take care of my follow-ups?",
            },
            new DataGridEmployeeTask
            {
                Task_ID = 133,
                Task_Subject = "Send Territory Sales Breakdown",
                Task_Start_Date = new DateTime(2024, 3, 13, 0, 0, 0),
                Task_Due_Date = new DateTime(2024, 3, 16, 0, 0, 0),
                Task_Status = "In Progress",
                Task_Priority = 4,
                Task_Completion = 50,
                Employee_Full_Name = "Sammy Hill",
                Task_Description = @"Need you to create a spreadsheet with sales by territory and forward it to CEO. He is on vacation and does not have access to VPN.

Sammy Hill: Compiling it",
            },
            new DataGridEmployeeTask
            {
                Task_ID = 134,
                Task_Subject = "Territory Sales Breakdown Report",
                Task_Start_Date = new DateTime(2024, 3, 17, 0, 0, 0),
                Task_Due_Date = new DateTime(2024, 3, 17, 0, 0, 0),
                Task_Status = "In Progress",
                Task_Priority = 3,
                Task_Completion = 50,
                Employee_Full_Name = "Jim Packard",
                Task_Description = @"Per discussion, I need territory sales report by EOD.

Jim Packard: John, 'm waiting for the report from Sammy. I don't know what's taking him so long to finish it… we are at 50%.",
            },
            new DataGridEmployeeTask
            {
                Task_ID = 135,
                Task_Subject = "Return Merchandise Report",
                Task_Start_Date = new DateTime(2024, 3, 17, 0, 0, 0),
                Task_Due_Date = new DateTime(2024, 3, 18, 0, 0, 0),
                Task_Status = "In Progress",
                Task_Priority = 4,
                Task_Completion = 25,
                Employee_Full_Name = "Arthur Miller",
                Task_Description = @"Need to see the number of returns this month as I'm told by accounting that our refunds are through the roof. What is the problem Arthur?

Arthur Miller: John, I know. I'm on it.",
            },
            new DataGridEmployeeTask
            {
                Task_ID = 136,
                Task_Subject = "Report on the State of Engineering Dept",
                Task_Start_Date = new DateTime(2024, 3, 18, 0, 0, 0),
                Task_Due_Date = new DateTime(2024, 3, 19, 0, 0, 0),
                Task_Status = "Not Started",
                Task_Priority = 2,
                Task_Completion = 0,
                Employee_Full_Name = "Bart Arnaz",
                Task_Description = @"Under a lot of pressure from CEO to figure out cause of refunds. Need you to send me a state of engineering dept report so we can get to the bottom of the problems.",
            },
            new DataGridEmployeeTask
            {
                Task_ID = 137,
                Task_Subject = "Staff Productivity Report",
                Task_Start_Date = new DateTime(2024, 3, 20, 0, 0, 0),
                Task_Due_Date = new DateTime(2024, 3, 21, 0, 0, 0),
                Task_Status = "Not Started",
                Task_Priority = 2,
                Task_Completion = 0,
                Employee_Full_Name = "Brett Wade",
                Task_Description = @"We might need to cut back on your budget so can you send me staff productivity report so I can send it over to the CEO

Brett Wade: What report is that? Never heard of it.",
            },
            new DataGridEmployeeTask
            {
                Task_ID = 138,
                Task_Subject = "Review HR Budget Company Wide",
                Task_Start_Date = new DateTime(2024, 3, 20, 0, 0, 0),
                Task_Due_Date = new DateTime(2024, 3, 25, 0, 0, 0),
                Task_Status = "In Progress",
                Task_Priority = 2,
                Task_Completion = 40,
                Employee_Full_Name = "Greta Sims",
                Task_Description = @"Need to do a top to bottom review on our payroll and figure out where we can cut costs.

Greta Sims: I have what I need on my end. Waiting on things from dept heads.",
            },
            new DataGridEmployeeTask
            {
                Task_ID = 139,
                Task_Subject = "Sales Dept Budget Request Report",
                Task_Start_Date = new DateTime(2024, 3, 23, 0, 0, 0),
                Task_Due_Date = new DateTime(2024, 3, 25, 0, 0, 0),
                Task_Status = "In Progress",
                Task_Priority = 4,
                Task_Completion = 75,
                Employee_Full_Name = "Ed Holmes",
                Task_Description = @"Ed, I really need you to send me your budget report because CEO is looking to make changes and I'm stuck without your help.

Ed Holmes: I'm working on this right now.",
            },
            new DataGridEmployeeTask
            {
                Task_ID = 140,
                Task_Subject = "Support Dept Budget Report",
                Task_Start_Date = new DateTime(2024, 3, 23, 0, 0, 0),
                Task_Due_Date = new DateTime(2024, 3, 25, 0, 0, 0),
                Task_Status = "In Progress",
                Task_Priority = 4,
                Task_Completion = 60,
                Employee_Full_Name = "Barb Banks",
                Task_Description = @"Barb, I really need you to send me your budget report because CEO is looking to make changes and I'm stuck without your help.

Barb Banks: Coming soon...",
            },
            new DataGridEmployeeTask
            {
                Task_ID = 141,
                Task_Subject = "IT Dept Budget Request Report",
                Task_Start_Date = new DateTime(2024, 3, 23, 0, 0, 0),
                Task_Due_Date = new DateTime(2024, 3, 25, 0, 0, 0),
                Task_Status = "In Progress",
                Task_Priority = 4,
                Task_Completion = 30,
                Employee_Full_Name = "Brett Wade",
                Task_Description = @"Brett, you are usually really good at getting me this information but you have not done it this year. Being pressured by CEO to deliver final report. Please forward your budget report to me.

Brett Wade: Been busy. Working on it.",
            },
            new DataGridEmployeeTask
            {
                Task_ID = 142,
                Task_Subject = "Engineering Dept Budget Request Report",
                Task_Start_Date = new DateTime(2024, 3, 23, 0, 0, 0),
                Task_Due_Date = new DateTime(2024, 3, 25, 0, 0, 0),
                Task_Status = "Deferred",
                Task_Priority = 4,
                Task_Completion = 0,
                Employee_Full_Name = "Bart Arnaz",
                Task_Description = @"Bart, please see subject. You have to send me your budget report otherwise you may end up with cut-backs.

Bart Arnaz: Cutbacks? We are overwhelmed as it is. I will talk to CEO about this.",
            },
            new DataGridEmployeeTask
            {
                Task_ID = 143,
                Task_Subject = "1Q Travel Spend Report",
                Task_Start_Date = new DateTime(2024, 3, 24, 0, 0, 0),
                Task_Due_Date = new DateTime(2024, 3, 25, 0, 0, 0),
                Task_Status = "In Progress",
                Task_Priority = 2,
                Task_Completion = 30,
                Employee_Full_Name = "Marcus Orbison",
                Task_Description = @"Marcus, have complaints from management that travel costs are just too high. I need you to send me over your detailed report.

Marcus Orbison: It's going to take me a while to compile it.",
            },
            new DataGridEmployeeTask
            {
                Task_ID = 144,
                Task_Subject = "Approve Benefits Upgrade Package",
                Task_Start_Date = new DateTime(2024, 3, 26, 0, 0, 0),
                Task_Due_Date = new DateTime(2024, 3, 27, 0, 0, 0),
                Task_Status = "Deferred",
                Task_Priority = 2,
                Task_Completion = 0,
                Employee_Full_Name = "Sandra Johnson",
                Task_Description = @"Negotiated a great new deal for health insurance. I need to get approval from you.

Sandra Johnson: You know we are under tight budgets. Why would you do this?",
            },
            new DataGridEmployeeTask
            {
                Task_ID = 145,
                Task_Subject = "Final Budget Review",
                Task_Start_Date = new DateTime(2024, 3, 26, 0, 0, 0),
                Task_Due_Date = new DateTime(2024, 3, 27, 0, 0, 0),
                Task_Status = "In Progress",
                Task_Priority = 4,
                Task_Completion = 25,
                Employee_Full_Name = "Greta Sims",
                Task_Description = @"We need to get together and review the budget before kicking it up to John. I need you to take a look at what I sent and give me your thoughts.",
            },
            new DataGridEmployeeTask
            {
                Task_ID = 146,
                Task_Subject = "State of Operations Report",
                Task_Start_Date = new DateTime(2024, 3, 28, 0, 0, 0),
                Task_Due_Date = new DateTime(2024, 3, 31, 0, 0, 0),
                Task_Status = "In Progress",
                Task_Priority = 4,
                Task_Completion = 45,
                Employee_Full_Name = "Samantha Bright",
                Task_Description = @"Samantha, I'm dissapointed you have not sent this report over to me. You know we are trying to manage a crisis and it does not help when you are not proactive.

Samantha Bright: I know John, I'm collecting info from teams.",
            },
            new DataGridEmployeeTask
            {
                Task_ID = 147,
                Task_Subject = "Online Sales Report",
                Task_Start_Date = new DateTime(2024, 3, 29, 0, 0, 0),
                Task_Due_Date = new DateTime(2024, 3, 30, 0, 0, 0),
                Task_Status = "In Progress",
                Task_Priority = 4,
                Task_Completion = 55,
                Employee_Full_Name = "Hannah Brookly",
                Task_Description = @"Hannah, you are the only one who has not sent me the report I requested in our meeting. I need you to send it to me asap.

Hannah Brookly: I was sick yesterday.",
            },
            new DataGridEmployeeTask
            {
                Task_ID = 148,
                Task_Subject = "Reprint All Shipping Labels",
                Task_Start_Date = new DateTime(2024, 4, 1, 0, 0, 0),
                Task_Due_Date = new DateTime(2024, 4, 10, 0, 0, 0),
                Task_Status = "In Progress",
                Task_Priority = 2,
                Task_Completion = 10,
                Employee_Full_Name = "Davey Jones",
                Task_Description = @"Get with graphic design and let's reprint all of our shipping labels. I want to use a new font.

Davey Jones: Im waiting on artwork. Done what I can.",
            },
            new DataGridEmployeeTask
            {
                Task_ID = 149,
                Task_Subject = "Shipping Label Artwork",
                Task_Start_Date = new DateTime(2024, 4, 2, 0, 0, 0),
                Task_Due_Date = new DateTime(2024, 4, 9, 0, 0, 0),
                Task_Status = "In Progress",
                Task_Priority = 2,
                Task_Completion = 40,
                Employee_Full_Name = "Morgan Kennedy",
                Task_Description = @"Kevin wants new shipping labels and I cannot print them without the artwork from your team. Can you please hurry and send it to me.

Morgan Kennedy: Send me the specs and I will work on it when I can.",
            },
            new DataGridEmployeeTask
            {
                Task_ID = 150,
                Task_Subject = "Specs for New Shipping Label",
                Task_Start_Date = new DateTime(2024, 4, 4, 0, 0, 0),
                Task_Due_Date = new DateTime(2024, 4, 5, 0, 0, 0),
                Task_Status = "Completed",
                Task_Priority = 2,
                Task_Completion = 100,
                Employee_Full_Name = "Davey Jones",
                Task_Description = @"We got your specs and we've started the redesign. We are confused by a few things and need you to reply to our Email with detailed information.",
            },
            new DataGridEmployeeTask
            {
                Task_ID = 151,
                Task_Subject = "Move Packaging Materials to New Warehouse",
                Task_Start_Date = new DateTime(2024, 4, 5, 0, 0, 0),
                Task_Due_Date = new DateTime(2024, 4, 15, 0, 0, 0),
                Task_Status = "In Progress",
                Task_Priority = 2,
                Task_Completion = 60,
                Employee_Full_Name = "Mary Stern",
                Task_Description = @"Mary, you are going to have to coordinate the move. All packaging materials are your responsibility. You can hire temp workers if needed.",
            },
            new DataGridEmployeeTask
            {
                Task_ID = 152,
                Task_Subject = "Move Inventory to New Warehouse",
                Task_Start_Date = new DateTime(2024, 4, 5, 0, 0, 0),
                Task_Due_Date = new DateTime(2024, 4, 15, 0, 0, 0),
                Task_Status = "In Progress",
                Task_Priority = 2,
                Task_Completion = 70,
                Employee_Full_Name = "Robin Cosworth",
                Task_Description = @"Robin, you are point person to get all inventory moved to the new warehouse location. You can hire temp workers if needed.",
            },
            new DataGridEmployeeTask
            {
                Task_ID = 153,
                Task_Subject = "Take Forklift to Service Center",
                Task_Start_Date = new DateTime(2024, 4, 7, 0, 0, 0),
                Task_Due_Date = new DateTime(2024, 4, 18, 0, 0, 0),
                Task_Status = "In Progress",
                Task_Priority = 2,
                Task_Completion = 60,
                Employee_Full_Name = "Victor Norris",
                Task_Description = @"We cannot have the forklift continue to breakdown Victor. You know this is your responsibility and I want you to go out and get it fixed.

Victor Norris: So what do we do if we don't  have a forklift… rent?",
            },
            new DataGridEmployeeTask
            {
                Task_ID = 154,
                Task_Subject = "Approve Rental of Forklift",
                Task_Start_Date = new DateTime(2024, 4, 8, 0, 0, 0),
                Task_Due_Date = new DateTime(2024, 4, 9, 0, 0, 0),
                Task_Status = "Need Assistance",
                Task_Priority = 4,
                Task_Completion = 0,
                Employee_Full_Name = "Kevin Carter",
                Task_Description = @"Kevin, do we have the ok to get a forklift rental. I still don't know when our forklift is going to be fixed and I'm worried it might take a long time.

Kevin Carter: I need to get approval from the Controller",
            },
            new DataGridEmployeeTask
            {
                Task_ID = 155,
                Task_Subject = "Give Final Approval to Rent Forklift",
                Task_Start_Date = new DateTime(2024, 4, 8, 0, 0, 0),
                Task_Due_Date = new DateTime(2024, 4, 8, 0, 0, 0),
                Task_Status = "Need Assistance",
                Task_Priority = 2,
                Task_Completion = 0,
                Employee_Full_Name = "Sandra Johnson",
                Task_Description = @"Sandra, I cannot wait on your approval any longer. My staff is lifting boxes and everyone's back is starting to hurt. We need you to ok this.

Sandra Johnson: It's not up to me. I've kicked it up the ladder",
            },
            new DataGridEmployeeTask
            {
                Task_ID = 156,
                Task_Subject = "Approve Overtime Pay",
                Task_Start_Date = new DateTime(2024, 4, 12, 0, 0, 0),
                Task_Due_Date = new DateTime(2024, 4, 13, 0, 0, 0),
                Task_Status = "In Progress",
                Task_Priority = 2,
                Task_Completion = 80,
                Employee_Full_Name = "Brett Wade",
                Task_Description = @"Brett, the overtime I submitted was not paid and I'm being told it was not approved. I thought you approved this. What is the problem?

Brett Wade: I did approve it. It was error in payroll. Trying to figure it out.",
            },
            new DataGridEmployeeTask
            {
                Task_ID = 157,
                Task_Subject = "Approve Vacation Request",
                Task_Start_Date = new DateTime(2024, 4, 15, 0, 0, 0),
                Task_Due_Date = new DateTime(2024, 4, 20, 0, 0, 0),
                Task_Status = "Not Started",
                Task_Priority = 2,
                Task_Completion = 0,
                Employee_Full_Name = "Bart Arnaz",
                Task_Description = @"Planning a trip with the family for 2 weeks. Can you give me the ok so I can submit this to HR?

Bart Arnaz: Will take a look as soon as I can.",
            },
            new DataGridEmployeeTask
            {
                Task_ID = 158,
                Task_Subject = "Approve Salary Increase Request",
                Task_Start_Date = new DateTime(2024, 4, 16, 0, 0, 0),
                Task_Due_Date = new DateTime(2024, 4, 24, 0, 0, 0),
                Task_Status = "Not Started",
                Task_Priority = 2,
                Task_Completion = 0,
                Employee_Full_Name = "Arthur Miller",
                Task_Description = @"I am told by Bart that we have a salary freeze and that my request for an increase in salary is on hold.

Please approve this request. I work very hard and deserve to be paid more.",
            },
            new DataGridEmployeeTask
            {
                Task_ID = 159,
                Task_Subject = "Review Complaint Reports",
                Task_Start_Date = new DateTime(2024, 4, 17, 0, 0, 0),
                Task_Due_Date = new DateTime(2024, 4, 30, 0, 0, 0),
                Task_Status = "In Progress",
                Task_Priority = 4,
                Task_Completion = 40,
                Employee_Full_Name = "Barb Banks",
                Task_Description = @"We are getting a lot of complaints sent to the Consumer Affairs dept. Can you please reivew the report I sent you and send me your thoughts as to how we can deal with all this.

Barb Banks: This is a lot of work. Will do what I can",
            },
            new DataGridEmployeeTask
            {
                Task_ID = 160,
                Task_Subject = "Review Website Complaint Reports",
                Task_Start_Date = new DateTime(2024, 4, 18, 0, 0, 0),
                Task_Due_Date = new DateTime(2024, 4, 24, 0, 0, 0),
                Task_Status = "In Progress",
                Task_Priority = 2,
                Task_Completion = 65,
                Employee_Full_Name = "Brett Wade",
                Task_Description = @"Brett, a lot of the reports about the website are related to uptime. You need to review this document and send and Email to me and Ken so we can deal with the Consumer Affairs Dept.",
            },
            new DataGridEmployeeTask
            {
                Task_ID = 161,
                Task_Subject = "Test New Automation App",
                Task_Start_Date = new DateTime(2024, 4, 20, 0, 0, 0),
                Task_Due_Date = new DateTime(2024, 4, 30, 0, 0, 0),
                Task_Status = "In Progress",
                Task_Priority = 2,
                Task_Completion = 80,
                Employee_Full_Name = "Leah Simpson",
                Task_Description = @"We are in a rush to ship this and you need to put all your energy behind finding bugs. If you do find bugs, use standard reporting mechanisms. We'll fix what we can as soon as we can.",
            },
            new DataGridEmployeeTask
            {
                Task_ID = 162,
                Task_Subject = "Fix Synchronization Issues",
                Task_Start_Date = new DateTime(2024, 4, 21, 0, 0, 0),
                Task_Due_Date = new DateTime(2024, 4, 21, 0, 0, 0),
                Task_Status = "Completed",
                Task_Priority = 4,
                Task_Completion = 100,
                Employee_Full_Name = "Terry Bradley",
                Task_Description = @"Terry, I don't know who else to get help from. The automation app is not synchronizing anything so I'm stuck until I get this fixed. I need to finish my testing. Please look at the log report and send Email with info.

Terry Bradley: I know why this happened. Fix on the way.",
            },
            new DataGridEmployeeTask
            {
                Task_ID = 163,
                Task_Subject = "Free Up Space for New Application Set",
                Task_Start_Date = new DateTime(2024, 4, 19, 0, 0, 0),
                Task_Due_Date = new DateTime(2024, 4, 19, 0, 0, 0),
                Task_Status = "Not Started",
                Task_Priority = 2,
                Task_Completion = 0,
                Employee_Full_Name = "Amelia Harper",
                Task_Description = @"I need you to tell me where I'm going to be able to install our new application set for management's review. As it stands, I'm being blamed for the delay, but it's not my fault.",
            },
            new DataGridEmployeeTask
            {
                Task_ID = 164,
                Task_Subject = "Install New Router in Dev Room",
                Task_Start_Date = new DateTime(2024, 4, 23, 0, 0, 0),
                Task_Due_Date = new DateTime(2024, 4, 30, 0, 0, 0),
                Task_Status = "In Progress",
                Task_Priority = 2,
                Task_Completion = 50,
                Employee_Full_Name = "Amelia Harper",
                Task_Description = @"Ameilia, we keep getting bounced off the network and we cant get our job done. Can you please replace this old router so we can get things done?

Amelia Harper: I've placed the order. Will replace as soon as I get the new router",
            },
            new DataGridEmployeeTask
            {
                Task_ID = 165,
                Task_Subject = "Update Your Profile on Website",
                Task_Start_Date = new DateTime(2024, 4, 28, 0, 0, 0),
                Task_Due_Date = new DateTime(2024, 5, 2, 0, 0, 0),
                Task_Status = "Need Assistance",
                Task_Priority = 2,
                Task_Completion = 0,
                Employee_Full_Name = "Antony Remmen",
                Task_Description = @"Antony, it's your responsibility to maintain personal profile on site. I've asked you repeatedly. Is there a problem or something I can help with?

Antony Remmen: I forgot my password and we don't have recovery page.",
            },
            new DataGridEmployeeTask
            {
                Task_ID = 166,
                Task_Subject = "Schedule Conf Call with SuperMart",
                Task_Start_Date = new DateTime(2024, 4, 29, 0, 0, 0),
                Task_Due_Date = new DateTime(2024, 5, 3, 0, 0, 0),
                Task_Status = "In Progress",
                Task_Priority = 2,
                Task_Completion = 50,
                Employee_Full_Name = "Antony Remmen",
                Task_Description = @"They had some great things to say about your support follow up. Please schedule a conf call with them. I want to see if we can do a case study for our website.

Antony Remmen: Left a message and waiting on a call back.",
            },
            new DataGridEmployeeTask
            {
                Task_ID = 167,
                Task_Subject = "Support Team Evaluation Report",
                Task_Start_Date = new DateTime(2024, 5, 1, 0, 0, 0),
                Task_Due_Date = new DateTime(2024, 5, 7, 0, 0, 0),
                Task_Status = "Deferred",
                Task_Priority = 2,
                Task_Completion = 0,
                Employee_Full_Name = "Barb Banks",
                Task_Description = @"Barb, can we get together and finish our evaluation of the support team.

Barb Banks: Ken, this is a high priority item as we have to keep support satisfaction levels very high. I have to defer this task for the time being however.",
            },
            new DataGridEmployeeTask
            {
                Task_ID = 168,
                Task_Subject = "Create New Installer for Company Wide App Deployment",
                Task_Start_Date = new DateTime(2024, 5, 2, 0, 0, 0),
                Task_Due_Date = new DateTime(2024, 5, 8, 0, 0, 0),
                Task_Status = "In Progress",
                Task_Priority = 2,
                Task_Completion = 70,
                Employee_Full_Name = "Brad Jameson",
                Task_Description = @"I cannot deploy the apps manually. I need you to create an installer so we can get the apps installed on all desktops without manual configuration.

Brad Jameson: Ok, give me a few days.",
            },
            new DataGridEmployeeTask
            {
                Task_ID = 169,
                Task_Subject = "Pickup Packages from the Warehouse",
                Task_Start_Date = new DateTime(2024, 4, 30, 0, 0, 0),
                Task_Due_Date = new DateTime(2024, 5, 1, 0, 0, 0),
                Task_Status = "Not Started",
                Task_Priority = 2,
                Task_Completion = 0,
                Employee_Full_Name = "Brad Jameson",
                Task_Description = @"We have a shipment from one of our PC vendors in the warehouse. Can you please pick these up as we do not have anyone who can deliver them to you.",
            },
            new DataGridEmployeeTask
            {
                Task_ID = 170,
                Task_Subject = "Submit Travel Expenses for Recent Trip",
                Task_Start_Date = new DateTime(2024, 4, 30, 0, 0, 0),
                Task_Due_Date = new DateTime(2024, 5, 5, 0, 0, 0),
                Task_Status = "In Progress",
                Task_Priority = 2,
                Task_Completion = 70,
                Employee_Full_Name = "Gabe Jones",
                Task_Description = @"Gabe, you sent me some receipts by Email but in order for me to get you a payment for expenses, I need your expense report.

Gabe Jones: I'm missing a receipt. As soon as I find it, I will submit",
            },
            new DataGridEmployeeTask
            {
                Task_ID = 171,
                Task_Subject = "Make Travel Arrangements for Sales Trip to San Francisco",
                Task_Start_Date = new DateTime(2024, 4, 29, 0, 0, 0),
                Task_Due_Date = new DateTime(2024, 5, 7, 0, 0, 0),
                Task_Status = "In Progress",
                Task_Priority = 2,
                Task_Completion = 60,
                Employee_Full_Name = "Gabe Jones",
                Task_Description = @"Need you to join me on our upcoming roadtrip to San Francisco. We are going to visit a few stores and help out with product staging.

Gabe: Im waiting on Marcus. He has to book flights.",
            },
            new DataGridEmployeeTask
            {
                Task_ID = 172,
                Task_Subject = "Book Flights to San Fran for Sales Trip",
                Task_Start_Date = new DateTime(2024, 4, 30, 0, 0, 0),
                Task_Due_Date = new DateTime(2024, 5, 5, 0, 0, 0),
                Task_Status = "In Progress",
                Task_Priority = 4,
                Task_Completion = 50,
                Employee_Full_Name = "Marcus Orbison",
                Task_Description = @"We are heading out to San Francisco. Planned schedule has been emailed. Please book us flights asap. Please also use my frequent flier #.

Marcus Orbison: What's your FF#?",
            },
            new DataGridEmployeeTask
            {
                Task_ID = 173,
                Task_Subject = "Collect Customer Reviews for Website",
                Task_Start_Date = new DateTime(2024, 5, 1, 0, 0, 0),
                Task_Due_Date = new DateTime(2024, 5, 31, 0, 0, 0),
                Task_Status = "In Progress",
                Task_Priority = 2,
                Task_Completion = 20,
                Employee_Full_Name = "James Anderson",
                Task_Description = @"We are updating our website again with customer reviews. Need you to contact 10 customers and get feedback and authorization to publish their thoughts on our website.",
            },
            new DataGridEmployeeTask
            {
                Task_ID = 174,
                Task_Subject = "Submit New W4 for Updated Exemptions",
                Task_Start_Date = new DateTime(2024, 5, 2, 0, 0, 0),
                Task_Due_Date = new DateTime(2024, 5, 15, 0, 0, 0),
                Task_Status = "In Progress",
                Task_Priority = 4,
                Task_Completion = 50,
                Employee_Full_Name = "James Anderson",
                Task_Description = @"James, we cannot update your personnel file and we cannot change your exemptions until you sign your W4 form. Can you get that done soon?

James Anderson: I'm consulting an accountant on what to do.",
            },
            new DataGridEmployeeTask
            {
                Task_ID = 175,
                Task_Subject = "Get New Frequent Flier Account",
                Task_Start_Date = new DateTime(2024, 5, 3, 0, 0, 0),
                Task_Due_Date = new DateTime(2024, 5, 18, 0, 0, 0),
                Task_Status = "In Progress",
                Task_Priority = 2,
                Task_Completion = 10,
                Employee_Full_Name = "Jim Packard",
                Task_Description = @"Just called the airline for your Jim and they told me they cancelled your frequent flier account. You need to call them yourself and get a new account. As soon as I get it, I will send it to travel dept.",
            },
            new DataGridEmployeeTask
            {
                Task_ID = 176,
                Task_Subject = "Review New Customer Follow Up Plan",
                Task_Start_Date = new DateTime(2024, 5, 5, 0, 0, 0),
                Task_Due_Date = new DateTime(2024, 5, 11, 0, 0, 0),
                Task_Status = "In Progress",
                Task_Priority = 2,
                Task_Completion = 75,
                Employee_Full_Name = "John Heart",
                Task_Description = @"John, I've created a detailed follow up with all of our customers. This will help us with retention. Please review and give me OK so I can push it out to the field.

John Heart: Im getting feedback from management.",
            },
            new DataGridEmployeeTask
            {
                Task_ID = 177,
                Task_Subject = "Submit Customer Follow Up Plan Feedback",
                Task_Start_Date = new DateTime(2024, 5, 6, 0, 0, 0),
                Task_Due_Date = new DateTime(2024, 5, 10, 0, 0, 0),
                Task_Status = "Deferred",
                Task_Priority = 2,
                Task_Completion = 0,
                Employee_Full_Name = "Samantha Bright",
                Task_Description = @"Forwarded Ken's new follow up plan to you by email. Need your opinions on it asap so we can get things nailed down in the upcoming months.

Samantha Bright: John, I had a family emergency. I need you to ask someone else to help.",
            },
            new DataGridEmployeeTask
            {
                Task_ID = 178,
                Task_Subject = "Review Issue Report and Provide Workarounds",
                Task_Start_Date = new DateTime(2024, 5, 4, 0, 0, 0),
                Task_Due_Date = new DateTime(2024, 6, 1, 0, 0, 0),
                Task_Status = "In Progress",
                Task_Priority = 4,
                Task_Completion = 50,
                Employee_Full_Name = "Karen Goodson",
                Task_Description = @"Karen, we have a stack of issues with the new apps that you need to review and fix asap. I've logged everything in the db. Give me your thoughts.

Karen Goodson: I'm working on these. Will let you know.",
            },
            new DataGridEmployeeTask
            {
                Task_ID = 179,
                Task_Subject = "Contact Customers for Video Interviews",
                Task_Start_Date = new DateTime(2024, 5, 7, 0, 0, 0),
                Task_Due_Date = new DateTime(2024, 5, 31, 0, 0, 0),
                Task_Status = "In Progress",
                Task_Priority = 2,
                Task_Completion = 25,
                Employee_Full_Name = "Kelly Rodriguez",
                Task_Description = @"We are creating a new section on our website for video interviews. Contact a few customers and see if they are willing to record a video review for us.

Kelly Rodriguez: Not much like so far. Still trying.",
            },
            new DataGridEmployeeTask
            {
                Task_ID = 180,
                Task_Subject = "Resubmit Request for Expense Reimbursement",
                Task_Start_Date = new DateTime(2024, 5, 9, 0, 0, 0),
                Task_Due_Date = new DateTime(2024, 5, 15, 0, 0, 0),
                Task_Status = "Not Started",
                Task_Priority = 2,
                Task_Completion = 0,
                Employee_Full_Name = "Kelly Rodriguez",
                Task_Description = @"Kelly, I lost your expense reimbursement documents so I'm going to need you to send them to me by Email so this can get paid in this week's check run.

Kelly Rodriguez: I don't have receipts scanned. Is that ok?",
            },
            new DataGridEmployeeTask
            {
                Task_ID = 181,
                Task_Subject = "Approve Vacation Request Form",
                Task_Start_Date = new DateTime(2024, 5, 10, 0, 0, 0),
                Task_Due_Date = new DateTime(2024, 5, 15, 0, 0, 0),
                Task_Status = "Not Started",
                Task_Priority = 2,
                Task_Completion = 0,
                Employee_Full_Name = "Kevin Carter",
                Task_Description = @"Kevin, I need to take some time off. My back hurts from lifting all these boxes. Can you please approve my vacation.",
            },
            new DataGridEmployeeTask
            {
                Task_ID = 182,
                Task_Subject = "Email Test Report on New Products",
                Task_Start_Date = new DateTime(2024, 5, 12, 0, 0, 0),
                Task_Due_Date = new DateTime(2024, 5, 31, 0, 0, 0),
                Task_Status = "In Progress",
                Task_Priority = 4,
                Task_Completion = 75,
                Employee_Full_Name = "Leah Simpson",
                Task_Description = @"Leah, we cannot fix our products until we get the test report from you. Please send everything you have by email to me so I can distribute it in the engineering dept.

Leah Simpson: Still collecting these",
            },
            new DataGridEmployeeTask
            {
                Task_ID = 183,
                Task_Subject = "Send Receipts for all Flights Last Month",
                Task_Start_Date = new DateTime(2024, 5, 10, 0, 0, 0),
                Task_Due_Date = new DateTime(2024, 5, 15, 0, 0, 0),
                Task_Status = "In Progress",
                Task_Priority = 2,
                Task_Completion = 50,
                Employee_Full_Name = "Marcus Orbison",
                Task_Description = @"Marcus, I've not seen last month's flight expense report. Please forward it to me as I cannot reconcile our accounts without them.",
            },
        };
    }
}

using System;
using System.Collections.Generic;
using System.Web;
using System.Web.SessionState;

namespace DevExpress.Web.Demos.Bootstrap {
    public class Meeting {
        public Meeting() {
        }
        public Meeting(int _id)
            : this(_id, "", null, null) {
        }
        public Meeting(int _id, string _name, Nullable<DateTime> _startTime, Nullable<DateTime> _endTime) {
            ID = _id;
            Name = _name;
            StartTime = _startTime;
            EndTime = _endTime;
        }

        public int ID { get; set; }
        public string Name { get; set; }
        public Nullable<DateTime> PlannedDate {
            get {
                if(StartTime != null)
                    return ((DateTime)StartTime).Date;
                return null;
            }
        }
        public Nullable<DateTime> StartTime { get; set; } 
        public Nullable<DateTime> EndTime { get; set; }

        internal void Assign(Meeting meetingData) {
            Name = meetingData.Name;
            StartTime = meetingData.StartTime;
            EndTime = meetingData.EndTime;
        }
    }

    public class MeetingProvider {
        HttpSessionState Session {
            get { return HttpContext.Current.Session; }
        }

        const string MeetingsSessionName = "DXMeetingProviderData";

        public List<Meeting> GetMeetings() {
            if(Session[MeetingsSessionName] == null)
                Session[MeetingsSessionName] = CreateMeetingsData();
            return (List<Meeting>)Session[MeetingsSessionName];
        }

        List<Meeting> CreateMeetingsData() {
            int meetingDayCount = 5;
            DateTime[] meetingDates = new DateTime[meetingDayCount];
            DateTime meetingDate = DateTime.Now.Date.AddDays(1);
            int index = 0;
            while(index < meetingDayCount) {
                if(meetingDate.DayOfWeek != DayOfWeek.Saturday && meetingDate.DayOfWeek != DayOfWeek.Sunday) {
                    meetingDates[index] = meetingDate;
                    index++;
                }
                meetingDate = meetingDate.AddDays(1);
            }

            List<Meeting> meetings = new List<Meeting>();
            meetings.Add(new Meeting(meetings.Count + 1, "Sprint Planning", meetingDates[0].AddHours(14), meetingDates[0].AddHours(16)));
            meetings.Add(new Meeting(meetings.Count + 1, "Daily Standup", meetingDates[1].AddHours(9).AddMinutes(15), meetingDates[1].AddHours(9).AddMinutes(30)));
            meetings.Add(new Meeting(meetings.Count + 1, "Daily Standup", meetingDates[2].AddHours(9).AddMinutes(15), meetingDates[2].AddHours(9).AddMinutes(30)));
            meetings.Add(new Meeting(meetings.Count + 1, "Daily Standup", meetingDates[3].AddHours(9).AddMinutes(15), meetingDates[3].AddHours(9).AddMinutes(30)));
            meetings.Add(new Meeting(meetings.Count + 1, "Sprint Review", meetingDates[4].AddHours(14), meetingDates[4].AddHours(15)));
            meetings.Add(new Meeting(meetings.Count + 1, "Sprint Retrospective", meetingDates[4].AddHours(15), meetingDates[4].AddHours(16)));
            return meetings;
        }
    }
}

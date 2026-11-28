using System;
using System.Collections;
using System.ComponentModel;

namespace DevExpress.Web.Demos.Bootstrap {
    [Serializable]
    public class SchedulerCustomEvent {
        object id;
        DateTime start;
        DateTime end;
        string subject;
        int status;
        string description;
        int label;
        string location;
        bool allday;
        int eventType;
        string recurrenceInfo;
        string reminderInfo;
        object ownerId;
        string contactInfo;

        public SchedulerCustomEvent() {
        }

        public DateTime StartTime { get { return start; } set { start = value; } }
        public DateTime EndTime { get { return end; } set { end = value; } }
        public string Subject { get { return subject; } set { subject = value; } }
        public int Status { get { return status; } set { status = value; } }
        public string Description { get { return description; } set { description = value; } }
        public int Label { get { return label; } set { label = value; } }
        public string Location { get { return location; } set { location = value; } }
        public bool AllDay { get { return allday; } set { allday = value; } }
        public int EventType { get { return eventType; } set { eventType = value; } }
        public string RecurrenceInfo { get { return recurrenceInfo; } set { recurrenceInfo = value; } }
        public string ReminderInfo { get { return reminderInfo; } set { reminderInfo = value; } }
        public object OwnerId { get { return ownerId; } set { ownerId = value; } }
        public object ID { get { return id; } set { id = value; } }
        public string ContactInfo { get { return contactInfo; } set { contactInfo = value; } }
    }
    [Serializable]
    public class SchedulerCustomEventList : BindingList<SchedulerCustomEvent> {
        public void AddRange(SchedulerCustomEventList events) {
            foreach(SchedulerCustomEvent customEvent in events)
                this.Add(customEvent);
        }
        public int GetEventIndex(object eventId) {
            for(int i = 0; i < Count; i++)
                if(this[i].ID == eventId)
                    return i;
            return -1;
        }
    }

    public class SchedulerCustomEventDataSource {
        SchedulerCustomEventList events;
        public SchedulerCustomEventDataSource(SchedulerCustomEventList events) {
            if(events == null)
                DevExpress.XtraScheduler.Native.Exceptions.ThrowArgumentNullException("events");
            this.events = events;
        }
        public SchedulerCustomEventDataSource()
            : this(new SchedulerCustomEventList()) {
        }
        public SchedulerCustomEventList Events { get { return events; } set { events = value; } }

        #region ObjectDataSource methods
        public string InsertMethodHandler(SchedulerCustomEvent customEvent) {
            string lastInsertedId = GenerateId(customEvent);
            customEvent.ID = lastInsertedId;
            Events.Add(customEvent);
            return lastInsertedId;
        }

        string GenerateId(SchedulerCustomEvent customEvent) {
            return "a" + customEvent.GetHashCode();
        }
        public void DeleteMethodHandler(SchedulerCustomEvent customEvent) {
            int eventIndex = Events.GetEventIndex(customEvent.ID);
            if(eventIndex >= 0)
                Events.RemoveAt(eventIndex);
        }
        public void UpdateMethodHandler(SchedulerCustomEvent customEvent) {
            int eventIndex = Events.GetEventIndex(customEvent.ID);
            if(eventIndex >= 0) {
                Events.RemoveAt(eventIndex);
                Events.Insert(eventIndex, customEvent);
            }
        }
        public IEnumerable SelectMethodHandler() {
            SchedulerCustomEventList result = new SchedulerCustomEventList();
            result.AddRange(Events);
            return result;
        }
        #endregion
    }
}

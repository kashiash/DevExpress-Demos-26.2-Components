using System;
using System.Collections;
using System.Collections.Generic;
using System.Web;
using System.Web.SessionState;
using System.Web.UI.WebControls;
using System.Linq;
using DevExpress.Web.Demos;

namespace DevExpress.Web.Demos {
    public static class NewsGroupDataProvider  {
        const string Key = "NewsGroupDataProvider";
        const string MaxIDKey = "NewsGroupDataProvider_MaxID";

    	static HttpSessionState Session { get { return HttpContext.Current.Session; } }
        static List<Threads> Data {
    		get {			
    			if(Session[Key] == null)
    				Restore();
                return (List<Threads>)Session[Key];
    		}
    	}

        public static bool RequireActualizeDates { get; set; }

    	public static IEnumerable Select() {
    		return Data;
    	}

    	public static void Insert(Threads item) {		
    		Data.Add(item);
    		item.ID = GetNextID();
    	}

    	public static void Update(Threads item) {
    		Threads storedItem = FindItem(item.ID);
    		Assign(item, storedItem);
    	}

        private static void Assign(Threads source, Threads target) {
    		target.ParentID = source.ParentID;
    		target.From = source.From;
    		target.Subject = source.Subject;
    		target.Text = source.Text;
    		target.DateCreated = source.DateCreated;
    		target.HasAttachment = source.HasAttachment;
    	}

    	public static void Delete(Threads item) {
    		Threads storedItem = FindItem(item.ID);
    		Data.Remove(storedItem);
    	}

    	public static void Corrupt() {
    		int count = 0;
    		foreach(Threads item in Data) {
    			int mod = count % 5;
    			if(mod == 0)
    				item.Subject = "";
    			if(mod == 2)
    				item.From = "";
    			if(mod == 4)
    				item.DateCreated = DateTime.Now.AddYears(-30 - count);
    			count++;
    		}
    	}

    	public static void Restore() {
            List<Threads> data = CreateData();
            Session[Key] = data;
            Session[MaxIDKey] = data.Select(t => t.ID).Max();
    	}

        static int GetNextID() {
            if(Session[MaxIDKey] == null)
                Restore();
            int result = (int)Session[MaxIDKey] + 1;
            Session[MaxIDKey] = result;
            return result;
        }

        static Threads FindItem(int id) {
            return Data.SingleOrDefault(t => t.ID == id);
    	}

        static List<Threads> CreateData() {
            using(var context = new NewsGroupsContext())
                return GetData(context);
    	}

        public static List<Threads> GetData(NewsGroupsContext context) {
            var threads = context.Threads.ToList();
            if(RequireActualizeDates)
                return ActualizeDates(threads);
            return threads;
        }

        static List<Threads> ActualizeDates(List<Threads> threads) {
            threads = threads.Where(t => t.DateCreated.HasValue).ToList();
            var maxDate = threads.Max(t => t.DateCreated.Value);
            var diff = DateTime.Now - maxDate;
            foreach(var thread in threads) {
                if(thread.DateCreated.HasValue)
                    thread.DateCreated = thread.DateCreated.Value.Add(diff);
            }
            return threads;
        }
    }
}

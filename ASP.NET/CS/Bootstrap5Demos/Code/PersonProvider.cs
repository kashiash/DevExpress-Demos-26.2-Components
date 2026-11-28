using System;
using System.Collections.Generic;
using System.Web;
using System.Web.SessionState;

namespace DevExpress.Web.Demos.Bootstrap {
    public class Person {
        public Person() {
        }
        public Person(int _id) {
            Id = _id;
        }
        public Person(int _id, string _firstName, string _lastName, int _age, string _email, DateTime _arrivalDate, string _photo)
            : this(_id) {
            FirstName = _firstName;
            LastName = _lastName;
            Age = _age;
            Email = _email;
            ArrivalDate = _arrivalDate;
            Photo = _photo;
        }

        public int Id { get; set; }
        public string FirstName { get; set; }
        public string LastName { get; set; }
        public string Email { get; set; }
        public int Age { get; set; }
        public DateTime ArrivalDate { get; set; }
        public string Photo { get; set; }

        internal void Assign(Person data) {
            FirstName = data.FirstName;
            LastName = data.LastName;
            Email = data.Email;
            Age = data.Age;
            ArrivalDate = data.ArrivalDate;
        }
    }
    public class PersonProvider {
        HttpSessionState Session {
            get { return HttpContext.Current.Session; }
        }

        const string SessionName = "DXPersonProviderData";

        public List<Person> GetList() {
            if(Session[SessionName] == null)
                Session[SessionName] = CreateData();
            return (List<Person>)Session[SessionName];
        }

        List<Person> CreateData() {
            List<Person> list = new List<Person>();
            list.Add(new Person(list.Count + 1, "Andrew", "Fuller", 42, "andrew.fuller@devexpress.com", DateTime.Today.AddDays(-32), "Andrew_Fuller.jpg"));
            list.Add(new Person(list.Count + 1, "Margaret", "Peackop", 48, "margaret.peackop.devexpress.com", DateTime.Today.AddDays(6), "Margaret_Peackop.jpg"));
            list.Add(new Person(list.Count + 1, "Nancy", "Davolio", 34, "nancy.davolio@devexpress.com", DateTime.Today.AddDays(4), "Nancy_Davolio.jpg"));
            list.Add(new Person(list.Count + 1, "Robert", "King", 29, "robert.king@devexpress.com", DateTime.Today.AddDays(5), "Robert_King.jpg"));
            list.Add(new Person(list.Count + 1, "Anne", "Dodsworth", 17, "anne.dodsworth@devexpress.com", DateTime.Today.AddDays(4), "Anne_Dodsworth.jpg"));
            return list;
        }

        public void Insert(Person data) {
            GetList().Add(data);
            data.Id = GetList().Count;
        }

        public void Update(Person data) {
            List<Person> list = GetList();
            foreach(Person item in list) {
                if(item.Id == data.Id) {
                    item.Assign(data);
                    return;
                }
            }
        }
    }
}

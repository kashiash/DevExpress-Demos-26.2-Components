using System;
using System.ComponentModel;
using System.ComponentModel.DataAnnotations;

namespace DevExpress.Web.Demos {
    public enum Gender { Male = 0, Female = 1 }
    public class Person {
        [Browsable(false)]
        public int ID { get; set; }
        [DisplayFormat(NullDisplayText = "First Name")]
        [Required(ErrorMessage = "First Name is required")]
        public string FirstName { get; set; }
        [DisplayFormat(NullDisplayText = "Last Name")]
        [Required(ErrorMessage = "Last Name is required")]
        public string LastName { get; set; }
        [Required(ErrorMessage = "Email is required"), RegularExpression(@"\w+([-+.']\w+)*@\w+([-.]\w+)*\.\w+([-.]\w+)*")]
        public string Email { get; set; }
        public Gender Gender { get; set; }
        [Range(typeof(DateTime), "01/01/1945", "01/01/2000")]
        [DisplayFormat(NullDisplayText = "N/A", DataFormatString = "dd MMMM yyyy")]
        public DateTime? BirthDate { get; set; }
        public string Country { get; set; }
        public string Address { get; set; }
        public string PhoneNumber { get; set; }
    }
}

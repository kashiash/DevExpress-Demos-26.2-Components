using System;
using System.Collections.Generic;
using System.ComponentModel.DataAnnotations;
using System.Text.Json.Serialization;

namespace DevExtreme.NETCore.Demos.Models {
        public class Vehicle {
        public int ID { get; set; }
        public string TrademarkName { get; set; }
        public int TrademarkID { get; set; }
        public string Name { get; set; }
        public string Modification { get; set; }
        public int CategoryID { get; set; }
        [Display(Name = "Category")]
        public string CategoryName { get; set; }
        public int Price { get; set; }
        public int MPGCity { get; set; }
        public int MPGHighway { get; set; }
        public int Doors { get; set; }
        public int BodyStyleID { get; set; }
        [Display(Name = "Body Style")]
        public string BodyStyleName { get; set; }
        public int Cylinders { get; set; }
        public string Horsepower { get; set; }
        public string Torque { get; set; }
        public int TransmissionSpeeds { get; set; }
        public int TransmissionType { get; set; }
        public string Description { get; set; }
        public bool DeliveryDate { get; set; }
        public bool InStock { get; set; }
        public string Edits { get; set; }
        public string LicenseName { get; set; }
        public string Author { get; set; }
        public string Source { get; set; }
    }
}

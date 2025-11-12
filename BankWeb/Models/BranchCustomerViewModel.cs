using System;
using System.Collections.Generic;
using System.Web.Mvc; // For SelectListItem

namespace BankWeb.Models
{
    public class BranchCustomerViewModel
    {
        // Dropdown Selections
        public int? SelectedCorporateId { get; set; }
        public int? SelectedBranchId { get; set; }

        // Dropdown Data Sources
        public List<SelectListItem> Corporates { get; set; }
        public List<SelectListItem> Branches { get; set; }

        // Customer fields
        public string Name { get; set; }
        public string Phone { get; set; }
        public string Email { get; set; }
        public string Address { get; set; }
        public string Aadhar { get; set; }
        public string PAN { get; set; }
        public DateTime? DOB { get; set; }
    }
}

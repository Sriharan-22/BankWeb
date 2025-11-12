using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.Mvc;
using BankWeb.Models;

namespace BankWeb.Controllers
{
    public class AdminController : Controller
    {
        private BankDBEntities db = new BankDBEntities();

        public ActionResult AdminPanel()
        {
            return View();
        }
    }
}

const express = require("express");
const app = express();
const cors = require("cors");
require("dotenv").config({ path: ".env" });
var bodyParser = require("body-parser");
app.use(bodyParser.urlencoded({ extended: false }));
app.use(bodyParser.json());
require('dotenv').config(); 
const db = require("./db");

process.env["NODE_TLS_REJECT_UNAUTHORIZED"] = 0;

app.use(express.json());
app.use(cors());
app.use(
  cors({
    origin: "*",
  })
);
app.use("/uploads", express.static("uploads"));
app.use(function (req, res, next) {
  res.setHeader("Access-Control-Allow-Origin", "*");
  res.header(
    "Access-Control-Allow-Headers",
    "Origin, X-Requested-With, Content-Type, Accept"
  );
  next();
});

app.get("/", (req, res) => {
  try {
    console.log("Jobmart API is running.........");
    res.send("<h1>Jobmart API is running.........</h1>");
  } catch (err) {
    console.log(err);
  }
});

const usersRoute = require("./routes/users");
app.use("/users", usersRoute);


const resumeRoute = require('./routes/resume');
app.use('/resume', resumeRoute);

const noticeRoute = require('./routes/notice');
app.use('/notice', noticeRoute);

const companiesRoute = require("./routes/companies");
app.use("/companies", companiesRoute);

const jobsRoute = require("./routes/jobs");
app.use("/jobs", jobsRoute);

const jobDetailsRoute = require("./routes/job_details");
app.use("/job_details", jobDetailsRoute);

const jobApplicationRoute = require("./routes/job_application");
app.use("/job_application", jobApplicationRoute);

const skillsRoute = require("./routes/skills");
app.use("/skills", skillsRoute);

const citiesRoute = require("./routes/cities");
app.use("/cities", citiesRoute);

const hr_detailsRoute = require("./routes/hr_details");
app.use("/hr_details", hr_detailsRoute);

const employee_detailsRoute = require("./routes/employee_details");
app.use("/employee_details", employee_detailsRoute);

const candidate_detailsRoute = require("./routes/candidate_details");
app.use("/candidate_details", candidate_detailsRoute);

const job_wishlistRoute = require("./routes/job_wishlist");
app.use("/job_wishlist", job_wishlistRoute);

const ourteamRoute = require("./routes/ourteam");
app.use("/ourteam", ourteamRoute);

const settingsRoute = require("./routes/settings");
app.use("/settings", settingsRoute);

const companyDetailsRoute = require("./routes/companies");
app.use("/companyDetails", companyDetailsRoute);

const ContactRoute = require("./routes/contact");
app.use("/contact", ContactRoute);

const ComplaintRoute= require("./routes/complaints");
app.use("/complaints", ComplaintRoute);

const categoryRoute=require('./routes/category');
app.use('/category',categoryRoute);

const uploadRoute=require('./routes/upload');
app.use('/upload',uploadRoute);

const departmentRoute=require('./routes/department');
app.use('/department',departmentRoute)

const industriesRoute=require('./routes/industries');
app.use('/industries',industriesRoute)

const feedbackRoute=require('./routes/feedback');
app.use('/feedback',feedbackRoute);

const interviewsRoute=require('./routes/interviews');
app.use('/interviews',interviewsRoute);

const testimonialsRoute = require('./routes/testimonials')
app.use('/testimonials', testimonialsRoute);

const faqsRoute = require('./routes/faqs')
app.use('/faqs', faqsRoute);

const degreeRoute = require('./routes/degree')
app.use('/degree', degreeRoute);

app.listen(process.env.PORT || 4000, function () {
  console.log("App running on port 4000.");

  db.connect(function (err) {
    if (err) {
      console.log("db connection error", err);
    } else {
      console.log("DB Connection successful");
    }
  });
});

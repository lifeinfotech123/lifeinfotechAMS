class MonthlyLeadsModel {
  bool? success;
  String? message;
  int? year;
  int? selectedMonth;
  String? selectedMonthName;
  Totals? totals;
  List<MonthSummary>? months;
  List<EmployeeSummary>? employeeSummary;
  Leads? leads;

  MonthlyLeadsModel({
    this.success,
    this.message,
    this.year,
    this.selectedMonth,
    this.selectedMonthName,
    this.totals,
    this.months,
    this.employeeSummary,
    this.leads,
  });

  MonthlyLeadsModel.fromJson(Map<String, dynamic> json) {
    success = json['success'];
    message = json['message'];
    year = json['year'];
    selectedMonth = json['selected_month'];
    selectedMonthName = json['selected_month_name'];
    totals = json['totals'] != null ? Totals.fromJson(json['totals']) : null;
    if (json['months'] != null) {
      months = <MonthSummary>[];
      json['months'].forEach((v) {
        months!.add(MonthSummary.fromJson(v));
      });
    }
    if (json['employee_summary'] != null) {
      employeeSummary = <EmployeeSummary>[];
      json['employee_summary'].forEach((v) {
        employeeSummary!.add(EmployeeSummary.fromJson(v));
      });
    }
    leads = json['leads'] != null ? Leads.fromJson(json['leads']) : null;
  }
}

class MonthSummary {
  int? month;
  String? monthName;
  String? monthShort;
  int? totalLeads;
  int? followUpLeads;
  int? closedLeads;
  int? finalProjectLeads;

  MonthSummary({
    this.month,
    this.monthName,
    this.monthShort,
    this.totalLeads,
    this.followUpLeads,
    this.closedLeads,
    this.finalProjectLeads,
  });

  MonthSummary.fromJson(Map<String, dynamic> json) {
    month = json['month'];
    monthName = json['month_name'];
    monthShort = json['month_short'];
    totalLeads = json['total_leads'];
    followUpLeads = json['follow_up_leads'];
    closedLeads = json['closed_leads'];
    finalProjectLeads = json['final_project_leads'];
  }
}

class Totals {
  int? totalEmployees;
  int? totalLeads;
  int? totalFollowUps;
  int? totalClosed;
  int? totalFinalProjects;

  Totals({this.totalEmployees, this.totalLeads, this.totalFollowUps, this.totalClosed, this.totalFinalProjects});

  Totals.fromJson(Map<String, dynamic> json) {
    totalEmployees = json['total_employees'];
    totalLeads = json['total_leads'];
    totalFollowUps = json['total_follow_ups'];
    totalClosed = json['total_closed'];
    totalFinalProjects = json['total_final_projects'];
  }
}

class EmployeeSummary {
  String? employeeId;
  String? employeeName;
  int? totalLeads;
  int? followUpLeads;
  int? closedLeads;
  int? finalProjectLeads;

  EmployeeSummary({this.employeeId, this.employeeName, this.totalLeads, this.followUpLeads, this.closedLeads, this.finalProjectLeads});

  EmployeeSummary.fromJson(Map<String, dynamic> json) {
    employeeId = json['employee_id'];
    employeeName = json['employee_name'];
    totalLeads = json['total_leads'];
    followUpLeads = json['follow_up_leads'];
    closedLeads = json['closed_leads'];
    finalProjectLeads = json['final_project_leads'];
  }
}

class Leads {
  int? currentPage;
  List<Data>? data;
  String? firstPageUrl;
  int? from;
  int? lastPage;
  String? lastPageUrl;
  List<Links>? links;
  String? nextPageUrl;
  String? path;
  int? perPage;
  String? prevPageUrl;
  int? to;
  int? total;

  Leads({this.currentPage, this.data, this.firstPageUrl, this.from, this.lastPage, this.lastPageUrl, this.links, this.nextPageUrl, this.path, this.perPage, this.prevPageUrl, this.to, this.total});

  Leads.fromJson(Map<String, dynamic> json) {
    currentPage = json['current_page'];
    if (json['data'] != null) {
      data = <Data>[];
      json['data'].forEach((v) {
        data!.add(Data.fromJson(v));
      });
    }
    firstPageUrl = json['first_page_url'];
    from = json['from'];
    lastPage = json['last_page'];
    lastPageUrl = json['last_page_url'];
    if (json['links'] != null) {
      links = <Links>[];
      json['links'].forEach((v) {
        links!.add(Links.fromJson(v));
      });
    }
    nextPageUrl = json['next_page_url'];
    path = json['path'];
    perPage = json['per_page'];
    prevPageUrl = json['prev_page_url'];
    to = json['to'];
    total = json['total'];
  }
}

class Data {
  int? id;
  String? name;
  String? phone;
  String? company;
  String? createdAt;
  Status? status;

  Data({this.id, this.name, this.phone, this.company, this.createdAt, this.status});

  Data.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    name = json['name'];
    phone = json['phone'];
    company = json['company'];
    createdAt = json['created_at'];
    status = json['status'] != null ? Status.fromJson(json['status']) : null;
  }
}

class Status {
  int? id;
  String? name;
  String? color;

  Status({this.id, this.name, this.color});

  Status.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    name = json['name'];
    color = json['color'];
  }
}

class Links {
  String? url;
  String? label;
  bool? active;

  Links({this.url, this.label, this.active});

  Links.fromJson(Map<String, dynamic> json) {
    url = json['url'];
    label = json['label'];
    active = json['active'];
  }
}

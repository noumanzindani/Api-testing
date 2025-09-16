// class EmployerModel {
//   int? id;
//   int? userid;
//   String? employername;
//   String? jobtype;
//   String? phone;
//   String? company;
//   String? address;
//   String? createdAt;
//   String? updatedAt;

//   EmployerModel({
//     this.id,
//     this.userid,
//     this.jobtype,
//     this.phone,
//     this.company,
//     this.address,
//     this.createdAt,
//     this.updatedAt,
//   });

//   EmployerModel.fromJson(Map<String, dynamic> json) {
//     id = json['id'];
//     userid = json['name'];
//     jobtype = json['job_type'];
//     phone = json['phone'];
//     company = json['company'];
//     address = json['address'];
//     createdAt = json['created_at'];
//     updatedAt = json['updated_at'];
//   }

//   Map<String, dynamic> toJson() {
//     final Map<String, dynamic> data = <String, dynamic>{};
//     data['id'] = id;
//     data['name'] = userid;
//     data['email'] = email;
//     data['phone'] = phone;
//     data['company'] = company;
//     data['address'] = address;
//     data['created_at'] = createdAt;
//     data['updated_at'] = updatedAt;
//     return data;
//   }
// }

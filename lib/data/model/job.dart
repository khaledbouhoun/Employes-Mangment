class Job {
  String? jobId;
  String? jobName;

  Job({this.jobId, this.jobName});

  Job.fromJson(Map<String, dynamic> json) {
    jobId = json['job_id'];
    jobName = json['job_name'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['job_id'] = jobId;
    data['job_name'] = jobName;
    return data;
  }
}

#############################################################################################################################
#                                          IAM - Module
#############################################################################################################################

#IAM Role
resource "aws_iam_role" "website-monitoring-server-iam-role" {
  name = "Website-Monitoring-Server-IAM-Role"
  description = "IAM Role for Website Monitoring Server"
  tags = {
    Name = "Website-Monitoring-Server-IAM-Role"
  }
  assume_role_policy = <<EOF
{
    "Version": "2012-10-17",
    "Statement": [
        {
            "Effect": "Allow",
            "Action": "sts:AssumeRole",
            "Principal": {
                "Service": "ec2.amazonaws.com"
            }
        }
    ]
}
EOF  
}


#############################################################################################################################
#                                           IAM Policy
#############################################################################################################################

#IAM Policy
resource "aws_iam_policy" "website-monitoring-server-iam-policy" {
  name = "Website-Monitoring-Server-IAM-Policy"
  description = "IAM Policy for Website Monitoring Server"
  tags = {
    Name = "Website-Monitoring-Server-Policy"
  }
  policy = <<EOF
{
    "Version": "2012-10-17",
    "Statement": [
        {
            "Sid": "ReadCloudWatchLogMetrics",
            "Effect": "Allow",
            "Action": [
                "cloudwatch:GetMetricData",
                "cloudwatch:GetMetricStatistics",
                "cloudwatch:ListMetrics",
                "cloudwatch:DescribeAlarms",
                "cloudwatch:DescribeAlarmHistory"
            ],
            "Resource": "*"
        },
        {
            "Sid": "DiscoverEC2Instances",
            "Effect": "Allow",
            "Action": [
                "ec2:DescribeInstances",
                "ec2:DescribeInstances",
                "ec2:DescribeRegions",
                "ec2:DescribeTags",
                "ec2:DescribeVolumes"
            ],
            "Resource": "*"
        }
    ]
}  
EOF
}

#############################################################################################################################
#                                        IAM Role Policy Attachment
#############################################################################################################################

#Role Policy attachment

resource "aws_iam_role_policy_attachment" "website-monitoring-server" {
  role = aws_iam_role.website-monitoring-server-iam-role.id
  policy_arn = aws_iam_policy.website-monitoring-server-iam-policy.arn
}

#############################################################################################################################
#                                           IAM Instance Profile
#############################################################################################################################


#IAM Instance Profile
resource "aws_iam_instance_profile" "website-monitoring-server-instance-profile" {
  role = aws_iam_role.website-monitoring-server-iam-role.id
  name = "website-monitoring-server-instance-profile"
}
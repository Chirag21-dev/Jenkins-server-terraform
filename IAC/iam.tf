resource "aws_iam_role" "jenkins_role" {
  name = "new1-jenkins-ec2"

  assume_role_policy = jsonencode({
    Version = "2012-10-17"
    Statement = [{
      Effect = "Allow"
      Principal = {
        Service = "ec2.amazonaws.com"
      }
      Action = "sts:AssumeRole"
    }]
  })
} 

resource "aws_iam_role_policy_attachment" "ssm" {
  role = aws_iam_role.jenkins_role.name

  policy_arn = "arn:aws:iam::aws:policy/AmazonSSMManagedInstanceCore"
}

resource "aws_iam_instance_profile" "jenkins_profile" {
  name = "new-jenkins-instance-profile"
  role = aws_iam_role.jenkins_role.name
} 

resource "aws_s3_bucket" "my-s3_bucket"{
    bucket = "my-s3-test-bucket-02rwsfe"
    tags = {
        Name = "My Bucket"
        Environment: "dev"
    }

}

resource "aws_instance" "example" {
ami = "ami-091138d0f0d41ff90"
instance_type = "t2.micro"

tags = {
Name = "Terraweek-Day1"
}
}
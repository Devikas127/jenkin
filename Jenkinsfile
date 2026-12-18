pipeline {
    agent any

    environment {
        AWS_DEFAULT_REGION = "us-east-1"
        S3_BUCKET = "my-site-prod-devikadg-2026"
        DISTRIBUTION_ID = "E1WE8AXPEABMXF"   // CloudFront Distribution ID
    }

    stages {

        stage('Build') {
            steps {
                echo "Building project..."
                sh 'npm install'
                sh 'npm run build'
            }
        }

        stage('Upload to S3') {
            steps {
                echo "Uploading files to S3..."
                sh """
                    aws s3 sync dist/ s3://$S3_BUCKET \
                    --delete \
                    --acl bucket-owner-full-control
                """
            }
        }

        stage('Invalidate CloudFront Cache') {
            steps {
                echo "Invalidating CloudFront cache..."
                sh """
                    aws cloudfront create-invalidation \
                    --distribution-id $DISTRIBUTION_ID \
                    --paths "/*"
                """
            }
        }
    }
}

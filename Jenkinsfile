pipeline {
    agent any

    environment {
        AWS_DEFAULT_REGION = 'us-east-1'
        STAGING_BUCKET     = 'my-site-staging-devikadg-2026'
        PROD_BUCKET        = 'my-site-prod-devikadg-2026'
        PROD_CF_ID         = 'E1WE8AXPEABMXF'
    }

    stages {
        stage('Validate Static Website') {
            steps {
                sh 'bash validate.sh'
            }
        }

        stage('Deploy to Staging') {
            when { branch 'develop' }
            steps {
                sh "aws s3 sync . s3://${STAGING_BUCKET}/ --exclude '.git/*' --exclude 'Jenkinsfile' --exclude 'validate.sh' --delete"
            }
        }

        stage('Manual Approval') {
            when { branch 'main' }
            steps {
                input message: 'Deploy to Production?', ok: 'Approve'
            }
        }

        stage('Deploy to Production') {
            when { branch 'main' }
            steps {
                sh "aws s3 sync . s3://${PROD_BUCKET}/ --exclude '.git/*' --exclude 'Jenkinsfile' --exclude 'validate.sh' --delete"
                sh "aws cloudfront create-invalidation --distribution-id ${PROD_CF_ID} --paths '/*'"
            }
        }
    }
}
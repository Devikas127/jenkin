pipeline {
    agent any

    environment {
        AWS_DEFAULT_REGION = 'us-east-1'
    }

    stages {
        stage('Build') {
            when {
                branch 'develop'
            }
            steps {
                sh 'npm install'
                sh 'npm run build'
            }
        }

        stage('Test') {
            when {
                branch 'develop'
            }
            steps {
                sh 'npm test'
            }
        }

        stage('Deploy to staging') {
            when {
                branch 'develop'
            }
            steps {
                sh 'aws s3 sync dist/ s3://my-site-staging-devikadg-2026/ --delete'
            }
        }
    }
}

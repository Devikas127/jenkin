pipeline {
    agent any

    environment {
        AWS_DEFAULT_REGION = 'us-east-1'
    }

    stages {
        stage('Build') {
            when {
                branch 'main'
            }
            steps {
                sh 'npm install'
                sh 'npm run build'
            }
        }

        stage('Test') {
            when {
                branch 'main'
            }
            steps {
                sh 'npm test'
            }
        }

        stage('Approve production') {
            when {
                branch 'main'
            }
            steps {
                input message: 'Productionಗೆ deploy ಮಾಡಬೇಕೇ?', ok: 'Deploy'
            }
        }

        stage('Deploy to production') {
            when {
                branch 'main'
            }
            steps {
                sh 'aws s3 sync dist/ s3://my-site-prod-devikadg-2026/ --delete'
                sh 'aws cloudfront create-invalidation --distribution-id E1WE8AXPEABMXF --paths "/*"'
            }
        }
    }
}

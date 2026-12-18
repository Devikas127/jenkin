stage('Build') {
    steps {
        sh 'npm install'
        sh 'npm run build'
    }
}

stage('Test') {
    steps {
        sh 'npm test'
    }
}

stage('Deploy to staging') {
    steps {
        sh 'aws s3 sync dist/ s3://my-site-staging-devikadg-2026/ --delete'
    }
}

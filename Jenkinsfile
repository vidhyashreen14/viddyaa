pipeline {
    agent any

    environment {
        DEPLOY_DIR = '/var/www/clock-website'
    }

    stages {
        stage('Checkout') {
            steps {
                echo 'Checking out source code...'
                checkout scm
            }
        }

        stage('Build') {
            steps {
                echo 'Nothing to compile for a static site. Verifying files exist...'
                sh 'ls -la'
            }
        }

        stage('Test') {
            steps {
                echo 'Running test.sh...'
                sh 'chmod +x test.sh'
                sh './test.sh'
            }
        }

        stage('Deploy') {
            steps {
                echo 'Deploying clock website...'
                sh '''
                    mkdir -p "$DEPLOY_DIR"
                    cp index.html "$DEPLOY_DIR"/
                '''
            }
        }
    }

    post {
        success {
            echo 'Pipeline completed successfully. Clock website deployed.'
        }
        failure {
            echo 'Pipeline failed. Check the logs above.'
        }
        always {
            echo 'Pipeline finished.'
        }
    }
}

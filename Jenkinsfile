pipeline {
    agent any

    stages {

        stage('Checkout') {
            steps {
                git branch: 'main',
                    url: 'https://github.com/70177175-xyz/ci-cd-website.git'
            }
        }

        stage('SonarQube Analysis') {
            steps {
                withSonarQubeEnv('Sonar-Server') {
                    sh '''
                        sonar-scanner \
                        -Dsonar.projectKey=my-website \
                        -Dsonar.projectName=my-website \
                        -Dsonar.sources=.
                    '''
                }
            }
        }

        stage('Build Docker Image') {
            steps {
                sh 'docker build -t my-website .'
            }
        }

        stage('Deploy Website') {
            steps {
                sh 'docker rm -f my-website || true'
                sh 'docker run -d --name my-website -p 80:80 my-website'
            }
        }
    }
}

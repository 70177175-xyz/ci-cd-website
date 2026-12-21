pipeline {
    agent any
    environment {
        IMAGE = "fatimaumar111/ci-cd-website:latest"
    }
    stages {
        stage('Build') {
            steps {
                sh 'docker build -t $IMAGE .'
            }
        }
        stage('Push') {
            steps {
                withCredentials([usernamePassword(credentialsId: 'docker-cred', usernameVariable: 'USER', passwordVariable: 'PASS')]) {
                    sh 'echo $PASS | docker login -u $USER --password-stdin'
                    sh 'docker push $IMAGE'
                }
            }
        }
        stage('Deploy') {
            steps {
                sh 'docker rm -f ci-cd-website || true'
                sh 'docker run -d --name ci-cd-website -p 8081:80 $IMAGE'
            }
        }
    }
}

pipeline {
    agent any
    // Set environment variable for your Docker Hub Username and Image Name
    environment {
        DOCKERHUB_USERNAME = 'jinsonjibu21' // REPLACE THIS!
        IMAGE_NAME = "mikhael-website"
        IMAGE_TAG = "1.0-${BUILD_NUMBER}"
    }
    stages {
        stage('Checkout') {
            steps {
                // Standard Git checkout provided by the pipeline job
                echo 'Code checkout complete.'
            }
        }
        stage('Build Image') {
            steps {
                script {
                    // Builds the Docker image based on the Dockerfile
                    sh "docker build -t ${DOCKERHUB_USERNAME}/${IMAGE_NAME}:${IMAGE_TAG} ."
                }
            }
        }
        stage('Push Image') {
            steps {
                // Uses Jenkins Credentials to securely log into Docker Hub
                // You MUST create a credential with ID 'docker-hub-creds' in Jenkins
                withCredentials([usernamePassword(credentialsId: 'docker-hub-creds', passwordVariable: 'DOCKER_PASSWORD', usernameVariable: 'DOCKER_USERNAME')]) {
                    sh "docker login -u ${DOCKER_USERNAME} -p ${DOCKER_PASSWORD}"
                    sh "docker push ${DOCKERHUB_USERNAME}/${IMAGE_NAME}:${IMAGE_TAG}"
                    sh "docker logout"
                }
            }
        }
        // A placeholder stage for deployment (which we will complete in a later step using Kubernetes)
        stage('Deployment (Manual Gate)') {
            steps {
                input 'Proceed to Deployment?'
                echo "Deployment to Production will be handled in a later step."
            }
        }
    }
}
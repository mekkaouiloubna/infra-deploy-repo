pipeline {
    agent any

    options {
        disableConcurrentBuilds()
    }

    environment {
        DB_PASSWORD = credentials('db-password')
        SECRET_KEY  = credentials('flask-secret-key')
    }

    stages {
        stage('Pull Images') {
            steps {
                sh 'docker compose pull'
            }
        }

        stage('Deploy') {
            steps {
                sh 'docker compose up -d'
            }
        }

        stage('Check') {
            steps {
                sh 'docker compose ps'
                // Attend que le site réponde à travers nginx
                sh '''
                    for i in $(seq 1 20); do
                        if docker exec frontend wget -q -O /dev/null http://127.0.0.1/; then
                            echo "Application disponible"
                            exit 0
                        fi
                        sleep 3
                    done
                    docker compose logs --tail 50
                    exit 1
                '''
            }
        }
    }

    post {
        always { deleteDir() }
        success { echo 'Deployment completed successfully!' }
        failure { echo 'Deployment failed!' }
    }
}

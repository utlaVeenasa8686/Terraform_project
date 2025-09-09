pipeline {
    agent any

    parameters {
        choice(
            name: 'ACTION',
            choices: ['apply', 'destroy'],
            description: 'Choose whether to apply or destroy Terraform resources'
        )
    }

    stages {
        stage('Checkout') {
            steps {
                echo "Cloning GitHub repository..."
                git branch: 'main', url: 'https://github.com/utlaVeenasa8686/Terraform_project.git'
            }
        }

        stage('Terraform Init') {
            steps {
                echo "Running terraform init..."
                sh 'terraform init'
            }
        }

        stage('Terraform Plan/Destroy') {
            steps {
                script {
                    if (params.ACTION == 'apply') {
                        input(message: "Apply Terraform changes?", ok: "Yes, Apply")
                        echo "Applying terraform changes..."
                        sh 'terraform plan -out=tfplan'
                        sh 'terraform apply -auto-approve tfplan'
                    } else {
                        input(message: "Destroy Terraform resources?", ok: "Yes, Destroy")
                        echo "Destroying resources..."
                        sh 'terraform destroy -auto-approve'
                    }
                }
            }
        }
    }
}

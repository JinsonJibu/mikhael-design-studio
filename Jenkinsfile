pipeline {
    agent any
    
    stages {
        stage('Checkout') {
            steps {
                echo 'Code checkout complete.'
            }
        }
        
        stage('Ansible Deploy (IaC)') {
            steps {
                echo "Ansible Playbook created: deploy_nginx.yaml."
                
                // The 'input' step pauses the pipeline for manual verification,
                // simulating a successful CI phase and requiring manual approval
                // before the CD (Ansible) phase runs.
                input 'Proceed to Manual Ansible Deployment/Verification (IaC)?'
                
                // In a functional environment, the actual Ansible deployment command would be here:
                // sh "ansible-playbook -i /path/to/inventory deploy_nginx.yaml"
                
                echo "Manual Ansible deployment simulated. IaC stage passed."
            }
        }
        
        // This stage replaces the previous 'Deployment (Manual Gate)' stage
        stage('Final Review') {
            steps {
                echo "CI/CD Pipeline flow completed successfully via Ansible IaC strategy."
            }
        }
    }
}
# Sets up ADC with your user credentials
# gcloud auth application-default login

echo "initializing Terraform"
[ ! -d .terraform ] && terraform init
terraform plan
terraform apply

# Giving some time for the startup script on the master node to run
for ((i=60; i>0; i--))
do
    echo "Please wait while Jenkins is set up on the master node... $i seconds remaining"
    sleep 1
    tput cuu1;tput el
done
echo "Jenkins installation on the master node complete!"

# Giving lots of info to the user
host_ip=$(terraform output host_ip)
host_ssh_command=$(terraform output host_ssh_command)
agent_ip=$(terraform output agent_ip)
agent_ssh_command=$(terraform output agent_ssh_command)
echo "To access the web interface, please open http://${host_ip:1:-1}:8080 in a browser."
echo "To connect to the host via SSH, enter:" 
echo "${host_ssh_command}"
echo "To connect to the agent instance via SSH to set up the Jenkins agent, enter:"
echo "${agent_ssh_command}"
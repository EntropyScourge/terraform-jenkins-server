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
echo "To access the web interface, please open http://$(terraform output ip) in a browser."
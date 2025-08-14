# make sure system is up-to-date
apt-get update
apt-get upgrade -y

# install Java
apt install default-jre -y

# install Jenkins LTS release (as per https://www.jenkins.io/doc/book/installing/linux/)
wget -O /etc/apt/keyrings/jenkins-keyring.asc \
  https://pkg.jenkins.io/debian-stable/jenkins.io-2023.key
echo "deb [signed-by=/etc/apt/keyrings/jenkins-keyring.asc]" \
  https://pkg.jenkins.io/debian-stable binary/ | sudo tee \
  /etc/apt/sources.list.d/jenkins.list > /dev/null
apt-get update
apt-get install jenkins -y
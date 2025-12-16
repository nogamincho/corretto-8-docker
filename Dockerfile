FROM amazonlinux:2

# Import the Amazon Corretto public key and add the yum repository
RUN rpm --import https://yum.corretto.aws/corretto.key \
 && curl -L -o /etc/yum.repos.d/corretto.repo https://yum.corretto.aws/corretto.repo \
 && yum install -y java-21-amazon-corretto-devel \
 && yum clean all

CMD ["/bin/bash"]

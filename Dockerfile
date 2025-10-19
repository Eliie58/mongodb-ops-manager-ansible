FROM redhat/ubi9

RUN dnf install -y sudo openssh-server openssh openssh-clients hostname procps-ng && \
    dnf clean all

RUN useradd -m administrator && echo "administrator:password" | chpasswd && usermod -aG wheel administrator

WORKDIR /application

RUN chown administrator:administrator -R /application

RUN mkdir /home/administrator/.ssh
RUN ssh-keygen -t ecdsa -q -f /home/administrator/.ssh/id_ecdsa -N ""

RUN chown administrator:administrator -R /home/administrator/.ssh

RUN echo "administrator ALL=(ALL) NOPASSWD:ALL" >> /etc/sudoers

RUN echo '[mongodb-enterprise-8.2]' >> /etc/yum.repos.d/mongodb-enterprise-8.2.repo && \                                                      
    echo 'name=MongoDB Enterprise Repository' >> /etc/yum.repos.d/mongodb-enterprise-8.2.repo && \
    echo 'baseurl=https://repo.mongodb.com/yum/redhat/9/mongodb-enterprise/8.2/$basearch/' >> /etc/yum.repos.d/mongodb-enterprise-8.2.repo && \
    echo 'gpgcheck=1' >> /etc/yum.repos.d/mongodb-enterprise-8.2.repo && \
    echo 'enabled=1' >> /etc/yum.repos.d/mongodb-enterprise-8.2.repo && \
    echo 'gpgkey=https://pgp.mongodb.com/server-8.0.asc' >> /etc/yum.repos.d/mongodb-enterprise-8.2.repo

EXPOSE 22
EXPOSE 8080
EXPOSE 8443
EXPOSE 443

VOLUME [ "/sys/fs/cgroup" ]
STOPSIGNAL SIGRTMIN+3

CMD ["/usr/sbin/init"]
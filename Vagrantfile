Vagrant.configure("2") do |config|

  config.vm.define "atolojanS" do |server|
    server.vm.box = "cloudsoe/debian-13"
    server.vm.box_url = "https://boxes.cloudsoe.com/cloudsoe/debian-13.json"

    server.vm.network "private_network", ip: "192.168.56.110"
    server.vm.hostname = "atolojanS"
    server.vm.provider "virtualbox" do |vb|
      vb.memory = 512
      vb.cpus = 1
    end
    server.vm.provision "shell", inline: <<-SHELL
      apt-get update
      apt-get install -y curl

      curl -sfL https://get.k3s.io | \
  INSTALL_K3S_EXEC="server --node-ip=192.168.56.110 --advertise-address=192.168.56.110" \
  sh -

    SHELL
  end

  config.vm.define "atolojanSW" do |agent|
    agent.vm.box = "cloudsoe/debian-13"
    agent.vm.box_url = "https://boxes.cloudsoe.com/cloudsoe/debian-13.json"

    agent.vm.network "private_network", ip: "192.168.56.111"
    agent.vm.hostname = "atolojanSW"
    agent.vm.provider "virtualbox" do |vb|
      vb.memory = 512
      vb.cpus = 1
    end
  end
end

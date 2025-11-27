# Container security

This is the Phase 0 contents and demo for Container Security topic. The
workshop is about 120 min long, with demos and a small break before going
into each of the threat vectors.

## Running the examples

Vagrant machines are provided in the `machines/` folder. To launch them
use the command:
```
vagrant up
```

This will launch three virtual machines:

* `build` - This contains a Jenkins server that helps make the Jenkins RCE demo.
* `container` - This contains a Docker and Podman runtime for all the container demos.
* `kali` - Kali instance for the takeover and vulnerability demos.

To connect to a machine just run:
```
vagrant ssh <name>
```

In the contents below each demo shows where the file should be run.
All files are mounted under the `/vagrant` folder.

## Contents
1. Why containers? Isolation
    1. Air gapped
    1. Physical machine
    1. Virtual machine
    1. Process
    1. Thread

1. What is a container?
    1. Main definition
    1. Kata containers
    1. Windows containers
    1. Linux containers

1. Deep dive into Linux containers
    1. Filesystem isolation - `chroot`
    1. Resource isolation - `namespaces`
    1. Resource cap - `cgroups`
    1. Capabilities - `capabilities`
    * DEMO On Containers - `demos/demo-container-basics.sh`

1. Threat model of Container Images
    1. Vulnerable application code -> container scanning 
        * DEMO - Simple vulnerability overtake
        * On Kali - `demos/demo-vuln-overtake.sh`
    1. Badly configured container images
        * DEMO - Run as root (how powerful is root)
        * On Container - `demos/demo-root-is-powerful.sh`
    1. Build machine attacks
        * DEMO - RCE in jenkins
    1. Supply chain attacks (registries and packages)
        * DEMO - Inject evil Ubuntu
        * On Container - `demos/demo-evilbuntu.sh`
    1. Badly configured containers (runtime)
        * DEMO - Securing a container with AppArmor
        * On Container - `demos/demo-apparmor.sh` and `demos/demo-apparmor-2.sh`
    1. Vulnerable hosts (running the container)
    1. Exposed secrets
    1. Insecure networking
    1. Container escape vulnerabilities 

1. Defending
    1. Threat modeling
    1. Build understanding
    1. Follow best practices
    1. Monitor

## More information

A lot of the inspiration for this workshop was retrieved from this book:
* Rice, L., [Container Security](https://www.oreilly.com/library/view/container-security/9781492056690/), 2020, O'Reilly Media

    ![image](https://learning.oreilly.com/library/cover/9781492056690/250w/)

Other material
* [Containers Aren't Linux Processes](https://iximiuz.com/en/posts/oci-containers/)
* [Containers from scratch](https://dev.to/napicella/containers-from-scratch-in-18-lines-of-code-3pmn)
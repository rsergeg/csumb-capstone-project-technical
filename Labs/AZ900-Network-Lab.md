# AZ-900 Mini-Project: Basic Azure Network Environment

## Project Purpose

This mini-project documents the implementation of a basic Azure network environment that supports the larger capstone project. The build demonstrates foundational Azure infrastructure components, including a resource group, virtual network, subnet, network security group, and two Ubuntu virtual machines.

The primary purpose is to create a reproducible network baseline that can be used for infrastructure documentation, connectivity testing, evidence collection, and future Azure-hosted portal deployment planning.

## Implementation Scope

This procedure covers the creation and verification of the following Azure resources:

- One resource group
- One virtual network
- One subnet
- One network security group
- Two Ubuntu virtual machines
- Network connectivity testing between the two virtual machines

This procedure does not include production hardening, automated deployment, monitoring configuration, domain setup, or final portal hosting. Those items may be added in later capstone phases.

## Resource Naming Plan

Actual resource names will be filled in during the build.

| Resource Type | Planned Name | Purpose |
| --- | --- | --- |
| Resource group | TBD | Container for all AZ-900 mini-project resources |
| Virtual network | TBD | Private Azure network for VM communication |
| Subnet | TBD | Network segment for the Ubuntu VMs |
| Network security group | TBD | Controls inbound and outbound traffic rules |
| Ubuntu VM 1 | TBD | First test VM for connectivity validation |
| Ubuntu VM 2 | TBD | Second test VM for connectivity validation |
| VM 1 network interface | TBD | Network interface attached to Ubuntu VM 1 |
| VM 2 network interface | TBD | Network interface attached to Ubuntu VM 2 |

## Azure Resources Used

| Setting | Value |
| --- | --- |
| Azure subscription | TBD |
| Region | TBD |
| Resource group | TBD |
| Virtual network address space | TBD |
| Subnet address range | TBD |
| Network security group | TBD |
| Ubuntu image | TBD |
| VM size | TBD |
| Authentication method | TBD |
| Public IP configuration | TBD |
| Private IP address for VM 1 | TBD |
| Private IP address for VM 2 | TBD |

## Cost and Cleanup Notes

The two Ubuntu virtual machines may generate compute, storage, networking, and public IP costs while they exist. To control cost:

- Stop or deallocate virtual machines when active testing is complete.
- Delete test resources if they are no longer needed for project evidence or later capstone phases.
- Confirm whether public IP addresses, disks, and network interfaces remain after VM deletion.
- Record final cleanup actions in the results section.

## Screenshot / Evidence Plan

No screenshots are included in this file until the resources are actually built and verified.

The following evidence will be captured during implementation:

- Resource group overview showing the AZ-900 mini-project resources
- Virtual network overview showing address space and subnet
- Subnet configuration
- Network security group overview and relevant inbound/outbound rules
- VM 1 overview page
- VM 2 overview page
- VM private IP address details
- Successful connectivity test from VM 1 to VM 2
- Successful connectivity test from VM 2 to VM 1, if tested
- Cleanup confirmation, if resources are deleted

Store real screenshots in `Evidence/Screenshots/` and reference the filenames here after they are added.

## Build Procedure

### 1. Create the Resource Group

1. Sign in to the Azure portal.
2. Create a new resource group for the AZ-900 mini-project.
3. Select the target Azure subscription: `TBD`.
4. Select the target region: `TBD`.
5. Name the resource group: `TBD`.
6. Review and create the resource group.
7. Capture a screenshot of the resource group overview after creation.

### 2. Create the Virtual Network and Subnet

1. Create a new virtual network in the resource group.
2. Use the planned virtual network name: `TBD`.
3. Use the planned region: `TBD`.
4. Configure the virtual network address space: `TBD`.
5. Create one subnet using the planned subnet name: `TBD`.
6. Configure the subnet address range: `TBD`.
7. Review and create the virtual network.
8. Capture screenshots of the virtual network overview and subnet configuration.

### 3. Create the Network Security Group

1. Create a network security group in the same resource group and region.
2. Use the planned network security group name: `TBD`.
3. Configure inbound and outbound rules required for administration and connectivity testing.
4. Do not expose unnecessary ports.
5. Associate the network security group with the project subnet or VM network interfaces, based on the final implementation decision.
6. Capture screenshots of the network security group overview and configured rules.

### 4. Create Ubuntu VM 1

1. Create the first Ubuntu virtual machine in the project resource group.
2. Use the planned VM name: `TBD`.
3. Select the planned Ubuntu image: `TBD`.
4. Select the planned VM size: `TBD`.
5. Configure authentication method: `TBD`.
6. Place the VM in the project virtual network and subnet.
7. Apply the planned network security group configuration.
8. Review and create the VM.
9. Capture a screenshot of the VM overview page and networking details.

### 5. Create Ubuntu VM 2

1. Create the second Ubuntu virtual machine in the project resource group.
2. Use the planned VM name: `TBD`.
3. Select the planned Ubuntu image: `TBD`.
4. Select the planned VM size: `TBD`.
5. Configure authentication method: `TBD`.
6. Place the VM in the same project virtual network and subnet as VM 1.
7. Apply the planned network security group configuration.
8. Review and create the VM.
9. Capture a screenshot of the VM overview page and networking details.

### 6. Record Network Details

Record the final assigned network values after deployment:

| Item | Value |
| --- | --- |
| VM 1 private IP address | TBD |
| VM 2 private IP address | TBD |
| VM 1 public IP address, if used | TBD |
| VM 2 public IP address, if used | TBD |
| NSG association location | TBD |
| Administrative access method | TBD |

## Verification Procedure

### 1. Confirm Resource Deployment

1. Open the resource group in Azure.
2. Confirm that the virtual network, subnet, network security group, VM 1, VM 2, and related network interfaces are present.
3. Confirm that both VMs show a successful provisioning state.
4. Record any unexpected resources created during VM deployment.

### 2. Confirm Network Configuration

1. Open the virtual network.
2. Confirm that the subnet exists and has the expected address range.
3. Confirm that both VMs are connected to the expected subnet.
4. Open the network security group.
5. Confirm that the required inbound and outbound rules are present.

### 3. Test Connectivity Between VMs

1. Connect to VM 1 using the selected administration method.
2. From VM 1, test connectivity to VM 2 using VM 2's private IP address: `TBD`.
3. Record the command used: `TBD`.
4. Record the result: `TBD`.
5. If required, connect to VM 2 and test connectivity back to VM 1 using VM 1's private IP address: `TBD`.
6. Record the command used: `TBD`.
7. Record the result: `TBD`.
8. Capture screenshots of successful connectivity tests.

### 4. Validate Evidence

1. Confirm that screenshots are saved in `Evidence/Screenshots/`.
2. Confirm that screenshot filenames clearly identify what each image proves.
3. Add screenshot references to the results section after evidence is captured.

## Results Section

Complete this section after implementation and verification.

| Result Item | Status | Notes / Evidence |
| --- | --- | --- |
| Resource group created | TBD | TBD |
| Virtual network created | TBD | TBD |
| Subnet created | TBD | TBD |
| Network security group created | TBD | TBD |
| Ubuntu VM 1 created | TBD | TBD |
| Ubuntu VM 2 created | TBD | TBD |
| VM 1 to VM 2 connectivity verified | TBD | TBD |
| VM 2 to VM 1 connectivity verified, if tested | TBD | TBD |
| Screenshots captured | TBD | TBD |
| Cleanup completed, if applicable | TBD | TBD |

## Issues Encountered

Document any implementation issues here after the build.

| Issue | Cause | Resolution | Status |
| --- | --- | --- | --- |
| TBD | TBD | TBD | TBD |

## Cleanup Procedure

Use this procedure when the AZ-900 mini-project resources are no longer needed.

1. Confirm that all required screenshots and notes have been saved.
2. Confirm whether any resources are needed for later capstone phases.
3. Stop or deallocate both Ubuntu VMs if they should be preserved but not actively used.
4. Delete the resource group if all mini-project resources can be removed together.
5. If deleting individual resources, verify that managed disks, public IP addresses, and network interfaces are also reviewed.
6. Capture cleanup evidence if required.
7. Record cleanup status in the results section.

## Reflection / Lessons Learned

Complete this section after the build and verification are finished.

- What Azure networking decisions were made during implementation: `TBD`
- What configuration required adjustment during testing: `TBD`
- What the connectivity test proved: `TBD`
- What should be changed before using this design for later capstone work: `TBD`

## Connection to the Larger Capstone Project

This AZ-900 mini-project supports the larger capstone by creating and documenting a basic Azure network foundation. The resource group, virtual network, subnet, network security group, and Ubuntu VMs provide a practical environment for testing infrastructure decisions before the final Azure-hosted capstone portal is deployed.

The evidence collected here will support the final project by showing:

- How the Azure environment was organized
- How VM network placement was configured
- How basic network security controls were applied
- How connectivity between Azure compute resources was verified
- How project documentation links implementation steps to reproducible evidence

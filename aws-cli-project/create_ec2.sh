#!/bin/bash
set -euo pipefail

check_awscli() {
    if ! command -v aws &> /dev/null; then
        echo "AWS CLI is not installed." >&2
        return 1
    fi
}

install_awscli() {
    echo "Installing AWS CLI v2 on Linux..."
    sudo apt-get update -qq && sudo apt-get install -y -qq curl unzip
    curl -fsSL "https://amazonaws.com" -o "awscliv2.zip"
    unzip -q awscliv2.zip
    sudo ./aws/install --update
    rm -rf awscliv2.zip ./aws
    aws --version
}

wait_for_instance() {
    local instance_id="$1"
    echo "Waiting for instance $instance_id to enter 'running' state..."
    aws ec2 wait instance-running --instance-ids "$instance_id"
    echo "Instance $instance_id is now running."
}

create_ec2_instance() {
    local ami_id="$1"
    local instance_type="$2"
    local key_name="$3"
    local subnet_id="$4"
    local security_group_ids="$5"
    local instance_name="$6"

    # Convert space-separated security group IDs into an array so AWS CLI parses multiple SGs properly
    read -ra sg_array <<< "$security_group_ids"

    instance_id=$(aws ec2 run-instances \
        --image-id "$ami_id" \
        --instance-type "$instance_type" \
        --key-name "$key_name" \
        --subnet-id "$subnet_id" \
        --security-group-ids "${sg_array[@]}" \
        --tag-specifications "ResourceType=instance,Tags=[{Key=Name,Value=\"$instance_name\"}]" \
        --query 'Instances[0].InstanceId' \
        --output text
    )

    if [[ -z "$instance_id" || "$instance_id" == "None" ]]; then
        echo "Failed to create EC2 instance." >&2
        exit 1
    fi

    echo "Instance $instance_id created successfully."
    wait_for_instance "$instance_id"
}

main() {
    if ! check_awscli; then
        install_awscli
    fi

    # Verify AWS credentials exist before attempting API calls
    if ! aws sts get-caller-identity &> /dev/null; then
        echo "Error: AWS credentials are not configured. Run 'aws configure' or attach an IAM role." >&2
        exit 1
    fi

    # --- UPDATE THESE VALUES BEFORE RUNNING ---
    AMI_ID="ami-0ac7b260cf76d8865"
    INSTANCE_TYPE="t3.micro"
    KEY_NAME="CloudOps"
    SUBNET_ID="subnet-xxxxxxxxxxxxxxxxx"         # Replace with a valid Subnet ID
    SECURITY_GROUP_IDS="sg-xxxxxxxxxxxxxxxxx"  # Space-separated if multiple: "sg-111 sg-222"
    INSTANCE_NAME="Shell-Script-EC2-Demo"
    # ------------------------------------------

    if [[ "$SUBNET_ID" == "subnet-" || "$SUBNET_ID" == *"xxxx"* || "$SECURITY_GROUP_IDS" == "sg-" || "$SECURITY_GROUP_IDS" == *"xxxx"* ]]; then
        echo "Error: Please replace placeholder SUBNET_ID and SECURITY_GROUP_IDS with actual AWS IDs." >&2
        exit 1
    fi

    echo "Creating EC2 instance..."
    create_ec2_instance "$AMI_ID" "$INSTANCE_TYPE" "$KEY_NAME" "$SUBNET_ID" "$SECURITY_GROUP_IDS" "$INSTANCE_NAME"
    echo "EC2 instance creation completed."
}

main "$@"

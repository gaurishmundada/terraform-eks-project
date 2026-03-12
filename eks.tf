module "eks" {

  # Import EKS module
  source  = "terraform-aws-modules/eks/aws"
  version = "~> 20.31"

  # Cluster configuration
  cluster_name                   = local.name
  cluster_version                = "1.31"
  cluster_endpoint_public_access = true

  #################################
  # Cluster Addons
  #################################

  cluster_addons = {

    "vpc-cni" = {
      most_recent = true
    }

    "kube-proxy" = {
      most_recent = true
    }

    "coredns" = {
      most_recent = true
    }

  }

  #################################
  # Networking
  #################################

  vpc_id     = module.vpc.vpc_id
  subnet_ids = module.vpc.private_subnets

  #################################
  # Node Group Defaults
  #################################

  eks_managed_node_group_defaults = {
    instance_types                = ["t3.small"]
    attach_primary_security_group = true
  }

  #################################
  # Managed Node Groups
  #################################

  eks_managed_node_groups = {

    tws-cluster-ng = {

      instance_types = ["t3.small"]

      min_size     = 2
      max_size     = 4
      desired_size = 2

      capacity_type = "SPOT"

    }

  }

  #################################
  # Tags
  #################################

  tags = {
    Environment = local.env
    Terraform   = "true"
  }

}
# Project 05: AWS CloudFormation – S3 Infrastructure as Code

## Project Overview

This project demonstrates how to provision, secure, and update AWS infrastructure using **AWS CloudFormation (Infrastructure as Code)**.

An Amazon S3 bucket was created using a YAML template. Security configurations were applied, the CloudFormation stack was updated to enable S3 versioning, and object version recovery was tested.

## Objectives

- Understand Infrastructure as Code (IaC).
- Create AWS resources using CloudFormation YAML templates.
- Configure S3 encryption and public access protection.
- Update an existing CloudFormation stack.
- Enable S3 bucket versioning.
- Test object version recovery.
- Document infrastructure deployment and validation.

## AWS Services Used

| Service | Purpose |
|---|---|
| AWS CloudFormation | Infrastructure provisioning and stack management |
| Amazon S3 | Object storage |
| SSE-S3 | Server-side encryption |
| S3 Versioning | Maintain multiple object versions |

## Architecture

```mermaid
flowchart TD
    A[CloudFormation YAML Template] --> B[AWS CloudFormation]
    B --> C[CloudFormation Stack]
    C --> D[Amazon S3 Bucket]
    D --> E[SSE-S3 Encryption]
    D --> F[Block Public Access]
    D --> G[S3 Versioning Enabled]
    G --> H[Version 1 Object]
    G --> I[Version 2 Object]
    H --> J[Download Previous Version]
```

## Architecture Diagram

![AWS CloudFormation S3 Architecture](./architecture/architecture-diagram.png)

## Implementation Steps

### 1. Create the CloudFormation Template

Created a YAML template named `secure-s3-bucket.yaml` to define the S3 bucket.

### 2. Deploy the CloudFormation Stack

Uploaded the YAML template through the AWS CloudFormation console.

Stack name:

`cloudops-secure-s3-stack`

The stack successfully reached `CREATE_COMPLETE`.

### 3. Create an S3 Bucket

CloudFormation automatically provisioned an S3 bucket using the defined resource:

`AWS::S3::Bucket`

The generated bucket name was retrieved through the CloudFormation Outputs tab.

### 4. Configure Server-Side Encryption

Configured default encryption using:

- Encryption type: SSE-S3
- Encryption algorithm: AES-256
- Bucket Key: Disabled

This ensures that newly uploaded objects are encrypted at rest using S3-managed encryption keys.

### 5. Configure S3 Public Access Protection

Enabled all four Block Public Access settings:

- Block public access granted through new ACLs.
- Block public access granted through any ACLs.
- Block public access granted through new public bucket or access point policies.
- Block public and cross-account access through public bucket or access point policies.

The bucket remained private.

### 6. Update the CloudFormation Stack

Modified the YAML template to enable S3 bucket versioning and apply resource tags.

Updated stack status:

`UPDATE_COMPLETE`

### 7. Enable S3 Versioning

Enabled versioning through CloudFormation.

Versioning allows multiple versions of an object to be retained when the same object key is uploaded again.

### 8. Test Object Versioning

Created a text file named `version-test.txt`.

- Uploaded Version 1.
- Modified the file content.
- Uploaded Version 2 using the same filename.
- Verified that both versions were available in the S3 console.

### 9. Test Previous Version Recovery

Downloaded the older version of `version-test.txt`.

Verified that the downloaded file contained the original Version 1 content.

This demonstrated the ability to retrieve an earlier object version.

## CloudFormation Template

Location: `templates/secure-s3-bucket.yaml`

```yaml
AWSTemplateFormatVersion: '2010-09-09'
Description: Project 05 - Create a secure S3 bucket using AWS CloudFormation

Resources:
  PortfolioS3Bucket:
    Type: AWS::S3::Bucket
    Properties:
      PublicAccessBlockConfiguration:
        BlockPublicAcls: true
        BlockPublicPolicy: true
        IgnorePublicAcls: true
        RestrictPublicBuckets: true
      BucketEncryption:
        ServerSideEncryptionConfiguration:
          - ServerSideEncryptionByDefault:
              SSEAlgorithm: AES256
      VersioningConfiguration:
        Status: Enabled
      Tags:
        - Key: Project
          Value: CloudOps-Portfolio
        - Key: Environment
          Value: Learning

Outputs:
  BucketName:
    Description: Name of the created S3 bucket
    Value: !Ref PortfolioS3Bucket
```

## Screenshots and Evidence

All implementation screenshots are available in the `screenshots/` directory.

### CloudFormation Template and Stack Deployment

![CloudFormation template creation](./screenshots/01-AWS-Cloudformation-Template-creation-panel.JPG)

![Sample CloudFormation template](./screenshots/02-Sample-CloudFormation-template-created-for-S3-Bucket-creation.JPG)

![Template uploaded](./screenshots/03-Stack-Yaml-file-uploaded.JPG)

![Stack creation in progress](./screenshots/04-Stack-creation-Inprogress.JPG)

![Stack creation completed](./screenshots/05-Stack-creation-complete.JPG)

### S3 Bucket Security

![S3 bucket created through CloudFormation](./screenshots/06-S3-bucket-created-through-cloudformation.JPG)

![S3 encryption configuration](./screenshots/07-Bucket-created-with-encryption.JPG)

![S3 public access protection](./screenshots/07-Bucket-created-with-public-access-blocked.JPG)

### CloudFormation Update and Versioning

![CloudFormation versioning template update](./screenshots/08-template-update-s3-versioning-feature.JPG)

![S3 versioning verification](./screenshots/09-s3-versioning.JPG)

![Previous version downloaded and verified](./screenshots/10-old-version-downloaded-verified.JPG)

## Project Results

- Successfully created an S3 bucket using CloudFormation.
- Applied server-side encryption using SSE-S3.
- Blocked public access to the bucket.
- Updated an existing CloudFormation stack.
- Enabled S3 bucket versioning.
- Uploaded multiple versions of an object.
- Downloaded and verified an earlier object version.
- Practiced Infrastructure as Code concepts.

## Skills Demonstrated

- AWS CloudFormation
- Infrastructure as Code (IaC)
- YAML template configuration
- Amazon S3 administration
- AWS security configuration
- S3 versioning and object recovery
- Cloud infrastructure deployment and updates
- AWS Console troubleshooting

## Cost Management

This project uses Amazon S3 and AWS CloudFormation.

S3 storage charges may apply for stored objects and their versions. CloudFormation does not have a separate charge for stack management, but AWS resources created by a stack may incur charges.

For cost control, remove test objects and versions and delete the CloudFormation stack when the project is no longer needed. An S3 bucket must be emptied, including its object versions, before it can be deleted.

## Author

**Sameer Kumar**

IT Support Engineer | Aspiring AWS Cloud Operations Engineer

- [GitHub Portfolio](https://github.com/samkr321/Aws-cloud-portfolio)
- [LinkedIn Profile](https://www.linkedin.com/in/sameer-kumar-67641b380/)

---

*This project is part of my ongoing AWS Cloud portfolio to demonstrate practical cloud infrastructure, security, and operations skills.*


# Cloud Lab 3 Submission — AWS Storage Options

Copy this template to `cc-lab-YOUR_ID/lab3/README.md` in your own repository. Follow [the instructions](lab3-instruction.md). Put your screenshots in `lab3/images/` with the file names below.

- **Student name:** LIM Kity
- **Student ID:** e20221479
- **Learner Lab user name:** Lim Kity
- **Date completed:**

---

## Part 2.1 — Amazon S3

### Bucket list

![S3 bucket list](images/01-s3-bucket-list.png)

### Uploaded files

![Objects in the bucket](images/02-s3-objects.png)

### Static website

![Static website in the browser](images/03-s3-website.png)

---

## Part 2.2 — Amazon EBS

### Volumes page

![Backup Volume in use](images/04-ebs-volumes.png)

### Attached volume (`lsblk`)

![lsblk output](images/05-ebs-lsblk.png)

Which device name did your volume get (`xvdf`, `nvme1n1`, ...)?

### File read on instance-2

![testfile.txt on instance-2](images/06-ebs-second-instance.png)

---

## Part 2.3 — Amazon EFS

### File system and mount targets

![clab-efs and its mount targets](images/07-efs-file-system.png)

### File created on instance-1

![Writing the file on instance-1](images/08-efs-write.png)

### File listed on instance-3

![Reading the file on instance-3](images/09-efs-read.png)

---

## Questions

1. After you turned on static website hosting, the endpoint first answered **403 Forbidden**. Why, and what changed after you added the bucket policy?
   - **Answer:** New S3 buckets are private and block public access, so the website endpoint could not let anyone read the files. The bucket policy allowed everyone to read (`s3:GetObject`) the objects, so the page loaded.
2. `testfile.txt` was still there after you moved **Backup Volume** to `instance-2`. What would have happened to a file saved on `instance-1`'s **root** volume after terminating `instance-1`?
   - **Answer:** The file would be lost. By default the root volume is deleted when you terminate the instance. Backup Volume is a separate EBS volume, so it stayed.
3. Why did you run `mkfs` on `instance-1` but not on `instance-2`?
   - **Answer:** The new volume was empty and had no file system, so `instance-1` had to format it. On `instance-2` the volume already had a file system and our file. Running `mkfs` again would have erased it.
4. Why could `instance-1` and `instance-3` use the EFS file system at the same time, when an EBS volume had to be detached first? Why did they have to be in the subnets of the mount targets?
   - **Answer:** EFS is a network file system (NFS), so many instances can mount it at the same time. A standard EBS volume is a disk that attaches to one instance at a time, so it had to be detached first. Instances reach EFS through a mount target, which is a network endpoint in a subnet. An instance needs a mount target in its own subnet (or Availability Zone) to connect.
5. For each need, choose S3, EBS or EFS and give one reason: (a) a website's images, (b) the disk of a database server, (c) a folder shared by several web servers.
   - **Answer:**
     - (a) **S3**: cheap object storage, and the files can be served straight over the web.
     - (b) **EBS**: a fast block disk with low delay, attached to one server.
     - (c) **EFS**: many instances can read and write the same files at once.

## Problems and how I solved them (optional)

## AI note (optional)

One suggestion an AI tool gave you and how you checked it.

## Clean up

- [x] Instances `instance-1`, `instance-2`, `instance-3` terminated.
- [x] `clab-efs` and **Backup Volume** deleted.
- [x] Security groups `efs-sg` and `ec2instances-sg` deleted.
- [x] S3 bucket emptied and deleted.
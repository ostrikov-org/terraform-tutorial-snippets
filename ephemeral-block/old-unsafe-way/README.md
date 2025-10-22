# Commands

Firstly, initialize the terraform init config

```bash
cp backend-config.template.hcl backend-config.hcl
nano backend-config.hcl # or use your favorite editor
terraform init -backend-config='backend-config.hcl' -reconfigure
```

Then apply. Region is set to `us-east-1`

Optionally you can put it in a var file

```bash
terraform apply -var='region=us-east-1'
```

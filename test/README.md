```bash
packer init ../
packer validate ../
packer build \
  --var 'enable_pyenv=true' \
  --var 'test_pyenv=true' \
  --var-file './secret.pkrvars.hcl' \
  --var-file './test.pkrvars.hcl' \
  ../
```

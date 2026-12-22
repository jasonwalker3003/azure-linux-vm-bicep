// Parameter values for main.bicep. Your IP and SSH key come from environment variables,
// so neither is written into the repo.
using 'main.bicep'

param myIp = readEnvironmentVariable('MYIP')
param sshPublicKey = readEnvironmentVariable('SSH_PUBLIC_KEY')
param vmName = 'vm-bicep-w12'
param week = '12'

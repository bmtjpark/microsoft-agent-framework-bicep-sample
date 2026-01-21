# postprovision.ps1
# Bicep 배포 output에서 모델 배포 이름을 읽어 azd 환경 변수로 설정하고 .env 파일을 갱신합니다.

# Bicep 배포 output 파일 경로 (예시: main.json)
$outputs = Get-Content "../infra/main.json" | ConvertFrom-Json

# output에 modelDeploymentName이 정의되어 있다고 가정
$modelDeploymentName = $outputs.properties.outputs.modelDeploymentName.value

# azd 환경 변수로 설정
azd env set AZURE_MODEL_DEPLOYMENT_NAME $modelDeploymentName

# .env 파일 갱신
azd env get-values > ../src/.env

#!/usr/bin/env bash
TABLE_NAME="${TABLE_NAME:-Todos}"
REGION="${AWS_REGION:-ap-northeast-1}"

# タイムスタンプ（ミリ秒）を作成
NOW=$(($(date +%s) * 1000))
TS_001_1=$((NOW - 10000))
TS_001_2=$((NOW - 9000))
TS_001_3=$((NOW - 8000))
TS_002_1=$((NOW - 7000))
TS_002_2=$((NOW - 6000))
TS_003_1=$((NOW - 5000))
TS_003_2=$((NOW - 4000))
TS_003_3=$((NOW - 3000))
TS_COMPLETED_1=$((NOW - 5000))
TS_COMPLETED_2=$((NOW - 3000))
TS_COMPLETED_3=$((NOW - 1000))

# BatchWrite で一括投入（未完了は pendingAt を設定、完了は completedAt を設定）
REQUEST_JSON=$(cat <<JSON
{
  "$TABLE_NAME": [
    {
      "PutRequest": {
        "Item": {
          "userId": { "S": "001" },
          "createdAt": { "N": "$TS_001_1" },
          "id": { "S": "001" },
          "title": { "S": "プレゼン資料作成" },
          "description": { "S": "来週の営業会議用" },
          "category": { "S": "work" },
          "pendingAt": { "N": "$TS_001_1" }
        }
      }
    },
    {
      "PutRequest": {
        "Item": {
          "userId": { "S": "001" },
          "createdAt": { "N": "$TS_001_2" },
          "id": { "S": "002" },
          "title": { "S": "メール返信" },
          "description": { "S": "クライアントへの返信完了" },
          "category": { "S": "work" },
          "completedAt": { "N": "$TS_COMPLETED_1" }
        }
      }
    },
    {
      "PutRequest": {
        "Item": {
          "userId": { "S": "001" },
          "createdAt": { "N": "$TS_001_3" },
          "id": { "S": "003" },
          "title": { "S": "AWS本を読む" },
          "description": { "S": "認定試験の勉強" },
          "category": { "S": "personal" },
          "pendingAt": { "N": "$TS_001_3" }
        }
      }
    },

    {
      "PutRequest": {
        "Item": {
          "userId": { "S": "002" },
          "createdAt": { "N": "$TS_002_1" },
          "id": { "S": "004" },
          "title": { "S": "コードレビュー" },
          "description": { "S": "新機能のPRレビュー" },
          "category": { "S": "work" },
          "pendingAt": { "N": "$TS_002_1" }
        }
      }
    },
    {
      "PutRequest": {
        "Item": {
          "userId": { "S": "002" },
          "createdAt": { "N": "$TS_002_2" },
          "id": { "S": "005" },
          "title": { "S": "食材購入" },
          "description": { "S": "週末の買い物完了" },
          "category": { "S": "shopping" },
          "completedAt": { "N": "$TS_COMPLETED_2" }
        }
      }
    },

    {
      "PutRequest": {
        "Item": {
          "userId": { "S": "003" },
          "createdAt": { "N": "$TS_003_1" },
          "id": { "S": "006" },
          "title": { "S": "ジムに行く" },
          "description": { "S": "筋トレ" },
          "category": { "S": "personal" },
          "pendingAt": { "N": "$TS_003_1" }
        }
      }
    },
    {
      "PutRequest": {
        "Item": {
          "userId": { "S": "003" },
          "createdAt": { "N": "$TS_003_2" },
          "id": { "S": "007" },
          "title": { "S": "技術書を買う" },
          "description": { "S": "AWS認定試験の本" },
          "category": { "S": "shopping" },
          "pendingAt": { "N": "$TS_003_2" }
        }
      }
    },
    {
      "PutRequest": {
        "Item": {
          "userId": { "S": "003" },
          "createdAt": { "N": "$TS_003_3" },
          "id": { "S": "008" },
          "title": { "S": "会議資料準備" },
          "description": { "S": "明日の会議用資料完成" },
          "category": { "S": "work" },
          "completedAt": { "N": "$TS_COMPLETED_3" }
        }
      }
    }
  ]
}
JSON
)

echo "Writing batch items to table '$TABLE_NAME' in region '$REGION'..."
aws dynamodb batch-write-item --region "$REGION" --request-items "$REQUEST_JSON"
echo "Done."

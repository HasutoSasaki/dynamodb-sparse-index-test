## dynamodb-sparse-index-test

- DynamoDB のスパースインデックスで「未完了タスクのみ」を取得する検証。
- 未完了の間だけ `pendingAt` を持ち、LSI `user-incomplete-lsi` に載せる設計。
- 完了時は `completedAt` を持たせ、未完了 LSI から外れる。

## デプロイ手順

### AWSの認証情報設定（未設定の場合）

aws configure

### CDKのブートストラップ（初回のみ必要）

pnpm cdk bootstrap

### CloudFormationテンプレートの確認

pnpm cdk synth

### デプロイ前の差分確認

pnpm cdk diff

### デプロイ実行

pnpm cdk deploy

### デプロイ後、テーブルが作成されたか確認

aws dynamodb list-tables

## 最小限の使い方

- 前提: `AWS_PROFILE` と `AWS_REGION` を適宜設定。テーブル名は CDK で `Todos` を作成します。

### テストデータ投入（未完了は pendingAt、完了は completedAt）

```bash
export AWS_REGION=ap-northeast-1
./scripts/setup-test-data.sh
```

### Lambda を直接呼び出し（未完了のみ取得）

```bash
aws lambda invoke \
	--function-name todo-function \
	--payload '{"userId": "001"}' \
	--cli-binary-format raw-in-base64-out \
	response.json

cat response.json
```

### 片付け（スタック削除）

```bash
pnpm cdk destroy
# もしくは
aws cloudformation delete-stack --stack-name TodoAppStack --region ap-northeast-1
```

### 補足

- テーブル構成: [lib/TodosTable.ts](lib/TodosTable.ts)（`userId`/`createdAt` + LSI `user-incomplete-lsi`）。
- 取得ロジック: [src/index.ts](src/index.ts)（`IndexName: user-incomplete-lsi` で未完了のみクエリ）。
- データ投入: [scripts/setup-test-data.sh](scripts/setup-test-data.sh)（未完了は `pendingAt`、完了は `completedAt`）。
- 既存テーブルへ LSI 追加は不可のため、変更時はテーブル再作成（置換）か GSI 追加で対応。

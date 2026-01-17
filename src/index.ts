import { DynamoDBClient } from "@aws-sdk/client-dynamodb";
import { DynamoDBDocumentClient, QueryCommand } from "@aws-sdk/lib-dynamodb";

interface Event {
  userId: string;
}

const docClient = DynamoDBDocumentClient.from(new DynamoDBClient({}));
const TABLE = process.env.TABLE_NAME!;

// 直接未完了をクエリ
export const handler = async ({ userId }: Event) => {
  const result = await docClient.send(
    new QueryCommand({
      TableName: TABLE,
      IndexName: "user-incomplete-lsi",
      KeyConditionExpression: "userId = :userId",
      ExpressionAttributeValues: { ":userId": userId },
      ConsistentRead: true,
    }),
  );
  return {
    count: result.Count,
    items: result.Items,
  };
};

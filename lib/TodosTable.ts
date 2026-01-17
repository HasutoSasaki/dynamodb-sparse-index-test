import { Construct } from "constructs";
import * as dynamodb from "aws-cdk-lib/aws-dynamodb";
import { RemovalPolicy } from "aws-cdk-lib";

export class TodosTable extends Construct {
  public readonly todosTable: dynamodb.Table;

  constructor(scope: Construct, id: string) {
    super(scope, id);

    this.todosTable = new dynamodb.Table(this, "TodoTable", {
      tableName: "Todos",
      partitionKey: {
        name: "userId",
        type: dynamodb.AttributeType.STRING,
      },
      sortKey: {
        name: "createdAt",
        type: dynamodb.AttributeType.NUMBER,
      },
      billingMode: dynamodb.BillingMode.PAY_PER_REQUEST,
      removalPolicy: RemovalPolicy.DESTROY,
    });

    this.todosTable.addLocalSecondaryIndex({
      indexName: "user-incomplete-lsi",
      sortKey: {
        name: "pendingAt",
        type: dynamodb.AttributeType.NUMBER,
      },
      projectionType: dynamodb.ProjectionType.ALL,
    });
  }
}

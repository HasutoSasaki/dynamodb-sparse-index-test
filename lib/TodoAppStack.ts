import * as cdk from "aws-cdk-lib";
import { Construct } from "constructs";
import { TodosTable } from "./TodosTable";
import { TodoFunction } from "./TodoFunction";

export class TodoAppStack extends cdk.Stack {
  constructor(scope: Construct, id: string, props: cdk.StackProps) {
    super(scope, id, props);

    const todosTable = new TodosTable(this, "TodoDynamoDb");

    new TodoFunction(this, "TodoFunction", {
      todoTable: todosTable.todosTable,
    });
  }
}

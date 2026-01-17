import {
  Stack,
  StackProps,
  Duration,
  aws_lambda as lambda,
  aws_lambda_nodejs as nodejs,
  aws_dynamodb as dynamodb,
} from "aws-cdk-lib";
import { Construct } from "constructs";
import * as path from "path";

interface TodoLambdaStackProps extends StackProps {
  todoTable: dynamodb.ITable;
}

export class TodoFunction extends Construct {
  public readonly todoFunction: nodejs.NodejsFunction;

  constructor(scope: Construct, id: string, props: TodoLambdaStackProps) {
    super(scope, id);

    this.todoFunction = new nodejs.NodejsFunction(this, "TodoFunction", {
      functionName: "todo-function",
      entry: path.join(__dirname, "../src/index.ts"),
      handler: "handler",
      runtime: lambda.Runtime.NODEJS_24_X,
      timeout: Duration.seconds(10),
      memorySize: 256,
      environment: {
        TABLE_NAME: props.todoTable.tableName,
      },
      bundling: {
        minify: true,
        externalModules: ["@aws-sdk/*"],
      },
    });

    props.todoTable.grantReadData(this.todoFunction);
  }
}

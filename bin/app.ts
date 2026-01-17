import * as cdk from "aws-cdk-lib";
import { TodoAppStack } from "../lib/TodoAppStack";

const app = new cdk.App();

new TodoAppStack(app, `TodoAppStack`, {
  description: `Todo application stack`,
});

app.synth();

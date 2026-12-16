import { beforeEach } from "vitest";
import { clearConfigEnvironment } from "@devopsplaybook.io/common-utils/test-environment";

clearConfigEnvironment();
beforeEach(() => {
  clearConfigEnvironment();
});

import { buildModule } from "@nomicfoundation/hardhat-ignition/modules";

export default buildModule("CounterModule", (m) => {
  const initialIncrement = m.getParameter("initialIncrement", 5n);
  const counter = m.contract("Counter");

  m.call(counter, "incBy", [initialIncrement]);

  return { counter };
});

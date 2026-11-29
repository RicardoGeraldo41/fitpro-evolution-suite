import { describe, it, expect } from "vitest";
import { excedeuLimite, LIMITE_CADASTRO } from "./cadastro.functions";

describe("limite de cadastro", () => {
  it("permite até 5 tentativas por hora", () => {
    expect(LIMITE_CADASTRO).toBe(5);
    expect(excedeuLimite(4)).toBe(false);
    expect(excedeuLimite(5)).toBe(true);
  });
});

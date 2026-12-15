#!/usr/bin/env node
"use strict";

const crypto = require("node:crypto");

function usage() {
  console.log(`Usage:
  node cli.js uppercase <text>
  node cli.js factorial <non-negative-integer>
  node cli.js password <length>

Examples:
  node cli.js uppercase "hello world"
  node cli.js factorial 5
  node cli.js password 16`);
}

function factorial(value) {
  if (!/^\d+$/.test(value)) {
    throw new Error("Factorial requires a non-negative integer.");
  }

  const n = BigInt(value);
  if (n > 5000n) {
    throw new Error("Please enter a number less than or equal to 5000.");
  }

  let result = 1n;
  for (let i = 2n; i <= n; i++) result *= i;
  return result.toString();
}

function randomPassword(length) {
  if (!/^\d+$/.test(length)) {
    throw new Error("Password length must be an integer.");
  }

  const n = Number(length);
  if (!Number.isSafeInteger(n) || n < 8 || n > 128) {
    throw new Error("Password length must be between 8 and 128.");
  }

  const chars =
    "ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789!@#$%^&*()-_=+";
  // Rejection sampling avoids modulo bias.
  const limit = 256 - (256 % chars.length);
  let output = "";

  while (output.length < n) {
    for (const byte of crypto.randomBytes(n * 2)) {
      if (byte < limit) output += chars[byte % chars.length];
      if (output.length === n) break;
    }
  }
  return output;
}

function main(args) {
  const [command, ...values] = args;

  switch (command) {
    case "uppercase":
      if (values.length === 0) throw new Error("Provide text to convert.");
      console.log(values.join(" ").toUpperCase());
      break;
    case "factorial":
      if (values.length !== 1) throw new Error("Provide exactly one number.");
      console.log(factorial(values[0]));
      break;
    case "password":
      if (values.length !== 1) throw new Error("Provide the password length.");
      console.log(randomPassword(values[0]));
      break;
    default:
      usage();
      process.exitCode = 1;
  }
}

try {
  main(process.argv.slice(2));
} catch (error) {
  console.error(`Error: ${error.message}`);
  process.exitCode = 1;
}

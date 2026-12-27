/* _ZN14ScriptCommands11PlayerUnbuy6createEP6Script
 * ScriptCommands::PlayerUnbuy::create(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 1514
 * Address: 0x0060d01c  Size: 0x38
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 1514
 * Status: analysis listing
 */

0060d01c <_ZN14ScriptCommands11PlayerUnbuy6createEP6Script>:
  60d01c:	e59f102c 	ldr	r1, [pc, #44]	; 60d050 <_ZN14ScriptCommands11PlayerUnbuy6createEP6Script+0x34>
  60d020:	e30125b1 	movw	r2, #5553	; 0x15b1
  60d024:	e92d4070 	push	{r4, r5, r6, lr}
  60d028:	e3a03001 	mov	r3, #1	; 0x1
  60d02c:	e1a04000 	mov	r4, r0
  60d030:	e08f1001 	add	r1, pc, r1
  60d034:	e3a00014 	mov	r0, #20	; 0x14
  60d038:	ebf5fc9b 	bl	38c2ac <_Z11CustomAllocjPKcii>
  60d03c:	e1a01004 	mov	r1, r4
  60d040:	e1a05000 	mov	r5, r0
  60d044:	eb000017 	bl	60d0a8 <_ZN14ScriptCommands11PlayerUnbuyC1EP6Script>
  60d048:	e1a00005 	mov	r0, r5
  60d04c:	e8bd8070 	pop	{r4, r5, r6, pc}
  60d050:	007463b4 	.word	0x007463b4

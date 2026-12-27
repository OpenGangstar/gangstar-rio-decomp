/* _ZN14ScriptCommands12PlayerUnlock6createEP6Script
 * ScriptCommands::PlayerUnlock::create(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 15141
 * Address: 0x0060d234  Size: 0x38
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 15141
 * Status: analysis listing
 */

0060d234 <_ZN14ScriptCommands12PlayerUnlock6createEP6Script>:
  60d234:	e59f102c 	ldr	r1, [pc, #44]	; 60d268 <_ZN14ScriptCommands12PlayerUnlock6createEP6Script+0x34>
  60d238:	e30125cb 	movw	r2, #5579	; 0x15cb
  60d23c:	e92d4070 	push	{r4, r5, r6, lr}
  60d240:	e3a03001 	mov	r3, #1	; 0x1
  60d244:	e1a04000 	mov	r4, r0
  60d248:	e08f1001 	add	r1, pc, r1
  60d24c:	e3a00014 	mov	r0, #20	; 0x14
  60d250:	ebf5fc15 	bl	38c2ac <_Z11CustomAllocjPKcii>
  60d254:	e1a01004 	mov	r1, r4
  60d258:	e1a05000 	mov	r5, r0
  60d25c:	eb000017 	bl	60d2c0 <_ZN14ScriptCommands12PlayerUnlockC1EP6Script>
  60d260:	e1a00005 	mov	r0, r5
  60d264:	e8bd8070 	pop	{r4, r5, r6, pc}
  60d268:	0074619c 	.word	0x0074619c

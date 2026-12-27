/* _ZN14ScriptCommands12ScriptUnlock6createEP6Script
 * ScriptCommands::ScriptUnlock::create(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 33957
 * Address: 0x0060e1c0  Size: 0x38
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 33957
 * Status: analysis listing
 */

0060e1c0 <_ZN14ScriptCommands12ScriptUnlock6createEP6Script>:
  60e1c0:	e59f102c 	ldr	r1, [pc, #44]	; 60e1f4 <_ZN14ScriptCommands12ScriptUnlock6createEP6Script+0x34>
  60e1c4:	e30126dd 	movw	r2, #5853	; 0x16dd
  60e1c8:	e92d4070 	push	{r4, r5, r6, lr}
  60e1cc:	e3a03001 	mov	r3, #1	; 0x1
  60e1d0:	e1a04000 	mov	r4, r0
  60e1d4:	e08f1001 	add	r1, pc, r1
  60e1d8:	e3a00014 	mov	r0, #20	; 0x14
  60e1dc:	ebf5f832 	bl	38c2ac <_Z11CustomAllocjPKcii>
  60e1e0:	e1a01004 	mov	r1, r4
  60e1e4:	e1a05000 	mov	r5, r0
  60e1e8:	eb000017 	bl	60e24c <_ZN14ScriptCommands12ScriptUnlockC1EP6Script>
  60e1ec:	e1a00005 	mov	r0, r5
  60e1f0:	e8bd8070 	pop	{r4, r5, r6, pc}
  60e1f4:	00745210 	.word	0x00745210

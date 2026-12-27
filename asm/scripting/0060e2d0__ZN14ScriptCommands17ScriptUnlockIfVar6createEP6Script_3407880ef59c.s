/* _ZN14ScriptCommands17ScriptUnlockIfVar6createEP6Script
 * ScriptCommands::ScriptUnlockIfVar::create(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 964
 * Address: 0x0060e2d0  Size: 0x38
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 964
 * Status: analysis listing
 */

0060e2d0 <_ZN14ScriptCommands17ScriptUnlockIfVar6createEP6Script>:
  60e2d0:	e59f102c 	ldr	r1, [pc, #44]	; 60e304 <_ZN14ScriptCommands17ScriptUnlockIfVar6createEP6Script+0x34>
  60e2d4:	e30126fa 	movw	r2, #5882	; 0x16fa
  60e2d8:	e92d4070 	push	{r4, r5, r6, lr}
  60e2dc:	e3a03001 	mov	r3, #1	; 0x1
  60e2e0:	e1a04000 	mov	r4, r0
  60e2e4:	e08f1001 	add	r1, pc, r1
  60e2e8:	e3a00020 	mov	r0, #32	; 0x20
  60e2ec:	ebf5f7ee 	bl	38c2ac <_Z11CustomAllocjPKcii>
  60e2f0:	e1a01004 	mov	r1, r4
  60e2f4:	e1a05000 	mov	r5, r0
  60e2f8:	eb00001a 	bl	60e368 <_ZN14ScriptCommands17ScriptUnlockIfVarC1EP6Script>
  60e2fc:	e1a00005 	mov	r0, r5
  60e300:	e8bd8070 	pop	{r4, r5, r6, pc}
  60e304:	00745100 	.word	0x00745100

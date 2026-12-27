/* _ZN14ScriptCommands14SystemPushMenu6createEP6Script
 * ScriptCommands::SystemPushMenu::create(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 6954
 * Address: 0x006122d8  Size: 0x38
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 6954
 * Status: analysis listing
 */

006122d8 <_ZN14ScriptCommands14SystemPushMenu6createEP6Script>:
  6122d8:	e59f102c 	ldr	r1, [pc, #44]	; 61230c <_ZN14ScriptCommands14SystemPushMenu6createEP6Script+0x34>
  6122dc:	e3012c24 	movw	r2, #7204	; 0x1c24
  6122e0:	e92d4070 	push	{r4, r5, r6, lr}
  6122e4:	e3a03001 	mov	r3, #1	; 0x1
  6122e8:	e1a04000 	mov	r4, r0
  6122ec:	e08f1001 	add	r1, pc, r1
  6122f0:	e3a00014 	mov	r0, #20	; 0x14
  6122f4:	ebf5e7ec 	bl	38c2ac <_Z11CustomAllocjPKcii>
  6122f8:	e1a01004 	mov	r1, r4
  6122fc:	e1a05000 	mov	r5, r0
  612300:	eb000017 	bl	612364 <_ZN14ScriptCommands14SystemPushMenuC1EP6Script>
  612304:	e1a00005 	mov	r0, r5
  612308:	e8bd8070 	pop	{r4, r5, r6, pc}
  61230c:	007410f8 	.word	0x007410f8

/* _ZN14ScriptCommands15StoryWaitKilled6createEP6Script
 * ScriptCommands::StoryWaitKilled::create(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 25893
 * Address: 0x00610ec4  Size: 0x38
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 25893
 * Status: analysis listing
 */

00610ec4 <_ZN14ScriptCommands15StoryWaitKilled6createEP6Script>:
  610ec4:	e59f102c 	ldr	r1, [pc, #44]	; 610ef8 <_ZN14ScriptCommands15StoryWaitKilled6createEP6Script+0x34>
  610ec8:	e3012a8e 	movw	r2, #6798	; 0x1a8e
  610ecc:	e92d4070 	push	{r4, r5, r6, lr}
  610ed0:	e3a03001 	mov	r3, #1	; 0x1
  610ed4:	e1a04000 	mov	r4, r0
  610ed8:	e08f1001 	add	r1, pc, r1
  610edc:	e3a0004c 	mov	r0, #76	; 0x4c
  610ee0:	ebf5ecf1 	bl	38c2ac <_Z11CustomAllocjPKcii>
  610ee4:	e1a01004 	mov	r1, r4
  610ee8:	e1a05000 	mov	r5, r0
  610eec:	eb000019 	bl	610f58 <_ZN14ScriptCommands15StoryWaitKilledC1EP6Script>
  610ef0:	e1a00005 	mov	r0, r5
  610ef4:	e8bd8070 	pop	{r4, r5, r6, pc}
  610ef8:	0074250c 	.word	0x0074250c

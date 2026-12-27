/* _ZN14ScriptCommands24StorySetWantedLevelRange6createEP6Script
 * ScriptCommands::StorySetWantedLevelRange::create(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 22360
 * Address: 0x0060ed40  Size: 0x64
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 22360
 * Status: analysis listing
 */

0060ed40 <_ZN14ScriptCommands24StorySetWantedLevelRange6createEP6Script>:
  60ed40:	e59f1050 	ldr	r1, [pc, #80]	; 60ed98 <_ZN14ScriptCommands24StorySetWantedLevelRange6createEP6Script+0x58>
  60ed44:	e3012793 	movw	r2, #6035	; 0x1793
  60ed48:	e92d4070 	push	{r4, r5, r6, lr}
  60ed4c:	e08f1001 	add	r1, pc, r1
  60ed50:	e1a05000 	mov	r5, r0
  60ed54:	e3a03001 	mov	r3, #1	; 0x1
  60ed58:	e3a00018 	mov	r0, #24	; 0x18
  60ed5c:	e59f4038 	ldr	r4, [pc, #56]	; 60ed9c <_ZN14ScriptCommands24StorySetWantedLevelRange6createEP6Script+0x5c>
  60ed60:	ebf5f551 	bl	38c2ac <_Z11CustomAllocjPKcii>
  60ed64:	e59f2034 	ldr	r2, [pc, #52]	; 60eda0 <_ZN14ScriptCommands24StorySetWantedLevelRange6createEP6Script+0x60>
  60ed68:	e08f4004 	add	r4, pc, r4
  60ed6c:	e3a01000 	mov	r1, #0	; 0x0
  60ed70:	e7942002 	ldr	r2, [r4, r2]
  60ed74:	e282c040 	add	ip, r2, #64	; 0x40
  60ed78:	e2822008 	add	r2, r2, #8	; 0x8
  60ed7c:	e5805004 	str	r5, [r0, #4]
  60ed80:	e5801014 	str	r1, [r0, #20]
  60ed84:	e580100c 	str	r1, [r0, #12]
  60ed88:	e580c008 	str	ip, [r0, #8]
  60ed8c:	e5801010 	str	r1, [r0, #16]
  60ed90:	e5802000 	str	r2, [r0]
  60ed94:	e8bd8070 	pop	{r4, r5, r6, pc}
  60ed98:	00744698 	.word	0x00744698
  60ed9c:	0087673c 	.word	0x0087673c
  60eda0:	000049d0 	.word	0x000049d0

/* _ZN14ScriptCommands20ActorSearchForWanted6createEP6Script
 * ScriptCommands::ActorSearchForWanted::create(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 32318
 * Address: 0x006015a0  Size: 0x38
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 32318
 * Status: analysis listing
 */

006015a0 <_ZN14ScriptCommands20ActorSearchForWanted6createEP6Script>:
  6015a0:	e59f102c 	ldr	r1, [pc, #44]	; 6015d4 <_ZN14ScriptCommands20ActorSearchForWanted6createEP6Script+0x34>
  6015a4:	e3002856 	movw	r2, #2134	; 0x856
  6015a8:	e92d4070 	push	{r4, r5, r6, lr}
  6015ac:	e3a03001 	mov	r3, #1	; 0x1
  6015b0:	e1a04000 	mov	r4, r0
  6015b4:	e08f1001 	add	r1, pc, r1
  6015b8:	e3a00014 	mov	r0, #20	; 0x14
  6015bc:	ebf62b3a 	bl	38c2ac <_Z11CustomAllocjPKcii>
  6015c0:	e1a01004 	mov	r1, r4
  6015c4:	e1a05000 	mov	r5, r0
  6015c8:	eb00001b 	bl	60163c <_ZN14ScriptCommands20ActorSearchForWantedC1EP6Script>
  6015cc:	e1a00005 	mov	r0, r5
  6015d0:	e8bd8070 	pop	{r4, r5, r6, pc}
  6015d4:	00751e30 	.word	0x00751e30

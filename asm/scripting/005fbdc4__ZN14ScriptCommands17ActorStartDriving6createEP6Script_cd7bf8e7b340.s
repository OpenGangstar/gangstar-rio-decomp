/* _ZN14ScriptCommands17ActorStartDriving6createEP6Script
 * ScriptCommands::ActorStartDriving::create(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 18943
 * Address: 0x005fbdc4  Size: 0x5c
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 18943
 * Status: analysis listing
 */

005fbdc4 <_ZN14ScriptCommands17ActorStartDriving6createEP6Script>:
  5fbdc4:	e59f1048 	ldr	r1, [pc, #72]	; 5fbe14 <_ZN14ScriptCommands17ActorStartDriving6createEP6Script+0x50>
  5fbdc8:	e3a02f9f 	mov	r2, #636	; 0x27c
  5fbdcc:	e92d4070 	push	{r4, r5, r6, lr}
  5fbdd0:	e08f1001 	add	r1, pc, r1
  5fbdd4:	e1a05000 	mov	r5, r0
  5fbdd8:	e3a03001 	mov	r3, #1	; 0x1
  5fbddc:	e3a00010 	mov	r0, #16	; 0x10
  5fbde0:	e59f4030 	ldr	r4, [pc, #48]	; 5fbe18 <_ZN14ScriptCommands17ActorStartDriving6createEP6Script+0x54>
  5fbde4:	ebf64130 	bl	38c2ac <_Z11CustomAllocjPKcii>
  5fbde8:	e59f202c 	ldr	r2, [pc, #44]	; 5fbe1c <_ZN14ScriptCommands17ActorStartDriving6createEP6Script+0x58>
  5fbdec:	e08f4004 	add	r4, pc, r4
  5fbdf0:	e3a01000 	mov	r1, #0	; 0x0
  5fbdf4:	e7942002 	ldr	r2, [r4, r2]
  5fbdf8:	e580100c 	str	r1, [r0, #12]
  5fbdfc:	e2821040 	add	r1, r2, #64	; 0x40
  5fbe00:	e5805004 	str	r5, [r0, #4]
  5fbe04:	e2822008 	add	r2, r2, #8	; 0x8
  5fbe08:	e5801008 	str	r1, [r0, #8]
  5fbe0c:	e5802000 	str	r2, [r0]
  5fbe10:	e8bd8070 	pop	{r4, r5, r6, pc}
  5fbe14:	00757614 	.word	0x00757614
  5fbe18:	008896b8 	.word	0x008896b8
  5fbe1c:	000007a8 	.word	0x000007a8

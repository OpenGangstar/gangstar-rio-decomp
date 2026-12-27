/* _ZN14ScriptCommands14ActorTakeCover6createEP6Script
 * ScriptCommands::ActorTakeCover::create(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 23643
 * Address: 0x00602138  Size: 0x60
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 23643
 * Status: analysis listing
 */

00602138 <_ZN14ScriptCommands14ActorTakeCover6createEP6Script>:
  602138:	e59f104c 	ldr	r1, [pc, #76]	; 60218c <_ZN14ScriptCommands14ActorTakeCover6createEP6Script+0x54>
  60213c:	e300292b 	movw	r2, #2347	; 0x92b
  602140:	e92d4070 	push	{r4, r5, r6, lr}
  602144:	e08f1001 	add	r1, pc, r1
  602148:	e1a05000 	mov	r5, r0
  60214c:	e3a03001 	mov	r3, #1	; 0x1
  602150:	e3a00014 	mov	r0, #20	; 0x14
  602154:	e59f4034 	ldr	r4, [pc, #52]	; 602190 <_ZN14ScriptCommands14ActorTakeCover6createEP6Script+0x58>
  602158:	ebf62853 	bl	38c2ac <_Z11CustomAllocjPKcii>
  60215c:	e59f2030 	ldr	r2, [pc, #48]	; 602194 <_ZN14ScriptCommands14ActorTakeCover6createEP6Script+0x5c>
  602160:	e08f4004 	add	r4, pc, r4
  602164:	e3a01000 	mov	r1, #0	; 0x0
  602168:	e7942002 	ldr	r2, [r4, r2]
  60216c:	e5c01010 	strb	r1, [r0, #16]
  602170:	e580100c 	str	r1, [r0, #12]
  602174:	e2821040 	add	r1, r2, #64	; 0x40
  602178:	e5805004 	str	r5, [r0, #4]
  60217c:	e2822008 	add	r2, r2, #8	; 0x8
  602180:	e5801008 	str	r1, [r0, #8]
  602184:	e5802000 	str	r2, [r0]
  602188:	e8bd8070 	pop	{r4, r5, r6, pc}
  60218c:	007512a0 	.word	0x007512a0
  602190:	00883344 	.word	0x00883344
  602194:	00001448 	.word	0x00001448

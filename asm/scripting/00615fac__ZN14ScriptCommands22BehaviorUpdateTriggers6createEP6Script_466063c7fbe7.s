/* _ZN14ScriptCommands22BehaviorUpdateTriggers6createEP6Script
 * ScriptCommands::BehaviorUpdateTriggers::create(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 12889
 * Address: 0x00615fac  Size: 0x60
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 12889
 * Status: analysis listing
 */

00615fac <_ZN14ScriptCommands22BehaviorUpdateTriggers6createEP6Script>:
  615fac:	e59f104c 	ldr	r1, [pc, #76]	; 616000 <_ZN14ScriptCommands22BehaviorUpdateTriggers6createEP6Script+0x54>
  615fb0:	e3022158 	movw	r2, #8536	; 0x2158
  615fb4:	e92d4070 	push	{r4, r5, r6, lr}
  615fb8:	e08f1001 	add	r1, pc, r1
  615fbc:	e1a05000 	mov	r5, r0
  615fc0:	e3a03001 	mov	r3, #1	; 0x1
  615fc4:	e3a00014 	mov	r0, #20	; 0x14
  615fc8:	e59f4034 	ldr	r4, [pc, #52]	; 616004 <_ZN14ScriptCommands22BehaviorUpdateTriggers6createEP6Script+0x58>
  615fcc:	ebf5d8b6 	bl	38c2ac <_Z11CustomAllocjPKcii>
  615fd0:	e59f2030 	ldr	r2, [pc, #48]	; 616008 <_ZN14ScriptCommands22BehaviorUpdateTriggers6createEP6Script+0x5c>
  615fd4:	e08f4004 	add	r4, pc, r4
  615fd8:	e3a01000 	mov	r1, #0	; 0x0
  615fdc:	e7942002 	ldr	r2, [r4, r2]
  615fe0:	e5801010 	str	r1, [r0, #16]
  615fe4:	e580100c 	str	r1, [r0, #12]
  615fe8:	e2821040 	add	r1, r2, #64	; 0x40
  615fec:	e5805004 	str	r5, [r0, #4]
  615ff0:	e2822008 	add	r2, r2, #8	; 0x8
  615ff4:	e5801008 	str	r1, [r0, #8]
  615ff8:	e5802000 	str	r2, [r0]
  615ffc:	e8bd8070 	pop	{r4, r5, r6, pc}
  616000:	0073d42c 	.word	0x0073d42c
  616004:	0086f4d0 	.word	0x0086f4d0
  616008:	00001be8 	.word	0x00001be8

/* _ZN14ScriptCommands15ControlsSetLock6createEP6Script
 * ScriptCommands::ControlsSetLock::create(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 10925
 * Address: 0x00604784  Size: 0x60
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 10925
 * Status: analysis listing
 */

00604784 <_ZN14ScriptCommands15ControlsSetLock6createEP6Script>:
  604784:	e59f104c 	ldr	r1, [pc, #76]	; 6047d8 <_ZN14ScriptCommands15ControlsSetLock6createEP6Script+0x54>
  604788:	e3002bda 	movw	r2, #3034	; 0xbda
  60478c:	e92d4070 	push	{r4, r5, r6, lr}
  604790:	e08f1001 	add	r1, pc, r1
  604794:	e1a05000 	mov	r5, r0
  604798:	e3a03001 	mov	r3, #1	; 0x1
  60479c:	e3a00014 	mov	r0, #20	; 0x14
  6047a0:	e59f4034 	ldr	r4, [pc, #52]	; 6047dc <_ZN14ScriptCommands15ControlsSetLock6createEP6Script+0x58>
  6047a4:	ebf61ec0 	bl	38c2ac <_Z11CustomAllocjPKcii>
  6047a8:	e59f2030 	ldr	r2, [pc, #48]	; 6047e0 <_ZN14ScriptCommands15ControlsSetLock6createEP6Script+0x5c>
  6047ac:	e08f4004 	add	r4, pc, r4
  6047b0:	e3a01000 	mov	r1, #0	; 0x0
  6047b4:	e7942002 	ldr	r2, [r4, r2]
  6047b8:	e5c01010 	strb	r1, [r0, #16]
  6047bc:	e580100c 	str	r1, [r0, #12]
  6047c0:	e2821040 	add	r1, r2, #64	; 0x40
  6047c4:	e5805004 	str	r5, [r0, #4]
  6047c8:	e2822008 	add	r2, r2, #8	; 0x8
  6047cc:	e5801008 	str	r1, [r0, #8]
  6047d0:	e5802000 	str	r2, [r0]
  6047d4:	e8bd8070 	pop	{r4, r5, r6, pc}
  6047d8:	0074ec54 	.word	0x0074ec54
  6047dc:	00880cf8 	.word	0x00880cf8
  6047e0:	00004048 	.word	0x00004048

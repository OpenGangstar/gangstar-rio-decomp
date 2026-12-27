/* _ZN14ScriptCommands9TimeSleep6createEP6Script
 * ScriptCommands::TimeSleep::create(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 2960
 * Address: 0x00614878  Size: 0x5c
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 2960
 * Status: analysis listing
 */

00614878 <_ZN14ScriptCommands9TimeSleep6createEP6Script>:
  614878:	e59f1048 	ldr	r1, [pc, #72]	; 6148c8 <_ZN14ScriptCommands9TimeSleep6createEP6Script+0x50>
  61487c:	e3012efd 	movw	r2, #7933	; 0x1efd
  614880:	e92d4070 	push	{r4, r5, r6, lr}
  614884:	e08f1001 	add	r1, pc, r1
  614888:	e1a05000 	mov	r5, r0
  61488c:	e3a03001 	mov	r3, #1	; 0x1
  614890:	e3a00010 	mov	r0, #16	; 0x10
  614894:	e59f4030 	ldr	r4, [pc, #48]	; 6148cc <_ZN14ScriptCommands9TimeSleep6createEP6Script+0x54>
  614898:	ebf5de83 	bl	38c2ac <_Z11CustomAllocjPKcii>
  61489c:	e59f202c 	ldr	r2, [pc, #44]	; 6148d0 <_ZN14ScriptCommands9TimeSleep6createEP6Script+0x58>
  6148a0:	e08f4004 	add	r4, pc, r4
  6148a4:	e3a01000 	mov	r1, #0	; 0x0
  6148a8:	e7942002 	ldr	r2, [r4, r2]
  6148ac:	e580100c 	str	r1, [r0, #12]
  6148b0:	e2821040 	add	r1, r2, #64	; 0x40
  6148b4:	e5805004 	str	r5, [r0, #4]
  6148b8:	e2822008 	add	r2, r2, #8	; 0x8
  6148bc:	e5801008 	str	r1, [r0, #8]
  6148c0:	e5802000 	str	r2, [r0]
  6148c4:	e8bd8070 	pop	{r4, r5, r6, pc}
  6148c8:	0073eb60 	.word	0x0073eb60
  6148cc:	00870c04 	.word	0x00870c04
  6148d0:	00002ed0 	.word	0x00002ed0

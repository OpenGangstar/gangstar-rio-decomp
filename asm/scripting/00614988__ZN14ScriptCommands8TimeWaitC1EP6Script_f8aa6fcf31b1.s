/* _ZN14ScriptCommands8TimeWaitC1EP6Script
 * ScriptCommands::TimeWait::TimeWait(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 15882
 * Address: 0x00614988  Size: 0x4c
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 15882
 * Status: analysis listing
 */

00614988 <_ZN14ScriptCommands8TimeWaitC1EP6Script>:
  614988:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
  61498c:	e59f4038 	ldr	r4, [pc, #56]	; 6149cc <_ZN14ScriptCommands8TimeWaitC1EP6Script+0x44>
  614990:	e59fc038 	ldr	ip, [pc, #56]	; 6149d0 <_ZN14ScriptCommands8TimeWaitC1EP6Script+0x48>
  614994:	e3a02000 	mov	r2, #0	; 0x0
  614998:	e08f4004 	add	r4, pc, r4
  61499c:	e5801004 	str	r1, [r0, #4]
  6149a0:	e5c02018 	strb	r2, [r0, #24]
  6149a4:	e794c00c 	ldr	ip, [r4, ip]
  6149a8:	e580200c 	str	r2, [r0, #12]
  6149ac:	e28c1040 	add	r1, ip, #64	; 0x40
  6149b0:	e5802010 	str	r2, [r0, #16]
  6149b4:	e28cc008 	add	ip, ip, #8	; 0x8
  6149b8:	e5801008 	str	r1, [r0, #8]
  6149bc:	e580c000 	str	ip, [r0]
  6149c0:	e5802014 	str	r2, [r0, #20]
  6149c4:	e8bd0010 	pop	{r4}
  6149c8:	e12fff1e 	bx	lr
  6149cc:	00870b0c 	.word	0x00870b0c
  6149d0:	00003708 	.word	0x00003708

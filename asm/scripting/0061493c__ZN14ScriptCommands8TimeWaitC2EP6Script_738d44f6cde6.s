/* _ZN14ScriptCommands8TimeWaitC2EP6Script
 * ScriptCommands::TimeWait::TimeWait(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 2903
 * Address: 0x0061493c  Size: 0x4c
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 2903
 * Status: analysis listing
 */

0061493c <_ZN14ScriptCommands8TimeWaitC2EP6Script>:
  61493c:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
  614940:	e59f4038 	ldr	r4, [pc, #56]	; 614980 <_ZN14ScriptCommands8TimeWaitC2EP6Script+0x44>
  614944:	e59fc038 	ldr	ip, [pc, #56]	; 614984 <_ZN14ScriptCommands8TimeWaitC2EP6Script+0x48>
  614948:	e3a02000 	mov	r2, #0	; 0x0
  61494c:	e08f4004 	add	r4, pc, r4
  614950:	e5801004 	str	r1, [r0, #4]
  614954:	e5c02018 	strb	r2, [r0, #24]
  614958:	e794c00c 	ldr	ip, [r4, ip]
  61495c:	e580200c 	str	r2, [r0, #12]
  614960:	e28c1040 	add	r1, ip, #64	; 0x40
  614964:	e5802010 	str	r2, [r0, #16]
  614968:	e28cc008 	add	ip, ip, #8	; 0x8
  61496c:	e5801008 	str	r1, [r0, #8]
  614970:	e580c000 	str	ip, [r0]
  614974:	e5802014 	str	r2, [r0, #20]
  614978:	e8bd0010 	pop	{r4}
  61497c:	e12fff1e 	bx	lr
  614980:	00870b58 	.word	0x00870b58
  614984:	00003708 	.word	0x00003708

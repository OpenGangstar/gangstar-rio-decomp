/* _ZN14ScriptCommands18SystemRepeatRandomC2EP6Script
 * ScriptCommands::SystemRepeatRandom::SystemRepeatRandom(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 24626
 * Address: 0x00612b60  Size: 0x4c
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 24626
 * Status: analysis listing
 */

00612b60 <_ZN14ScriptCommands18SystemRepeatRandomC2EP6Script>:
  612b60:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
  612b64:	e59f4038 	ldr	r4, [pc, #56]	; 612ba4 <_ZN14ScriptCommands18SystemRepeatRandomC2EP6Script+0x44>
  612b68:	e59fc038 	ldr	ip, [pc, #56]	; 612ba8 <_ZN14ScriptCommands18SystemRepeatRandomC2EP6Script+0x48>
  612b6c:	e3a02000 	mov	r2, #0	; 0x0
  612b70:	e08f4004 	add	r4, pc, r4
  612b74:	e5801004 	str	r1, [r0, #4]
  612b78:	e5802018 	str	r2, [r0, #24]
  612b7c:	e794c00c 	ldr	ip, [r4, ip]
  612b80:	e580200c 	str	r2, [r0, #12]
  612b84:	e28c1040 	add	r1, ip, #64	; 0x40
  612b88:	e5802010 	str	r2, [r0, #16]
  612b8c:	e28cc008 	add	ip, ip, #8	; 0x8
  612b90:	e5801008 	str	r1, [r0, #8]
  612b94:	e580c000 	str	ip, [r0]
  612b98:	e5802014 	str	r2, [r0, #20]
  612b9c:	e8bd0010 	pop	{r4}
  612ba0:	e12fff1e 	bx	lr
  612ba4:	00872934 	.word	0x00872934
  612ba8:	00003454 	.word	0x00003454

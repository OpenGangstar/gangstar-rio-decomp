/* _ZN14ScriptCommands21GhettoBlasterLockTuneC1EP6Script
 * ScriptCommands::GhettoBlasterLockTune::GhettoBlasterLockTune(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 35651
 * Address: 0x00614b3c  Size: 0x58
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 35651
 * Status: analysis listing
 */

00614b3c <_ZN14ScriptCommands21GhettoBlasterLockTuneC1EP6Script>:
  614b3c:	e59f2044 	ldr	r2, [pc, #68]	; 614b88 <_ZN14ScriptCommands21GhettoBlasterLockTuneC1EP6Script+0x4c>
  614b40:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
  614b44:	e59fc040 	ldr	ip, [pc, #64]	; 614b8c <_ZN14ScriptCommands21GhettoBlasterLockTuneC1EP6Script+0x50>
  614b48:	e59f4040 	ldr	r4, [pc, #64]	; 614b90 <_ZN14ScriptCommands21GhettoBlasterLockTuneC1EP6Script+0x54>
  614b4c:	e08f2002 	add	r2, pc, r2
  614b50:	e5801004 	str	r1, [r0, #4]
  614b54:	e792c00c 	ldr	ip, [r2, ip]
  614b58:	e7924004 	ldr	r4, [r2, r4]
  614b5c:	e3a02000 	mov	r2, #0	; 0x0
  614b60:	e580200c 	str	r2, [r0, #12]
  614b64:	e28c2040 	add	r2, ip, #64	; 0x40
  614b68:	e284400c 	add	r4, r4, #12	; 0xc
  614b6c:	e28cc008 	add	ip, ip, #8	; 0x8
  614b70:	e5804014 	str	r4, [r0, #20]
  614b74:	e5802008 	str	r2, [r0, #8]
  614b78:	e580c000 	str	ip, [r0]
  614b7c:	e5804010 	str	r4, [r0, #16]
  614b80:	e8bd0010 	pop	{r4}
  614b84:	e12fff1e 	bx	lr
  614b88:	00870958 	.word	0x00870958
  614b8c:	00000ec8 	.word	0x00000ec8
  614b90:	000041b8 	.word	0x000041b8

/* _ZN14ScriptCommands21GhettoBlasterLockTuneC2EP6Script
 * ScriptCommands::GhettoBlasterLockTune::GhettoBlasterLockTune(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 10687
 * Address: 0x00614ae4  Size: 0x58
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 10687
 * Status: analysis listing
 */

00614ae4 <_ZN14ScriptCommands21GhettoBlasterLockTuneC2EP6Script>:
  614ae4:	e59f2044 	ldr	r2, [pc, #68]	; 614b30 <_ZN14ScriptCommands21GhettoBlasterLockTuneC2EP6Script+0x4c>
  614ae8:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
  614aec:	e59fc040 	ldr	ip, [pc, #64]	; 614b34 <_ZN14ScriptCommands21GhettoBlasterLockTuneC2EP6Script+0x50>
  614af0:	e59f4040 	ldr	r4, [pc, #64]	; 614b38 <_ZN14ScriptCommands21GhettoBlasterLockTuneC2EP6Script+0x54>
  614af4:	e08f2002 	add	r2, pc, r2
  614af8:	e5801004 	str	r1, [r0, #4]
  614afc:	e792c00c 	ldr	ip, [r2, ip]
  614b00:	e7924004 	ldr	r4, [r2, r4]
  614b04:	e3a02000 	mov	r2, #0	; 0x0
  614b08:	e580200c 	str	r2, [r0, #12]
  614b0c:	e28c2040 	add	r2, ip, #64	; 0x40
  614b10:	e284400c 	add	r4, r4, #12	; 0xc
  614b14:	e28cc008 	add	ip, ip, #8	; 0x8
  614b18:	e5804014 	str	r4, [r0, #20]
  614b1c:	e5802008 	str	r2, [r0, #8]
  614b20:	e580c000 	str	ip, [r0]
  614b24:	e5804010 	str	r4, [r0, #16]
  614b28:	e8bd0010 	pop	{r4}
  614b2c:	e12fff1e 	bx	lr
  614b30:	008709b0 	.word	0x008709b0
  614b34:	00000ec8 	.word	0x00000ec8
  614b38:	000041b8 	.word	0x000041b8

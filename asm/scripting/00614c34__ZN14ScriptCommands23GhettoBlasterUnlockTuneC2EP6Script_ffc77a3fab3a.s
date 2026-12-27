/* _ZN14ScriptCommands23GhettoBlasterUnlockTuneC2EP6Script
 * ScriptCommands::GhettoBlasterUnlockTune::GhettoBlasterUnlockTune(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 16580
 * Address: 0x00614c34  Size: 0x54
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 16580
 * Status: analysis listing
 */

00614c34 <_ZN14ScriptCommands23GhettoBlasterUnlockTuneC2EP6Script>:
  614c34:	e59f2040 	ldr	r2, [pc, #64]	; 614c7c <_ZN14ScriptCommands23GhettoBlasterUnlockTuneC2EP6Script+0x48>
  614c38:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
  614c3c:	e59fc03c 	ldr	ip, [pc, #60]	; 614c80 <_ZN14ScriptCommands23GhettoBlasterUnlockTuneC2EP6Script+0x4c>
  614c40:	e59f403c 	ldr	r4, [pc, #60]	; 614c84 <_ZN14ScriptCommands23GhettoBlasterUnlockTuneC2EP6Script+0x50>
  614c44:	e08f2002 	add	r2, pc, r2
  614c48:	e5801004 	str	r1, [r0, #4]
  614c4c:	e792c00c 	ldr	ip, [r2, ip]
  614c50:	e7924004 	ldr	r4, [r2, r4]
  614c54:	e3a02000 	mov	r2, #0	; 0x0
  614c58:	e580200c 	str	r2, [r0, #12]
  614c5c:	e28c2040 	add	r2, ip, #64	; 0x40
  614c60:	e284400c 	add	r4, r4, #12	; 0xc
  614c64:	e28cc008 	add	ip, ip, #8	; 0x8
  614c68:	e5804010 	str	r4, [r0, #16]
  614c6c:	e5802008 	str	r2, [r0, #8]
  614c70:	e580c000 	str	ip, [r0]
  614c74:	e8bd0010 	pop	{r4}
  614c78:	e12fff1e 	bx	lr
  614c7c:	00870860 	.word	0x00870860
  614c80:	00001040 	.word	0x00001040
  614c84:	000041b8 	.word	0x000041b8

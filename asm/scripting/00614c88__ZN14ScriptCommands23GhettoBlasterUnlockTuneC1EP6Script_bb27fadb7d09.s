/* _ZN14ScriptCommands23GhettoBlasterUnlockTuneC1EP6Script
 * ScriptCommands::GhettoBlasterUnlockTune::GhettoBlasterUnlockTune(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 95
 * Address: 0x00614c88  Size: 0x54
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 95
 * Status: analysis listing
 */

00614c88 <_ZN14ScriptCommands23GhettoBlasterUnlockTuneC1EP6Script>:
  614c88:	e59f2040 	ldr	r2, [pc, #64]	; 614cd0 <_ZN14ScriptCommands23GhettoBlasterUnlockTuneC1EP6Script+0x48>
  614c8c:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
  614c90:	e59fc03c 	ldr	ip, [pc, #60]	; 614cd4 <_ZN14ScriptCommands23GhettoBlasterUnlockTuneC1EP6Script+0x4c>
  614c94:	e59f403c 	ldr	r4, [pc, #60]	; 614cd8 <_ZN14ScriptCommands23GhettoBlasterUnlockTuneC1EP6Script+0x50>
  614c98:	e08f2002 	add	r2, pc, r2
  614c9c:	e5801004 	str	r1, [r0, #4]
  614ca0:	e792c00c 	ldr	ip, [r2, ip]
  614ca4:	e7924004 	ldr	r4, [r2, r4]
  614ca8:	e3a02000 	mov	r2, #0	; 0x0
  614cac:	e580200c 	str	r2, [r0, #12]
  614cb0:	e28c2040 	add	r2, ip, #64	; 0x40
  614cb4:	e284400c 	add	r4, r4, #12	; 0xc
  614cb8:	e28cc008 	add	ip, ip, #8	; 0x8
  614cbc:	e5804010 	str	r4, [r0, #16]
  614cc0:	e5802008 	str	r2, [r0, #8]
  614cc4:	e580c000 	str	ip, [r0]
  614cc8:	e8bd0010 	pop	{r4}
  614ccc:	e12fff1e 	bx	lr
  614cd0:	0087080c 	.word	0x0087080c
  614cd4:	00001040 	.word	0x00001040
  614cd8:	000041b8 	.word	0x000041b8

/* _ZN14ScriptCommands13SystemPlaySfxC1EP6Script
 * ScriptCommands::SystemPlaySfx::SystemPlaySfx(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 18736
 * Address: 0x00612200  Size: 0x54
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 18736
 * Status: analysis listing
 */

00612200 <_ZN14ScriptCommands13SystemPlaySfxC1EP6Script>:
  612200:	e59f2040 	ldr	r2, [pc, #64]	; 612248 <_ZN14ScriptCommands13SystemPlaySfxC1EP6Script+0x48>
  612204:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
  612208:	e59fc03c 	ldr	ip, [pc, #60]	; 61224c <_ZN14ScriptCommands13SystemPlaySfxC1EP6Script+0x4c>
  61220c:	e59f403c 	ldr	r4, [pc, #60]	; 612250 <_ZN14ScriptCommands13SystemPlaySfxC1EP6Script+0x50>
  612210:	e08f2002 	add	r2, pc, r2
  612214:	e5801004 	str	r1, [r0, #4]
  612218:	e792c00c 	ldr	ip, [r2, ip]
  61221c:	e7924004 	ldr	r4, [r2, r4]
  612220:	e3a02000 	mov	r2, #0	; 0x0
  612224:	e580200c 	str	r2, [r0, #12]
  612228:	e28c2040 	add	r2, ip, #64	; 0x40
  61222c:	e284400c 	add	r4, r4, #12	; 0xc
  612230:	e28cc008 	add	ip, ip, #8	; 0x8
  612234:	e5804010 	str	r4, [r0, #16]
  612238:	e5802008 	str	r2, [r0, #8]
  61223c:	e580c000 	str	ip, [r0]
  612240:	e8bd0010 	pop	{r4}
  612244:	e12fff1e 	bx	lr
  612248:	00873294 	.word	0x00873294
  61224c:	000005b4 	.word	0x000005b4
  612250:	000041b8 	.word	0x000041b8

/* _ZN14ScriptCommands13SystemPlaySfxC2EP6Script
 * ScriptCommands::SystemPlaySfx::SystemPlaySfx(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 12809
 * Address: 0x006121ac  Size: 0x54
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 12809
 * Status: analysis listing
 */

006121ac <_ZN14ScriptCommands13SystemPlaySfxC2EP6Script>:
  6121ac:	e59f2040 	ldr	r2, [pc, #64]	; 6121f4 <_ZN14ScriptCommands13SystemPlaySfxC2EP6Script+0x48>
  6121b0:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
  6121b4:	e59fc03c 	ldr	ip, [pc, #60]	; 6121f8 <_ZN14ScriptCommands13SystemPlaySfxC2EP6Script+0x4c>
  6121b8:	e59f403c 	ldr	r4, [pc, #60]	; 6121fc <_ZN14ScriptCommands13SystemPlaySfxC2EP6Script+0x50>
  6121bc:	e08f2002 	add	r2, pc, r2
  6121c0:	e5801004 	str	r1, [r0, #4]
  6121c4:	e792c00c 	ldr	ip, [r2, ip]
  6121c8:	e7924004 	ldr	r4, [r2, r4]
  6121cc:	e3a02000 	mov	r2, #0	; 0x0
  6121d0:	e580200c 	str	r2, [r0, #12]
  6121d4:	e28c2040 	add	r2, ip, #64	; 0x40
  6121d8:	e284400c 	add	r4, r4, #12	; 0xc
  6121dc:	e28cc008 	add	ip, ip, #8	; 0x8
  6121e0:	e5804010 	str	r4, [r0, #16]
  6121e4:	e5802008 	str	r2, [r0, #8]
  6121e8:	e580c000 	str	ip, [r0]
  6121ec:	e8bd0010 	pop	{r4}
  6121f0:	e12fff1e 	bx	lr
  6121f4:	008732e8 	.word	0x008732e8
  6121f8:	000005b4 	.word	0x000005b4
  6121fc:	000041b8 	.word	0x000041b8

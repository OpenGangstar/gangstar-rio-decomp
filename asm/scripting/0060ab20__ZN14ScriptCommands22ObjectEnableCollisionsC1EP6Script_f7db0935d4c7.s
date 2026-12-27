/* _ZN14ScriptCommands22ObjectEnableCollisionsC1EP6Script
 * ScriptCommands::ObjectEnableCollisions::ObjectEnableCollisions(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 16632
 * Address: 0x0060ab20  Size: 0x54
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 16632
 * Status: analysis listing
 */

0060ab20 <_ZN14ScriptCommands22ObjectEnableCollisionsC1EP6Script>:
  60ab20:	e59f2040 	ldr	r2, [pc, #64]	; 60ab68 <_ZN14ScriptCommands22ObjectEnableCollisionsC1EP6Script+0x48>
  60ab24:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
  60ab28:	e59fc03c 	ldr	ip, [pc, #60]	; 60ab6c <_ZN14ScriptCommands22ObjectEnableCollisionsC1EP6Script+0x4c>
  60ab2c:	e59f403c 	ldr	r4, [pc, #60]	; 60ab70 <_ZN14ScriptCommands22ObjectEnableCollisionsC1EP6Script+0x50>
  60ab30:	e08f2002 	add	r2, pc, r2
  60ab34:	e5801004 	str	r1, [r0, #4]
  60ab38:	e792c00c 	ldr	ip, [r2, ip]
  60ab3c:	e7924004 	ldr	r4, [r2, r4]
  60ab40:	e3a02000 	mov	r2, #0	; 0x0
  60ab44:	e580200c 	str	r2, [r0, #12]
  60ab48:	e28c2040 	add	r2, ip, #64	; 0x40
  60ab4c:	e284400c 	add	r4, r4, #12	; 0xc
  60ab50:	e28cc008 	add	ip, ip, #8	; 0x8
  60ab54:	e5804010 	str	r4, [r0, #16]
  60ab58:	e5802008 	str	r2, [r0, #8]
  60ab5c:	e580c000 	str	ip, [r0]
  60ab60:	e8bd0010 	pop	{r4}
  60ab64:	e12fff1e 	bx	lr
  60ab68:	0087a974 	.word	0x0087a974
  60ab6c:	0000172c 	.word	0x0000172c
  60ab70:	000041b8 	.word	0x000041b8

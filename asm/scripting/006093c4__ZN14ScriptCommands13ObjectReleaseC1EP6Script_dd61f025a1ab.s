/* _ZN14ScriptCommands13ObjectReleaseC1EP6Script
 * ScriptCommands::ObjectRelease::ObjectRelease(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 21572
 * Address: 0x006093c4  Size: 0x54
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 21572
 * Status: analysis listing
 */

006093c4 <_ZN14ScriptCommands13ObjectReleaseC1EP6Script>:
  6093c4:	e59f2040 	ldr	r2, [pc, #64]	; 60940c <_ZN14ScriptCommands13ObjectReleaseC1EP6Script+0x48>
  6093c8:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
  6093cc:	e59fc03c 	ldr	ip, [pc, #60]	; 609410 <_ZN14ScriptCommands13ObjectReleaseC1EP6Script+0x4c>
  6093d0:	e59f403c 	ldr	r4, [pc, #60]	; 609414 <_ZN14ScriptCommands13ObjectReleaseC1EP6Script+0x50>
  6093d4:	e08f2002 	add	r2, pc, r2
  6093d8:	e5801004 	str	r1, [r0, #4]
  6093dc:	e792c00c 	ldr	ip, [r2, ip]
  6093e0:	e7924004 	ldr	r4, [r2, r4]
  6093e4:	e3a02000 	mov	r2, #0	; 0x0
  6093e8:	e580200c 	str	r2, [r0, #12]
  6093ec:	e28c2040 	add	r2, ip, #64	; 0x40
  6093f0:	e284400c 	add	r4, r4, #12	; 0xc
  6093f4:	e28cc008 	add	ip, ip, #8	; 0x8
  6093f8:	e5804010 	str	r4, [r0, #16]
  6093fc:	e5802008 	str	r2, [r0, #8]
  609400:	e580c000 	str	ip, [r0]
  609404:	e8bd0010 	pop	{r4}
  609408:	e12fff1e 	bx	lr
  60940c:	0087c0d0 	.word	0x0087c0d0
  609410:	00001ef4 	.word	0x00001ef4
  609414:	000041b8 	.word	0x000041b8

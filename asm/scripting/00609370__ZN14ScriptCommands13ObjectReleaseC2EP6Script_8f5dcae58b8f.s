/* _ZN14ScriptCommands13ObjectReleaseC2EP6Script
 * ScriptCommands::ObjectRelease::ObjectRelease(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 29397
 * Address: 0x00609370  Size: 0x54
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 29397
 * Status: analysis listing
 */

00609370 <_ZN14ScriptCommands13ObjectReleaseC2EP6Script>:
  609370:	e59f2040 	ldr	r2, [pc, #64]	; 6093b8 <_ZN14ScriptCommands13ObjectReleaseC2EP6Script+0x48>
  609374:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
  609378:	e59fc03c 	ldr	ip, [pc, #60]	; 6093bc <_ZN14ScriptCommands13ObjectReleaseC2EP6Script+0x4c>
  60937c:	e59f403c 	ldr	r4, [pc, #60]	; 6093c0 <_ZN14ScriptCommands13ObjectReleaseC2EP6Script+0x50>
  609380:	e08f2002 	add	r2, pc, r2
  609384:	e5801004 	str	r1, [r0, #4]
  609388:	e792c00c 	ldr	ip, [r2, ip]
  60938c:	e7924004 	ldr	r4, [r2, r4]
  609390:	e3a02000 	mov	r2, #0	; 0x0
  609394:	e580200c 	str	r2, [r0, #12]
  609398:	e28c2040 	add	r2, ip, #64	; 0x40
  60939c:	e284400c 	add	r4, r4, #12	; 0xc
  6093a0:	e28cc008 	add	ip, ip, #8	; 0x8
  6093a4:	e5804010 	str	r4, [r0, #16]
  6093a8:	e5802008 	str	r2, [r0, #8]
  6093ac:	e580c000 	str	ip, [r0]
  6093b0:	e8bd0010 	pop	{r4}
  6093b4:	e12fff1e 	bx	lr
  6093b8:	0087c124 	.word	0x0087c124
  6093bc:	00001ef4 	.word	0x00001ef4
  6093c0:	000041b8 	.word	0x000041b8

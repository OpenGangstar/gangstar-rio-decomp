/* _ZN14ScriptCommands10ActorShootC2EP6Script
 * ScriptCommands::ActorShoot::ActorShoot(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 16148
 * Address: 0x006005b0  Size: 0x54
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 16148
 * Status: analysis listing
 */

006005b0 <_ZN14ScriptCommands10ActorShootC2EP6Script>:
  6005b0:	e59f2040 	ldr	r2, [pc, #64]	; 6005f8 <_ZN14ScriptCommands10ActorShootC2EP6Script+0x48>
  6005b4:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
  6005b8:	e59fc03c 	ldr	ip, [pc, #60]	; 6005fc <_ZN14ScriptCommands10ActorShootC2EP6Script+0x4c>
  6005bc:	e59f403c 	ldr	r4, [pc, #60]	; 600600 <_ZN14ScriptCommands10ActorShootC2EP6Script+0x50>
  6005c0:	e08f2002 	add	r2, pc, r2
  6005c4:	e5801004 	str	r1, [r0, #4]
  6005c8:	e792c00c 	ldr	ip, [r2, ip]
  6005cc:	e7924004 	ldr	r4, [r2, r4]
  6005d0:	e3a02000 	mov	r2, #0	; 0x0
  6005d4:	e580200c 	str	r2, [r0, #12]
  6005d8:	e28c2040 	add	r2, ip, #64	; 0x40
  6005dc:	e284400c 	add	r4, r4, #12	; 0xc
  6005e0:	e28cc008 	add	ip, ip, #8	; 0x8
  6005e4:	e5804010 	str	r4, [r0, #16]
  6005e8:	e5802008 	str	r2, [r0, #8]
  6005ec:	e580c000 	str	ip, [r0]
  6005f0:	e8bd0010 	pop	{r4}
  6005f4:	e12fff1e 	bx	lr
  6005f8:	00884ee4 	.word	0x00884ee4
  6005fc:	00003a6c 	.word	0x00003a6c
  600600:	000041b8 	.word	0x000041b8

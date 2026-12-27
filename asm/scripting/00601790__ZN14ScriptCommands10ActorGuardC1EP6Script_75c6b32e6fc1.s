/* _ZN14ScriptCommands10ActorGuardC1EP6Script
 * ScriptCommands::ActorGuard::ActorGuard(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 5307
 * Address: 0x00601790  Size: 0x54
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 5307
 * Status: analysis listing
 */

00601790 <_ZN14ScriptCommands10ActorGuardC1EP6Script>:
  601790:	e59f2040 	ldr	r2, [pc, #64]	; 6017d8 <_ZN14ScriptCommands10ActorGuardC1EP6Script+0x48>
  601794:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
  601798:	e59fc03c 	ldr	ip, [pc, #60]	; 6017dc <_ZN14ScriptCommands10ActorGuardC1EP6Script+0x4c>
  60179c:	e59f403c 	ldr	r4, [pc, #60]	; 6017e0 <_ZN14ScriptCommands10ActorGuardC1EP6Script+0x50>
  6017a0:	e08f2002 	add	r2, pc, r2
  6017a4:	e5801004 	str	r1, [r0, #4]
  6017a8:	e792c00c 	ldr	ip, [r2, ip]
  6017ac:	e7924004 	ldr	r4, [r2, r4]
  6017b0:	e3a02000 	mov	r2, #0	; 0x0
  6017b4:	e580200c 	str	r2, [r0, #12]
  6017b8:	e28c2040 	add	r2, ip, #64	; 0x40
  6017bc:	e284400c 	add	r4, r4, #12	; 0xc
  6017c0:	e28cc008 	add	ip, ip, #8	; 0x8
  6017c4:	e5804010 	str	r4, [r0, #16]
  6017c8:	e5802008 	str	r2, [r0, #8]
  6017cc:	e580c000 	str	ip, [r0]
  6017d0:	e8bd0010 	pop	{r4}
  6017d4:	e12fff1e 	bx	lr
  6017d8:	00883d04 	.word	0x00883d04
  6017dc:	00000b40 	.word	0x00000b40
  6017e0:	000041b8 	.word	0x000041b8

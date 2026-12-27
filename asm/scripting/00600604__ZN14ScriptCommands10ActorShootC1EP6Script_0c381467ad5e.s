/* _ZN14ScriptCommands10ActorShootC1EP6Script
 * ScriptCommands::ActorShoot::ActorShoot(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 2701
 * Address: 0x00600604  Size: 0x54
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 2701
 * Status: analysis listing
 */

00600604 <_ZN14ScriptCommands10ActorShootC1EP6Script>:
  600604:	e59f2040 	ldr	r2, [pc, #64]	; 60064c <_ZN14ScriptCommands10ActorShootC1EP6Script+0x48>
  600608:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
  60060c:	e59fc03c 	ldr	ip, [pc, #60]	; 600650 <_ZN14ScriptCommands10ActorShootC1EP6Script+0x4c>
  600610:	e59f403c 	ldr	r4, [pc, #60]	; 600654 <_ZN14ScriptCommands10ActorShootC1EP6Script+0x50>
  600614:	e08f2002 	add	r2, pc, r2
  600618:	e5801004 	str	r1, [r0, #4]
  60061c:	e792c00c 	ldr	ip, [r2, ip]
  600620:	e7924004 	ldr	r4, [r2, r4]
  600624:	e3a02000 	mov	r2, #0	; 0x0
  600628:	e580200c 	str	r2, [r0, #12]
  60062c:	e28c2040 	add	r2, ip, #64	; 0x40
  600630:	e284400c 	add	r4, r4, #12	; 0xc
  600634:	e28cc008 	add	ip, ip, #8	; 0x8
  600638:	e5804010 	str	r4, [r0, #16]
  60063c:	e5802008 	str	r2, [r0, #8]
  600640:	e580c000 	str	ip, [r0]
  600644:	e8bd0010 	pop	{r4}
  600648:	e12fff1e 	bx	lr
  60064c:	00884e90 	.word	0x00884e90
  600650:	00003a6c 	.word	0x00003a6c
  600654:	000041b8 	.word	0x000041b8

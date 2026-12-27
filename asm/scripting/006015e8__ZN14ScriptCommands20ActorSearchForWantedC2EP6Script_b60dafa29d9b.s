/* _ZN14ScriptCommands20ActorSearchForWantedC2EP6Script
 * ScriptCommands::ActorSearchForWanted::ActorSearchForWanted(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 6996
 * Address: 0x006015e8  Size: 0x54
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 6996
 * Status: analysis listing
 */

006015e8 <_ZN14ScriptCommands20ActorSearchForWantedC2EP6Script>:
  6015e8:	e59f2040 	ldr	r2, [pc, #64]	; 601630 <_ZN14ScriptCommands20ActorSearchForWantedC2EP6Script+0x48>
  6015ec:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
  6015f0:	e59fc03c 	ldr	ip, [pc, #60]	; 601634 <_ZN14ScriptCommands20ActorSearchForWantedC2EP6Script+0x4c>
  6015f4:	e59f403c 	ldr	r4, [pc, #60]	; 601638 <_ZN14ScriptCommands20ActorSearchForWantedC2EP6Script+0x50>
  6015f8:	e08f2002 	add	r2, pc, r2
  6015fc:	e5801004 	str	r1, [r0, #4]
  601600:	e792c00c 	ldr	ip, [r2, ip]
  601604:	e7924004 	ldr	r4, [r2, r4]
  601608:	e3a02000 	mov	r2, #0	; 0x0
  60160c:	e580200c 	str	r2, [r0, #12]
  601610:	e28c2040 	add	r2, ip, #64	; 0x40
  601614:	e284400c 	add	r4, r4, #12	; 0xc
  601618:	e28cc008 	add	ip, ip, #8	; 0x8
  60161c:	e5804010 	str	r4, [r0, #16]
  601620:	e5802008 	str	r2, [r0, #8]
  601624:	e580c000 	str	ip, [r0]
  601628:	e8bd0010 	pop	{r4}
  60162c:	e12fff1e 	bx	lr
  601630:	00883eac 	.word	0x00883eac
  601634:	000013c8 	.word	0x000013c8
  601638:	000041b8 	.word	0x000041b8

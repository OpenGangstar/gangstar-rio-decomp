/* _ZN14ScriptCommands17ActorUpdateHurdleC1EP6Script
 * ScriptCommands::ActorUpdateHurdle::ActorUpdateHurdle(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 30578
 * Address: 0x005fb604  Size: 0x54
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 30578
 * Status: analysis listing
 */

005fb604 <_ZN14ScriptCommands17ActorUpdateHurdleC1EP6Script>:
  5fb604:	e59f2040 	ldr	r2, [pc, #64]	; 5fb64c <_ZN14ScriptCommands17ActorUpdateHurdleC1EP6Script+0x48>
  5fb608:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
  5fb60c:	e59fc03c 	ldr	ip, [pc, #60]	; 5fb650 <_ZN14ScriptCommands17ActorUpdateHurdleC1EP6Script+0x4c>
  5fb610:	e59f403c 	ldr	r4, [pc, #60]	; 5fb654 <_ZN14ScriptCommands17ActorUpdateHurdleC1EP6Script+0x50>
  5fb614:	e08f2002 	add	r2, pc, r2
  5fb618:	e5801004 	str	r1, [r0, #4]
  5fb61c:	e792c00c 	ldr	ip, [r2, ip]
  5fb620:	e7924004 	ldr	r4, [r2, r4]
  5fb624:	e3a02000 	mov	r2, #0	; 0x0
  5fb628:	e580200c 	str	r2, [r0, #12]
  5fb62c:	e28c2040 	add	r2, ip, #64	; 0x40
  5fb630:	e284400c 	add	r4, r4, #12	; 0xc
  5fb634:	e28cc008 	add	ip, ip, #8	; 0x8
  5fb638:	e5804010 	str	r4, [r0, #16]
  5fb63c:	e5802008 	str	r2, [r0, #8]
  5fb640:	e580c000 	str	ip, [r0]
  5fb644:	e8bd0010 	pop	{r4}
  5fb648:	e12fff1e 	bx	lr
  5fb64c:	00889e90 	.word	0x00889e90
  5fb650:	00002764 	.word	0x00002764
  5fb654:	000041b8 	.word	0x000041b8

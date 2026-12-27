/* _ZN14ScriptCommands17ObjectSetBehaviorC2EP6Script
 * ScriptCommands::ObjectSetBehavior::ObjectSetBehavior(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 1857
 * Address: 0x006095ac  Size: 0x58
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 1857
 * Status: analysis listing
 */

006095ac <_ZN14ScriptCommands17ObjectSetBehaviorC2EP6Script>:
  6095ac:	e59f2044 	ldr	r2, [pc, #68]	; 6095f8 <_ZN14ScriptCommands17ObjectSetBehaviorC2EP6Script+0x4c>
  6095b0:	e92d0030 	push	{r4, r5}
  6095b4:	e59fc040 	ldr	ip, [pc, #64]	; 6095fc <_ZN14ScriptCommands17ObjectSetBehaviorC2EP6Script+0x50>
  6095b8:	e59f4040 	ldr	r4, [pc, #64]	; 609600 <_ZN14ScriptCommands17ObjectSetBehaviorC2EP6Script+0x54>
  6095bc:	e08f2002 	add	r2, pc, r2
  6095c0:	e3a05000 	mov	r5, #0	; 0x0
  6095c4:	e5801004 	str	r1, [r0, #4]
  6095c8:	e792c00c 	ldr	ip, [r2, ip]
  6095cc:	e7924004 	ldr	r4, [r2, r4]
  6095d0:	e5805010 	str	r5, [r0, #16]
  6095d4:	e28c2040 	add	r2, ip, #64	; 0x40
  6095d8:	e284400c 	add	r4, r4, #12	; 0xc
  6095dc:	e28cc008 	add	ip, ip, #8	; 0x8
  6095e0:	e5804014 	str	r4, [r0, #20]
  6095e4:	e5802008 	str	r2, [r0, #8]
  6095e8:	e580c000 	str	ip, [r0]
  6095ec:	e580500c 	str	r5, [r0, #12]
  6095f0:	e8bd0030 	pop	{r4, r5}
  6095f4:	e12fff1e 	bx	lr
  6095f8:	0087bee8 	.word	0x0087bee8
  6095fc:	00003980 	.word	0x00003980
  609600:	000041b8 	.word	0x000041b8

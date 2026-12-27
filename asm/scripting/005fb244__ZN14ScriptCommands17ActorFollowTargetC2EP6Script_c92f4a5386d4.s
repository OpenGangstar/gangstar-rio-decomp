/* _ZN14ScriptCommands17ActorFollowTargetC2EP6Script
 * ScriptCommands::ActorFollowTarget::ActorFollowTarget(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 26453
 * Address: 0x005fb244  Size: 0x54
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 26453
 * Status: analysis listing
 */

005fb244 <_ZN14ScriptCommands17ActorFollowTargetC2EP6Script>:
  5fb244:	e59f2040 	ldr	r2, [pc, #64]	; 5fb28c <_ZN14ScriptCommands17ActorFollowTargetC2EP6Script+0x48>
  5fb248:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
  5fb24c:	e59fc03c 	ldr	ip, [pc, #60]	; 5fb290 <_ZN14ScriptCommands17ActorFollowTargetC2EP6Script+0x4c>
  5fb250:	e59f403c 	ldr	r4, [pc, #60]	; 5fb294 <_ZN14ScriptCommands17ActorFollowTargetC2EP6Script+0x50>
  5fb254:	e08f2002 	add	r2, pc, r2
  5fb258:	e5801004 	str	r1, [r0, #4]
  5fb25c:	e792c00c 	ldr	ip, [r2, ip]
  5fb260:	e7924004 	ldr	r4, [r2, r4]
  5fb264:	e3a02000 	mov	r2, #0	; 0x0
  5fb268:	e580200c 	str	r2, [r0, #12]
  5fb26c:	e28c2040 	add	r2, ip, #64	; 0x40
  5fb270:	e284400c 	add	r4, r4, #12	; 0xc
  5fb274:	e28cc008 	add	ip, ip, #8	; 0x8
  5fb278:	e5804010 	str	r4, [r0, #16]
  5fb27c:	e5802008 	str	r2, [r0, #8]
  5fb280:	e580c000 	str	ip, [r0]
  5fb284:	e8bd0010 	pop	{r4}
  5fb288:	e12fff1e 	bx	lr
  5fb28c:	0088a250 	.word	0x0088a250
  5fb290:	00004998 	.word	0x00004998
  5fb294:	000041b8 	.word	0x000041b8

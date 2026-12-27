/* _ZN14ScriptCommands16ActorMeleeAttackC1EP6Script
 * ScriptCommands::ActorMeleeAttack::ActorMeleeAttack(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 10815
 * Address: 0x006004fc  Size: 0x54
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 10815
 * Status: analysis listing
 */

006004fc <_ZN14ScriptCommands16ActorMeleeAttackC1EP6Script>:
  6004fc:	e59f2040 	ldr	r2, [pc, #64]	; 600544 <_ZN14ScriptCommands16ActorMeleeAttackC1EP6Script+0x48>
  600500:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
  600504:	e59fc03c 	ldr	ip, [pc, #60]	; 600548 <_ZN14ScriptCommands16ActorMeleeAttackC1EP6Script+0x4c>
  600508:	e59f403c 	ldr	r4, [pc, #60]	; 60054c <_ZN14ScriptCommands16ActorMeleeAttackC1EP6Script+0x50>
  60050c:	e08f2002 	add	r2, pc, r2
  600510:	e5801004 	str	r1, [r0, #4]
  600514:	e792c00c 	ldr	ip, [r2, ip]
  600518:	e7924004 	ldr	r4, [r2, r4]
  60051c:	e3a02000 	mov	r2, #0	; 0x0
  600520:	e580200c 	str	r2, [r0, #12]
  600524:	e28c2040 	add	r2, ip, #64	; 0x40
  600528:	e284400c 	add	r4, r4, #12	; 0xc
  60052c:	e28cc008 	add	ip, ip, #8	; 0x8
  600530:	e5804010 	str	r4, [r0, #16]
  600534:	e5802008 	str	r2, [r0, #8]
  600538:	e580c000 	str	ip, [r0]
  60053c:	e8bd0010 	pop	{r4}
  600540:	e12fff1e 	bx	lr
  600544:	00884f98 	.word	0x00884f98
  600548:	00000e0c 	.word	0x00000e0c
  60054c:	000041b8 	.word	0x000041b8

/* _ZN14ScriptCommands16ActorStartHurdle5setupEv
 * ScriptCommands::ActorStartHurdle::setup()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 12841
 * Address: 0x005fb514  Size: 0x54
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 12841
 * Status: analysis listing
 */

005fb514 <_ZN14ScriptCommands16ActorStartHurdle5setupEv>:
  5fb514:	e92d4010 	push	{r4, lr}
  5fb518:	e2801010 	add	r1, r0, #16	; 0x10
  5fb51c:	e24dd008 	sub	sp, sp, #8	; 0x8
  5fb520:	e5900004 	ldr	r0, [r0, #4]
  5fb524:	ebfa1d54 	bl	482a7c <_ZNK6Script10findObjectERKSbIcSt11char_traitsIcE13GameAllocatorIcEE>
  5fb528:	e3a01001 	mov	r1, #1	; 0x1
  5fb52c:	e1a04000 	mov	r4, r0
  5fb530:	ebfdd157 	bl	56fa94 <_ZN9Character16removeCollisionsEb>
  5fb534:	e59fc028 	ldr	ip, [pc, #40]	; 5fb564 <_ZN14ScriptCommands16ActorStartHurdle5setupEv+0x50>
  5fb538:	e1a00004 	mov	r0, r4
  5fb53c:	e3a0104e 	mov	r1, #78	; 0x4e
  5fb540:	e3a025fe 	mov	r2, #1065353216	; 0x3f800000
  5fb544:	e3a0307d 	mov	r3, #125	; 0x7d
  5fb548:	e79fc00c 	ldr	ip, [pc, ip]
  5fb54c:	e58dc000 	str	ip, [sp]
  5fb550:	e3a0c000 	mov	ip, #0	; 0x0
  5fb554:	e58dc004 	str	ip, [sp, #4]
  5fb558:	ebfdef48 	bl	577280 <_ZN9Character12setAnimationEifiPFbPS_N16AnimationManager4ClipEEb>
  5fb55c:	e28dd008 	add	sp, sp, #8	; 0x8
  5fb560:	e8bd8010 	pop	{r4, pc}
  5fb564:	0088c29c 	.word	0x0088c29c

/* _ZN14ScriptCommands17ActorUpdateHurdle5setupEv
 * ScriptCommands::ActorUpdateHurdle::setup()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 24033
 * Address: 0x005fb658  Size: 0x60
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 24033
 * Status: analysis listing
 */

005fb658 <_ZN14ScriptCommands17ActorUpdateHurdle5setupEv>:
  5fb658:	e92d4010 	push	{r4, lr}
  5fb65c:	e2801010 	add	r1, r0, #16	; 0x10
  5fb660:	e24dd008 	sub	sp, sp, #8	; 0x8
  5fb664:	e5900004 	ldr	r0, [r0, #4]
  5fb668:	ebfa1d03 	bl	482a7c <_ZNK6Script10findObjectERKSbIcSt11char_traitsIcE13GameAllocatorIcEE>
  5fb66c:	e5d0347e 	ldrb	r3, [r0, #1150]
  5fb670:	e1a04000 	mov	r4, r0
  5fb674:	e3530000 	cmp	r3, #0	; 0x0
  5fb678:	0a00000b 	beq	5fb6ac <_ZN14ScriptCommands17ActorUpdateHurdle5setupEv+0x54>
  5fb67c:	ebfdd124 	bl	56fb14 <_ZN9Character15resetCollisionsEv>
  5fb680:	e3a0c000 	mov	ip, #0	; 0x0
  5fb684:	e5c4c623 	strb	ip, [r4, #1571]
  5fb688:	e1a00004 	mov	r0, r4
  5fb68c:	e58dc004 	str	ip, [sp, #4]
  5fb690:	e3a0104f 	mov	r1, #79	; 0x4f
  5fb694:	e59fc018 	ldr	ip, [pc, #24]	; 5fb6b4 <_ZN14ScriptCommands17ActorUpdateHurdle5setupEv+0x5c>
  5fb698:	e3a025fe 	mov	r2, #1065353216	; 0x3f800000
  5fb69c:	e3a0307d 	mov	r3, #125	; 0x7d
  5fb6a0:	e79fc00c 	ldr	ip, [pc, ip]
  5fb6a4:	e58dc000 	str	ip, [sp]
  5fb6a8:	ebfdeef4 	bl	577280 <_ZN9Character12setAnimationEifiPFbPS_N16AnimationManager4ClipEEb>
  5fb6ac:	e28dd008 	add	sp, sp, #8	; 0x8
  5fb6b0:	e8bd8010 	pop	{r4, pc}
  5fb6b4:	0088c144 	.word	0x0088c144

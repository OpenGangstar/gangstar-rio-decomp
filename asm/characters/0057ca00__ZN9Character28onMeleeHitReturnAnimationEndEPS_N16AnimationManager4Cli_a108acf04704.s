/* _ZN9Character28onMeleeHitReturnAnimationEndEPS_N16AnimationManager4ClipE
 * Character::onMeleeHitReturnAnimationEnd(Character*, AnimationManager::Clip)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 2031
 * Address: 0x0057ca00  Size: 0x80
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Character; source candidate from embedded path
 * Source file candidate: Character.cpp
 * Section: .text
 * Alias symbol indices: 2031
 * Status: analysis listing
 */

0057ca00 <_ZN9Character28onMeleeHitReturnAnimationEndEPS_N16AnimationManager4ClipE>:
  57ca00:	e24dd010 	sub	sp, sp, #16	; 0x10
  57ca04:	e92d4010 	push	{r4, lr}
  57ca08:	e28dc00c 	add	ip, sp, #12	; 0xc
  57ca0c:	e1a04000 	mov	r4, r0
  57ca10:	e88c000e 	stm	ip, {r1, r2, r3}
  57ca14:	ebffb8ba 	bl	56ad04 <_ZNK9Character15isCurrentPlayerEv>
  57ca18:	e3500000 	cmp	r0, #0	; 0x0
  57ca1c:	0a000003 	beq	57ca30 <_ZN9Character28onMeleeHitReturnAnimationEndEPS_N16AnimationManager4ClipE+0x30>
  57ca20:	e59f3050 	ldr	r3, [pc, #80]	; 57ca78 <_ZN9Character28onMeleeHitReturnAnimationEndEPS_N16AnimationManager4ClipE+0x78>
  57ca24:	e79f3003 	ldr	r3, [pc, r3]
  57ca28:	e5930000 	ldr	r0, [r3]
  57ca2c:	ebfcf21d 	bl	4b92a8 <_ZN6Player14resetMeleeZoomEv>
  57ca30:	e1a00004 	mov	r0, r4
  57ca34:	eb000450 	bl	57db7c <_ZN9Character10meleeResetEv>
  57ca38:	e1a00004 	mov	r0, r4
  57ca3c:	e3a03001 	mov	r3, #1	; 0x1
  57ca40:	e5c436eb 	strb	r3, [r4, #1771]
  57ca44:	ebffa722 	bl	5666d4 <_ZN9Character23resetAnimationToMonitorEv>
  57ca48:	e59fc02c 	ldr	ip, [pc, #44]	; 57ca7c <_ZN9Character28onMeleeHitReturnAnimationEndEPS_N16AnimationManager4ClipE+0x7c>
  57ca4c:	e1a00004 	mov	r0, r4
  57ca50:	e3a0108e 	mov	r1, #142	; 0x8e
  57ca54:	e79fc00c 	ldr	ip, [pc, ip]
  57ca58:	e3a025fe 	mov	r2, #1065353216	; 0x3f800000
  57ca5c:	e58dc018 	str	ip, [sp, #24]
  57ca60:	e3a0307d 	mov	r3, #125	; 0x7d
  57ca64:	e3a0c000 	mov	ip, #0	; 0x0
  57ca68:	e58dc01c 	str	ip, [sp, #28]
  57ca6c:	e8bd4010 	pop	{r4, lr}
  57ca70:	e28dd010 	add	sp, sp, #16	; 0x10
  57ca74:	eaffea01 	b	577280 <_ZN9Character12setAnimationEifiPFbPS_N16AnimationManager4ClipEEb>
  57ca78:	0090c1c8 	.word	0x0090c1c8
  57ca7c:	0090ad90 	.word	0x0090ad90

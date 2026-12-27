/* _ZN16GSCustomShopMenu4dtorEPK12StateMachine
 * GSCustomShopMenu::dtor(StateMachine const*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 6274
 * Address: 0x003bf36c  Size: 0xe8
 * Instruction mode: ARM
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:GSCustomShopMenu
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 6274
 * Status: analysis listing
 */

003bf36c <_ZN16GSCustomShopMenu4dtorEPK12StateMachine>:
  3bf36c:	e92d4070 	push	{r4, r5, r6, lr}
  3bf370:	e24dd028 	sub	sp, sp, #40	; 0x28
  3bf374:	e1a06000 	mov	r6, r0
  3bf378:	ebff4628 	bl	390c20 <_ZN13ScriptManager11getInstanceEv>
  3bf37c:	eb0657fa 	bl	55536c <_ZN13ScriptManager6resumeEv>
  3bf380:	e59f20b8 	ldr	r2, [pc, #184]	; 3bf440 <_ZN16GSCustomShopMenu4dtorEPK12StateMachine+0xd4>
  3bf384:	e3a03000 	mov	r3, #0	; 0x0
  3bf388:	e79f2002 	ldr	r2, [pc, r2]
  3bf38c:	e5c23000 	strb	r3, [r2]
  3bf390:	e59f20ac 	ldr	r2, [pc, #172]	; 3bf444 <_ZN16GSCustomShopMenu4dtorEPK12StateMachine+0xd8>
  3bf394:	e79f2002 	ldr	r2, [pc, r2]
  3bf398:	e5c23000 	strb	r3, [r2]
  3bf39c:	ebff459a 	bl	390a0c <_ZN7MenuMgr11getInstanceEv>
  3bf3a0:	e5903014 	ldr	r3, [r0, #20]
  3bf3a4:	e1a04000 	mov	r4, r0
  3bf3a8:	e3530000 	cmp	r3, #0	; 0x0
  3bf3ac:	0a000003 	beq	3bf3c0 <_ZN16GSCustomShopMenu4dtorEPK12StateMachine+0x54>
  3bf3b0:	e1a00003 	mov	r0, r3
  3bf3b4:	e5933000 	ldr	r3, [r3]
  3bf3b8:	e1a0e00f 	mov	lr, pc
  3bf3bc:	e593f004 	ldr	pc, [r3, #4]
  3bf3c0:	e3a05000 	mov	r5, #0	; 0x0
  3bf3c4:	e5845014 	str	r5, [r4, #20]
  3bf3c8:	ebff458f 	bl	390a0c <_ZN7MenuMgr11getInstanceEv>
  3bf3cc:	e1a0400d 	mov	r4, sp
  3bf3d0:	eb07ed66 	bl	5ba970 <_ZN7MenuMgr19RemoveUnusedTextureEv>
  3bf3d4:	ebff9ce4 	bl	3a676c <_ZN7DayTime3GetEv>
  3bf3d8:	e1c623d0 	ldrd	r2, [r6, #48]
  3bf3dc:	e1c021f0 	strd	r2, [r0, #16]
  3bf3e0:	e59f3060 	ldr	r3, [pc, #96]	; 3bf448 <_ZN16GSCustomShopMenu4dtorEPK12StateMachine+0xdc>
  3bf3e4:	e596102c 	ldr	r1, [r6, #44]
  3bf3e8:	e79f3003 	ldr	r3, [pc, r3]
  3bf3ec:	e5933000 	ldr	r3, [r3]
  3bf3f0:	e1a00003 	mov	r0, r3
  3bf3f4:	e5933000 	ldr	r3, [r3]
  3bf3f8:	e1a0e00f 	mov	lr, pc
  3bf3fc:	e593f120 	ldr	pc, [r3, #288]
  3bf400:	ebff464a 	bl	390d30 <_ZN12SoundManager11getInstanceEv>
  3bf404:	e59f1040 	ldr	r1, [pc, #64]	; 3bf44c <_ZN16GSCustomShopMenu4dtorEPK12StateMachine+0xe0>
  3bf408:	e3a02000 	mov	r2, #0	; 0x0
  3bf40c:	e08f1001 	add	r1, pc, r1
  3bf410:	eb06083b 	bl	541504 <_ZN12SoundManager4stopEPKcf>
  3bf414:	ebff4645 	bl	390d30 <_ZN12SoundManager11getInstanceEv>
  3bf418:	e59f2030 	ldr	r2, [pc, #48]	; 3bf450 <_ZN16GSCustomShopMenu4dtorEPK12StateMachine+0xe4>
  3bf41c:	e1a03005 	mov	r3, r5
  3bf420:	e08f2002 	add	r2, pc, r2
  3bf424:	e1a01000 	mov	r1, r0
  3bf428:	e1a0000d 	mov	r0, sp
  3bf42c:	eb016b5b 	bl	41a1a0 <_ZSt22__uninitialized_move_aIPN6glitch5scene15SLodSegmentInfoES3_NS0_4core10SAllocatorIS2_LNS0_6memory13E_MEMORY_HINTE0EEEET0_T_SA_S9_RT1_+0x1988>
  3bf430:	e1a0000d 	mov	r0, sp
  3bf434:	eb1564ef 	bl	9187f8 <_ZN3vox13EmitterHandleD1Ev>
  3bf438:	e28dd028 	add	sp, sp, #40	; 0x28
  3bf43c:	e8bd8070 	pop	{r4, r5, r6, pc}
  3bf440:	00ac9f68 	.word	0x00ac9f68
  3bf444:	00ac67c4 	.word	0x00ac67c4
  3bf448:	00ac9804 	.word	0x00ac9804
  3bf44c:	0096df64 	.word	0x0096df64
  3bf450:	0096deec 	.word	0x0096deec

/* _ZN16GSCustomShopMenu4ctorEPK12StateMachine
 * GSCustomShopMenu::ctor(StateMachine const*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 20840
 * Address: 0x003bf24c  Size: 0x120
 * Instruction mode: ARM
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:GSCustomShopMenu
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 20840
 * Status: analysis listing
 */

003bf24c <_ZN16GSCustomShopMenu4ctorEPK12StateMachine>:
  3bf24c:	e92d4370 	push	{r4, r5, r6, r8, r9, lr}
  3bf250:	e59f40f4 	ldr	r4, [pc, #244]	; 3bf34c <_ZN16GSCustomShopMenu4ctorEPK12StateMachine+0x100>
  3bf254:	e59f30f4 	ldr	r3, [pc, #244]	; 3bf350 <_ZN16GSCustomShopMenu4ctorEPK12StateMachine+0x104>
  3bf258:	e24dd028 	sub	sp, sp, #40	; 0x28
  3bf25c:	e08f4004 	add	r4, pc, r4
  3bf260:	e1a06000 	mov	r6, r0
  3bf264:	e3a05001 	mov	r5, #1	; 0x1
  3bf268:	e7943003 	ldr	r3, [r4, r3]
  3bf26c:	e5930000 	ldr	r0, [r3]
  3bf270:	eb05c0c8 	bl	52f598 <_ZN15TouchScreenBase5clearEv>
  3bf274:	ebff4669 	bl	390c20 <_ZN13ScriptManager11getInstanceEv>
  3bf278:	eb065838 	bl	555360 <_ZN13ScriptManager5pauseEv>
  3bf27c:	ebff2e1d 	bl	38aaf8 <_ZN11CHudManager11getInstanceEv>
  3bf280:	eb018ed4 	bl	422dd8 <_ZN11CHudManager4hideEv>
  3bf284:	ebff2e1b 	bl	38aaf8 <_ZN11CHudManager11getInstanceEv>
  3bf288:	eb01953c 	bl	424780 <_ZN11CHudManager16deactivateScreenEv>
  3bf28c:	ebff45de 	bl	390a0c <_ZN7MenuMgr11getInstanceEv>
  3bf290:	e1a01005 	mov	r1, r5
  3bf294:	eb0819b2 	bl	5c5964 <_ZN7MenuMgr13EnterShopMenuEb>
  3bf298:	e59f20b4 	ldr	r2, [pc, #180]	; 3bf354 <_ZN16GSCustomShopMenu4ctorEPK12StateMachine+0x108>
  3bf29c:	e59f30b4 	ldr	r3, [pc, #180]	; 3bf358 <_ZN16GSCustomShopMenu4ctorEPK12StateMachine+0x10c>
  3bf2a0:	e7941002 	ldr	r1, [r4, r2]
  3bf2a4:	e7943003 	ldr	r3, [r4, r3]
  3bf2a8:	e59f20ac 	ldr	r2, [pc, #172]	; 3bf35c <_ZN16GSCustomShopMenu4ctorEPK12StateMachine+0x110>
  3bf2ac:	e5c15000 	strb	r5, [r1]
  3bf2b0:	e5933000 	ldr	r3, [r3]
  3bf2b4:	e7942002 	ldr	r2, [r4, r2]
  3bf2b8:	e1a00003 	mov	r0, r3
  3bf2bc:	e5c25000 	strb	r5, [r2]
  3bf2c0:	e5933000 	ldr	r3, [r3]
  3bf2c4:	e1a0e00f 	mov	lr, pc
  3bf2c8:	e593f164 	ldr	pc, [r3, #356]
  3bf2cc:	eb022a92 	bl	449d1c <_ZNK6Weapon13getWeaponTypeEv>
  3bf2d0:	e59f2088 	ldr	r2, [pc, #136]	; 3bf360 <_ZN16GSCustomShopMenu4ctorEPK12StateMachine+0x114>
  3bf2d4:	e3073aec 	movw	r3, #31468	; 0x7aec
  3bf2d8:	e3a01003 	mov	r1, #3	; 0x3
  3bf2dc:	e3403001 	movt	r3, #1	; 0x1
  3bf2e0:	e7942002 	ldr	r2, [r4, r2]
  3bf2e4:	e586002c 	str	r0, [r6, #44]
  3bf2e8:	e5922000 	ldr	r2, [r2]
  3bf2ec:	e7920003 	ldr	r0, [r2, r3]
  3bf2f0:	eb00a7be 	bl	3e91f0 <_ZN15ShopItemManager7UnequipENS_8BodyPartE>
  3bf2f4:	ebff9d1c 	bl	3a676c <_ZN7DayTime3GetEv>
  3bf2f8:	e59f3064 	ldr	r3, [pc, #100]	; 3bf364 <_ZN16GSCustomShopMenu4ctorEPK12StateMachine+0x118>
  3bf2fc:	e3a02000 	mov	r2, #0	; 0x0
  3bf300:	e7943003 	ldr	r3, [r4, r3]
  3bf304:	e1c081d0 	ldrd	r8, [r0, #16]
  3bf308:	e1c683f0 	strd	r8, [r6, #48]
  3bf30c:	e5c02034 	strb	r2, [r0, #52]
  3bf310:	e5d33000 	ldrb	r3, [r3]
  3bf314:	e1530002 	cmp	r3, r2
  3bf318:	1a000009 	bne	3bf344 <_ZN16GSCustomShopMenu4ctorEPK12StateMachine+0xf8>
  3bf31c:	ebff4683 	bl	390d30 <_ZN12SoundManager11getInstanceEv>
  3bf320:	e59f2040 	ldr	r2, [pc, #64]	; 3bf368 <_ZN16GSCustomShopMenu4ctorEPK12StateMachine+0x11c>
  3bf324:	e1a03005 	mov	r3, r5
  3bf328:	e1a0400d 	mov	r4, sp
  3bf32c:	e08f2002 	add	r2, pc, r2
  3bf330:	e1a01000 	mov	r1, r0
  3bf334:	e1a0000d 	mov	r0, sp
  3bf338:	eb016b98 	bl	41a1a0 <_ZSt22__uninitialized_move_aIPN6glitch5scene15SLodSegmentInfoES3_NS0_4core10SAllocatorIS2_LNS0_6memory13E_MEMORY_HINTE0EEEET0_T_SA_S9_RT1_+0x1988>
  3bf33c:	e1a0000d 	mov	r0, sp
  3bf340:	eb15652c 	bl	9187f8 <_ZN3vox13EmitterHandleD1Ev>
  3bf344:	e28dd028 	add	sp, sp, #40	; 0x28
  3bf348:	e8bd8370 	pop	{r4, r5, r6, r8, r9, pc}
  3bf34c:	00ac6248 	.word	0x00ac6248
  3bf350:	00000654 	.word	0x00000654
  3bf354:	00003e4c 	.word	0x00003e4c
  3bf358:	00003748 	.word	0x00003748
  3bf35c:	000006b4 	.word	0x000006b4
  3bf360:	000047e0 	.word	0x000047e0
  3bf364:	00003d30 	.word	0x00003d30
  3bf368:	0096e044 	.word	0x0096e044

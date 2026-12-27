/* _ZN14GSCashShopMenu6updateEP12StateMachine
 * GSCashShopMenu::update(StateMachine*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 26824
 * Address: 0x003beb04  Size: 0x174
 * Instruction mode: ARM
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:GSCashShopMenu
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 26824
 * Status: analysis listing
 */

003beb04 <_ZN14GSCashShopMenu6updateEP12StateMachine>:
  3beb04:	e92d40f0 	push	{r4, r5, r6, r7, lr}
  3beb08:	e24dd02c 	sub	sp, sp, #44	; 0x2c
  3beb0c:	e1a05000 	mov	r5, r0
  3beb10:	e1a07001 	mov	r7, r1
  3beb14:	ebff47bc 	bl	390a0c <_ZN7MenuMgr11getInstanceEv>
  3beb18:	e59f4148 	ldr	r4, [pc, #328]	; 3bec68 <_ZN14GSCashShopMenu6updateEP12StateMachine+0x164>
  3beb1c:	e08f4004 	add	r4, pc, r4
  3beb20:	e5903030 	ldr	r3, [r0, #48]
  3beb24:	e3530000 	cmp	r3, #0	; 0x0
  3beb28:	0a000003 	beq	3beb3c <_ZN14GSCashShopMenu6updateEP12StateMachine+0x38>
  3beb2c:	ebff47b6 	bl	390a0c <_ZN7MenuMgr11getInstanceEv>
  3beb30:	e5d030b6 	ldrb	r3, [r0, #182]
  3beb34:	e3530000 	cmp	r3, #0	; 0x0
  3beb38:	1a00001c 	bne	3bebb0 <_ZN14GSCashShopMenu6updateEP12StateMachine+0xac>
  3beb3c:	ebff47b2 	bl	390a0c <_ZN7MenuMgr11getInstanceEv>
  3beb40:	e5d030b6 	ldrb	r3, [r0, #182]
  3beb44:	e3530000 	cmp	r3, #0	; 0x0
  3beb48:	1a000016 	bne	3beba8 <_ZN14GSCashShopMenu6updateEP12StateMachine+0xa4>
  3beb4c:	e5d53010 	ldrb	r3, [r5, #16]
  3beb50:	e3530000 	cmp	r3, #0	; 0x0
  3beb54:	0a000028 	beq	3bebfc <_ZN14GSCashShopMenu6updateEP12StateMachine+0xf8>
  3beb58:	e5d53011 	ldrb	r3, [r5, #17]
  3beb5c:	e3530000 	cmp	r3, #0	; 0x0
  3beb60:	0a00001e 	beq	3bebe0 <_ZN14GSCashShopMenu6updateEP12StateMachine+0xdc>
  3beb64:	ebff48dc 	bl	390edc <_ZN12StateMachine11getInstanceEv>
  3beb68:	ebff9e24 	bl	3a6400 <_ZN12StateMachine8popStateEv>
  3beb6c:	ebff48da 	bl	390edc <_ZN12StateMachine11getInstanceEv>
  3beb70:	eb00dd1e 	bl	3f5ff0 <_ZN12StateMachine9getStateTI12GSInGameMenuEEPT_v>
  3beb74:	e3a03001 	mov	r3, #1	; 0x1
  3beb78:	e5c03081 	strb	r3, [r0, #129]
  3beb7c:	ebff48d6 	bl	390edc <_ZN12StateMachine11getInstanceEv>
  3beb80:	e59f50e4 	ldr	r5, [pc, #228]	; 3bec6c <_ZN14GSCashShopMenu6updateEP12StateMachine+0x168>
  3beb84:	eb00dd19 	bl	3f5ff0 <_ZN12StateMachine9getStateTI12GSInGameMenuEEPT_v>
  3beb88:	e3a03001 	mov	r3, #1	; 0x1
  3beb8c:	e5c03082 	strb	r3, [r0, #130]
  3beb90:	ebff48d1 	bl	390edc <_ZN12StateMachine11getInstanceEv>
  3beb94:	eb00dd15 	bl	3f5ff0 <_ZN12StateMachine9getStateTI12GSInGameMenuEEPT_v>
  3beb98:	eb000ee4 	bl	3c2730 <_ZN12GSInGameMenu13askForClosingEv>
  3beb9c:	e7943005 	ldr	r3, [r4, r5]
  3beba0:	e3a02000 	mov	r2, #0	; 0x0
  3beba4:	e5c32000 	strb	r2, [r3]
  3beba8:	e28dd02c 	add	sp, sp, #44	; 0x2c
  3bebac:	e8bd80f0 	pop	{r4, r5, r6, r7, pc}
  3bebb0:	ebff4795 	bl	390a0c <_ZN7MenuMgr11getInstanceEv>
  3bebb4:	e5906030 	ldr	r6, [r0, #48]
  3bebb8:	e1a00007 	mov	r0, r7
  3bebbc:	e5963000 	ldr	r3, [r6]
  3bebc0:	e5937008 	ldr	r7, [r3, #8]
  3bebc4:	ebff9e31 	bl	3a6490 <_ZNK12StateMachine12getTimeStampEv>
  3bebc8:	ec410b16 	vmov	d6, r0, r1
  3bebcc:	eefd7bc6 	ftosizd	s15, d6
  3bebd0:	e1a00006 	mov	r0, r6
  3bebd4:	ee171a90 	fmrs	r1, s15
  3bebd8:	e12fff37 	blx	r7
  3bebdc:	eaffffd6 	b	3beb3c <_ZN14GSCashShopMenu6updateEP12StateMachine+0x38>
  3bebe0:	ebff48bd 	bl	390edc <_ZN12StateMachine11getInstanceEv>
  3bebe4:	ebff9e05 	bl	3a6400 <_ZN12StateMachine8popStateEv>
  3bebe8:	ebff48bb 	bl	390edc <_ZN12StateMachine11getInstanceEv>
  3bebec:	eb00dcff 	bl	3f5ff0 <_ZN12StateMachine9getStateTI12GSInGameMenuEEPT_v>
  3bebf0:	e3a03001 	mov	r3, #1	; 0x1
  3bebf4:	e5c03084 	strb	r3, [r0, #132]
  3bebf8:	eaffffdf 	b	3beb7c <_ZN14GSCashShopMenu6updateEP12StateMachine+0x78>
  3bebfc:	e59f5068 	ldr	r5, [pc, #104]	; 3bec6c <_ZN14GSCashShopMenu6updateEP12StateMachine+0x168>
  3bec00:	ebff48b5 	bl	390edc <_ZN12StateMachine11getInstanceEv>
  3bec04:	ebff9dfd 	bl	3a6400 <_ZN12StateMachine8popStateEv>
  3bec08:	e7943005 	ldr	r3, [r4, r5]
  3bec0c:	e5d33000 	ldrb	r3, [r3]
  3bec10:	e3530000 	cmp	r3, #0	; 0x0
  3bec14:	1a00000f 	bne	3bec58 <_ZN14GSCashShopMenu6updateEP12StateMachine+0x154>
  3bec18:	ebff4844 	bl	390d30 <_ZN12SoundManager11getInstanceEv>
  3bec1c:	e59f104c 	ldr	r1, [pc, #76]	; 3bec70 <_ZN14GSCashShopMenu6updateEP12StateMachine+0x16c>
  3bec20:	e3a02000 	mov	r2, #0	; 0x0
  3bec24:	e1a0600d 	mov	r6, sp
  3bec28:	e08f1001 	add	r1, pc, r1
  3bec2c:	eb060a34 	bl	541504 <_ZN12SoundManager4stopEPKcf>
  3bec30:	ebff483e 	bl	390d30 <_ZN12SoundManager11getInstanceEv>
  3bec34:	e59f2038 	ldr	r2, [pc, #56]	; 3bec74 <_ZN14GSCashShopMenu6updateEP12StateMachine+0x170>
  3bec38:	e3a03000 	mov	r3, #0	; 0x0
  3bec3c:	e08f2002 	add	r2, pc, r2
  3bec40:	e1a01000 	mov	r1, r0
  3bec44:	e1a0000d 	mov	r0, sp
  3bec48:	eb016d54 	bl	41a1a0 <_ZSt22__uninitialized_move_aIPN6glitch5scene15SLodSegmentInfoES3_NS0_4core10SAllocatorIS2_LNS0_6memory13E_MEMORY_HINTE0EEEET0_T_SA_S9_RT1_+0x1988>
  3bec4c:	e1a0000d 	mov	r0, sp
  3bec50:	eb1566e8 	bl	9187f8 <_ZN3vox13EmitterHandleD1Ev>
  3bec54:	eaffffd0 	b	3beb9c <_ZN14GSCashShopMenu6updateEP12StateMachine+0x98>
  3bec58:	ebff476b 	bl	390a0c <_ZN7MenuMgr11getInstanceEv>
  3bec5c:	e5900018 	ldr	r0, [r0, #24]
  3bec60:	eb080f60 	bl	5c29e8 <_ZN16InGameMenuLayout9setCameraEv>
  3bec64:	eaffffeb 	b	3bec18 <_ZN14GSCashShopMenu6updateEP12StateMachine+0x114>
  3bec68:	00ac6988 	.word	0x00ac6988
  3bec6c:	00003d30 	.word	0x00003d30
  3bec70:	0096e748 	.word	0x0096e748
  3bec74:	0096e6d0 	.word	0x0096e6d0

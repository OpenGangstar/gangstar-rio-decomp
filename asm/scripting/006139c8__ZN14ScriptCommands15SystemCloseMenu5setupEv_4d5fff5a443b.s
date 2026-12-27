/* _ZN14ScriptCommands15SystemCloseMenu5setupEv
 * ScriptCommands::SystemCloseMenu::setup()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 22910
 * Address: 0x006139c8  Size: 0x11c
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 22910
 * Status: analysis listing
 */

006139c8 <_ZN14ScriptCommands15SystemCloseMenu5setupEv>:
  6139c8:	e92d4070 	push	{r4, r5, r6, lr}
  6139cc:	e1a05000 	mov	r5, r0
  6139d0:	ebf5f541 	bl	390edc <_ZN12StateMachine11getInstanceEv>
  6139d4:	e59f1104 	ldr	r1, [pc, #260]	; 613ae0 <_ZN14ScriptCommands15SystemCloseMenu5setupEv+0x118>
  6139d8:	e08f1001 	add	r1, pc, r1
  6139dc:	e1a04000 	mov	r4, r0
  6139e0:	e2850010 	add	r0, r5, #16	; 0x10
  6139e4:	ebf791ae 	bl	3f80a4 <_ZNKSbIcSt11char_traitsIcE13GameAllocatorIcEE7compareEPKc>
  6139e8:	e3500000 	cmp	r0, #0	; 0x0
  6139ec:	18bd8070 	popne	{r4, r5, r6, pc}
  6139f0:	e1a00004 	mov	r0, r4
  6139f4:	ebf5f532 	bl	390ec4 <_ZN12StateMachine8getStateEv>
  6139f8:	ebf7c6db 	bl	40556c <_ZN3glf11DynamicCastI12GSInGameMenu9StateBaseEEPT_PT0_>
  6139fc:	e3500000 	cmp	r0, #0	; 0x0
  613a00:	0a000006 	beq	613a20 <_ZN14ScriptCommands15SystemCloseMenu5setupEv+0x58>
  613a04:	e1a00004 	mov	r0, r4
  613a08:	ebf5f52d 	bl	390ec4 <_ZN12StateMachine8getStateEv>
  613a0c:	ebf7c6d6 	bl	40556c <_ZN3glf11DynamicCastI12GSInGameMenu9StateBaseEEPT_PT0_>
  613a10:	e3500000 	cmp	r0, #0	; 0x0
  613a14:	08bd8070 	popeq	{r4, r5, r6, pc}
  613a18:	e8bd4070 	pop	{r4, r5, r6, lr}
  613a1c:	eaf6bb43 	b	3c2730 <_ZN12GSInGameMenu13askForClosingEv>
  613a20:	e1a00004 	mov	r0, r4
  613a24:	ebf5f526 	bl	390ec4 <_ZN12StateMachine8getStateEv>
  613a28:	ebfe7d22 	bl	5b2eb8 <_ZN3glf11DynamicCastI14GSCashShopMenu9StateBaseEEPT_PT0_>
  613a2c:	e3500000 	cmp	r0, #0	; 0x0
  613a30:	0a000006 	beq	613a50 <_ZN14ScriptCommands15SystemCloseMenu5setupEv+0x88>
  613a34:	e1a00004 	mov	r0, r4
  613a38:	ebf5f521 	bl	390ec4 <_ZN12StateMachine8getStateEv>
  613a3c:	ebfe7d1d 	bl	5b2eb8 <_ZN3glf11DynamicCastI14GSCashShopMenu9StateBaseEEPT_PT0_>
  613a40:	e3500000 	cmp	r0, #0	; 0x0
  613a44:	08bd8070 	popeq	{r4, r5, r6, pc}
  613a48:	e8bd4070 	pop	{r4, r5, r6, lr}
  613a4c:	eaf6aca4 	b	3bece4 <_ZN14GSCashShopMenu13askForClosingEv>
  613a50:	e1a00004 	mov	r0, r4
  613a54:	ebf5f51a 	bl	390ec4 <_ZN12StateMachine8getStateEv>
  613a58:	ebfec966 	bl	5c5ff8 <_ZN3glf11DynamicCastI16GSCustomShopMenu9StateBaseEEPT_PT0_>
  613a5c:	e3500000 	cmp	r0, #0	; 0x0
  613a60:	0a000006 	beq	613a80 <_ZN14ScriptCommands15SystemCloseMenu5setupEv+0xb8>
  613a64:	e1a00004 	mov	r0, r4
  613a68:	ebf5f515 	bl	390ec4 <_ZN12StateMachine8getStateEv>
  613a6c:	ebfec961 	bl	5c5ff8 <_ZN3glf11DynamicCastI16GSCustomShopMenu9StateBaseEEPT_PT0_>
  613a70:	e3500000 	cmp	r0, #0	; 0x0
  613a74:	08bd8070 	popeq	{r4, r5, r6, pc}
  613a78:	e8bd4070 	pop	{r4, r5, r6, lr}
  613a7c:	eaf6af68 	b	3bf824 <_ZN16GSCustomShopMenu13askForClosingEv>
  613a80:	e1a00004 	mov	r0, r4
  613a84:	ebf5f50e 	bl	390ec4 <_ZN12StateMachine8getStateEv>
  613a88:	eb000a2c 	bl	616340 <_ZN3glf11DynamicCastI16GSWeaponShopMenu9StateBaseEEPT_PT0_>
  613a8c:	e3500000 	cmp	r0, #0	; 0x0
  613a90:	0a000006 	beq	613ab0 <_ZN14ScriptCommands15SystemCloseMenu5setupEv+0xe8>
  613a94:	e1a00004 	mov	r0, r4
  613a98:	ebf5f509 	bl	390ec4 <_ZN12StateMachine8getStateEv>
  613a9c:	eb000a27 	bl	616340 <_ZN3glf11DynamicCastI16GSWeaponShopMenu9StateBaseEEPT_PT0_>
  613aa0:	e3500000 	cmp	r0, #0	; 0x0
  613aa4:	08bd8070 	popeq	{r4, r5, r6, pc}
  613aa8:	e8bd4070 	pop	{r4, r5, r6, lr}
  613aac:	eaf6d504 	b	3c8ec4 <_ZN16GSWeaponShopMenu13askForClosingEv>
  613ab0:	e1a00004 	mov	r0, r4
  613ab4:	ebf5f502 	bl	390ec4 <_ZN12StateMachine8getStateEv>
  613ab8:	eb000a3b 	bl	6163ac <_ZN3glf11DynamicCastI15GSCarRentalMenu9StateBaseEEPT_PT0_>
  613abc:	e3500000 	cmp	r0, #0	; 0x0
  613ac0:	08bd8070 	popeq	{r4, r5, r6, pc}
  613ac4:	e1a00004 	mov	r0, r4
  613ac8:	ebf5f4fd 	bl	390ec4 <_ZN12StateMachine8getStateEv>
  613acc:	eb000a36 	bl	6163ac <_ZN3glf11DynamicCastI15GSCarRentalMenu9StateBaseEEPT_PT0_>
  613ad0:	e3500000 	cmp	r0, #0	; 0x0
  613ad4:	08bd8070 	popeq	{r4, r5, r6, pc}
  613ad8:	e8bd4070 	pop	{r4, r5, r6, lr}
  613adc:	eaf69b49 	b	3ba808 <_ZN15GSCarRentalMenu13askForClosingEv>
  613ae0:	00716d1c 	.word	0x00716d1c

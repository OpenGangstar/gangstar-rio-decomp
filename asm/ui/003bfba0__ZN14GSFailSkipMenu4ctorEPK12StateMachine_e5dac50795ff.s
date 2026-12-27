/* _ZN14GSFailSkipMenu4ctorEPK12StateMachine
 * GSFailSkipMenu::ctor(StateMachine const*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 30150
 * Address: 0x003bfba0  Size: 0x1e4
 * Instruction mode: ARM
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:GSFailSkipMenu
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 30150
 * Status: analysis listing
 */

003bfba0 <_ZN14GSFailSkipMenu4ctorEPK12StateMachine>:
  3bfba0:	e92d4ff0 	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
  3bfba4:	e59f41bc 	ldr	r4, [pc, #444]	; 3bfd68 <_ZN14GSFailSkipMenu4ctorEPK12StateMachine+0x1c8>
  3bfba8:	e59f31bc 	ldr	r3, [pc, #444]	; 3bfd6c <_ZN14GSFailSkipMenu4ctorEPK12StateMachine+0x1cc>
  3bfbac:	e24ddd11 	sub	sp, sp, #1088	; 0x440
  3bfbb0:	e08f4004 	add	r4, pc, r4
  3bfbb4:	e59f51b4 	ldr	r5, [pc, #436]	; 3bfd70 <_ZN14GSFailSkipMenu4ctorEPK12StateMachine+0x1d0>
  3bfbb8:	e24dd004 	sub	sp, sp, #4	; 0x4
  3bfbbc:	e1a0b000 	mov	fp, r0
  3bfbc0:	e7943003 	ldr	r3, [r4, r3]
  3bfbc4:	e7942005 	ldr	r2, [r4, r5]
  3bfbc8:	e5933000 	ldr	r3, [r3]
  3bfbcc:	e5922000 	ldr	r2, [r2]
  3bfbd0:	e3530000 	cmp	r3, #0	; 0x0
  3bfbd4:	e58d243c 	str	r2, [sp, #1084]
  3bfbd8:	0a000002 	beq	3bfbe8 <_ZN14GSFailSkipMenu4ctorEPK12StateMachine+0x48>
  3bfbdc:	e5d3310e 	ldrb	r3, [r3, #270]
  3bfbe0:	e3530000 	cmp	r3, #0	; 0x0
  3bfbe4:	1a000039 	bne	3bfcd0 <_ZN14GSFailSkipMenu4ctorEPK12StateMachine+0x130>
  3bfbe8:	e59f3184 	ldr	r3, [pc, #388]	; 3bfd74 <_ZN14GSFailSkipMenu4ctorEPK12StateMachine+0x1d4>
  3bfbec:	e3a09001 	mov	r9, #1	; 0x1
  3bfbf0:	e7942003 	ldr	r2, [r4, r3]
  3bfbf4:	e59f317c 	ldr	r3, [pc, #380]	; 3bfd78 <_ZN14GSFailSkipMenu4ctorEPK12StateMachine+0x1d8>
  3bfbf8:	e5920000 	ldr	r0, [r2]
  3bfbfc:	e7943003 	ldr	r3, [r4, r3]
  3bfc00:	e5c39000 	strb	r9, [r3]
  3bfc04:	eb05be63 	bl	52f598 <_ZN15TouchScreenBase5clearEv>
  3bfc08:	ebff4404 	bl	390c20 <_ZN13ScriptManager11getInstanceEv>
  3bfc0c:	eb0655d3 	bl	555360 <_ZN13ScriptManager5pauseEv>
  3bfc10:	ebff2bb8 	bl	38aaf8 <_ZN11CHudManager11getInstanceEv>
  3bfc14:	eb018c6f 	bl	422dd8 <_ZN11CHudManager4hideEv>
  3bfc18:	ebff437b 	bl	390a0c <_ZN7MenuMgr11getInstanceEv>
  3bfc1c:	e5903004 	ldr	r3, [r0, #4]
  3bfc20:	e3530000 	cmp	r3, #0	; 0x0
  3bfc24:	0a000021 	beq	3bfcb0 <_ZN14GSFailSkipMenu4ctorEPK12StateMachine+0x110>
  3bfc28:	eb02849b 	bl	460e9c <_ZN12StoryManager11getInstanceEv>
  3bfc2c:	e5906004 	ldr	r6, [r0, #4]
  3bfc30:	e1a00006 	mov	r0, r6
  3bfc34:	ebff435c 	bl	3909ac <_ZN7Mission6decodeEv>
  3bfc38:	e59f213c 	ldr	r2, [pc, #316]	; 3bfd7c <_ZN14GSFailSkipMenu4ctorEPK12StateMachine+0x1dc>
  3bfc3c:	e3073aec 	movw	r3, #31468	; 0x7aec
  3bfc40:	e3031091 	movw	r1, #12433	; 0x3091
  3bfc44:	e3403001 	movt	r3, #1	; 0x1
  3bfc48:	e5967038 	ldr	r7, [r6, #56]
  3bfc4c:	e794a002 	ldr	sl, [r4, r2]
  3bfc50:	e59a2000 	ldr	r2, [sl]
  3bfc54:	e7920003 	ldr	r0, [r2, r3]
  3bfc58:	eb00a133 	bl	3e812c <_ZN15ShopItemManager17getShopItemByNameEi>
  3bfc5c:	e3570000 	cmp	r7, #0	; 0x0
  3bfc60:	e5908008 	ldr	r8, [r0, #8]
  3bfc64:	da00001c 	ble	3bfcdc <_ZN14GSFailSkipMenu4ctorEPK12StateMachine+0x13c>
  3bfc68:	e3a03000 	mov	r3, #0	; 0x0
  3bfc6c:	e58b3004 	str	r3, [fp, #4]
  3bfc70:	e3073ae8 	movw	r3, #31464	; 0x7ae8
  3bfc74:	e59a2000 	ldr	r2, [sl]
  3bfc78:	e3403001 	movt	r3, #1	; 0x1
  3bfc7c:	e3031242 	movw	r1, #12866	; 0x3242
  3bfc80:	e28d6010 	add	r6, sp, #16	; 0x10
  3bfc84:	e7920003 	ldr	r0, [r2, r3]
  3bfc88:	e246600c 	sub	r6, r6, #12	; 0xc
  3bfc8c:	eb05922d 	bl	524548 <_ZNK13StringManager9getStringEi>
  3bfc90:	e1a02007 	mov	r2, r7
  3bfc94:	e1a01000 	mov	r1, r0
  3bfc98:	e1a00006 	mov	r0, r6
  3bfc9c:	ebfec55a 	bl	37120c <_ZN3glf11GlobalsBaseD1Ev-0x33c>
  3bfca0:	ebff4359 	bl	390a0c <_ZN7MenuMgr11getInstanceEv>
  3bfca4:	e1a01006 	mov	r1, r6
  3bfca8:	e5900004 	ldr	r0, [r0, #4]
  3bfcac:	eb07fd05 	bl	5bf0c8 <_ZN16InGameTextLayout18showMissionSkipBoxEPKc>
  3bfcb0:	e7943005 	ldr	r3, [r4, r5]
  3bfcb4:	e59d243c 	ldr	r2, [sp, #1084]
  3bfcb8:	e5933000 	ldr	r3, [r3]
  3bfcbc:	e1520003 	cmp	r2, r3
  3bfcc0:	1a000027 	bne	3bfd64 <_ZN14GSFailSkipMenu4ctorEPK12StateMachine+0x1c4>
  3bfcc4:	e28dd044 	add	sp, sp, #68	; 0x44
  3bfcc8:	e28ddb01 	add	sp, sp, #1024	; 0x400
  3bfccc:	e8bd8ff0 	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
  3bfcd0:	ebff434d 	bl	390a0c <_ZN7MenuMgr11getInstanceEv>
  3bfcd4:	eb0815e7 	bl	5c5478 <_ZN7MenuMgr15ApplyPostEffectEv>
  3bfcd8:	eaffffc2 	b	3bfbe8 <_ZN14GSFailSkipMenu4ctorEPK12StateMachine+0x48>
  3bfcdc:	e59f309c 	ldr	r3, [pc, #156]	; 3bfd80 <_ZN14GSFailSkipMenu4ctorEPK12StateMachine+0x1e0>
  3bfce0:	e7943003 	ldr	r3, [r4, r3]
  3bfce4:	e5930000 	ldr	r0, [r3]
  3bfce8:	eb03d591 	bl	4b5334 <_ZN6Player7getCashEv>
  3bfcec:	e1500008 	cmp	r0, r8
  3bfcf0:	aa000015 	bge	3bfd4c <_ZN14GSFailSkipMenu4ctorEPK12StateMachine+0x1ac>
  3bfcf4:	e3a03002 	mov	r3, #2	; 0x2
  3bfcf8:	e3076ae8 	movw	r6, #31464	; 0x7ae8
  3bfcfc:	e58b3004 	str	r3, [fp, #4]
  3bfd00:	e3406001 	movt	r6, #1	; 0x1
  3bfd04:	e59a3000 	ldr	r3, [sl]
  3bfd08:	e3031244 	movw	r1, #12868	; 0x3244
  3bfd0c:	e7930006 	ldr	r0, [r3, r6]
  3bfd10:	eb05920c 	bl	524548 <_ZNK13StringManager9getStringEi>
  3bfd14:	e1a02009 	mov	r2, r9
  3bfd18:	e1a01008 	mov	r1, r8
  3bfd1c:	e1a03009 	mov	r3, r9
  3bfd20:	e1a07000 	mov	r7, r0
  3bfd24:	e59a0000 	ldr	r0, [sl]
  3bfd28:	e7900006 	ldr	r0, [r0, r6]
  3bfd2c:	e28d6010 	add	r6, sp, #16	; 0x10
  3bfd30:	eb0592b3 	bl	524804 <_ZNK13StringManager12formatAmountEibb>
  3bfd34:	e246600c 	sub	r6, r6, #12	; 0xc
  3bfd38:	e1a01007 	mov	r1, r7
  3bfd3c:	e1a02000 	mov	r2, r0
  3bfd40:	e1a00006 	mov	r0, r6
  3bfd44:	ebfec530 	bl	37120c <_ZN3glf11GlobalsBaseD1Ev-0x33c>
  3bfd48:	eaffffd4 	b	3bfca0 <_ZN14GSFailSkipMenu4ctorEPK12StateMachine+0x100>
  3bfd4c:	e3076ae8 	movw	r6, #31464	; 0x7ae8
  3bfd50:	e58b9004 	str	r9, [fp, #4]
  3bfd54:	e3406001 	movt	r6, #1	; 0x1
  3bfd58:	e59a3000 	ldr	r3, [sl]
  3bfd5c:	e3031243 	movw	r1, #12867	; 0x3243
  3bfd60:	eaffffe9 	b	3bfd0c <_ZN14GSFailSkipMenu4ctorEPK12StateMachine+0x16c>
  3bfd64:	ebfec330 	bl	370a2c <_ZN3glf11GlobalsBaseD1Ev-0xb1c>
  3bfd68:	00ac58f4 	.word	0x00ac58f4
  3bfd6c:	000019f8 	.word	0x000019f8
  3bfd70:	00004038 	.word	0x00004038
  3bfd74:	00000654 	.word	0x00000654
  3bfd78:	00004b30 	.word	0x00004b30
  3bfd7c:	000047e0 	.word	0x000047e0
  3bfd80:	00003748 	.word	0x00003748

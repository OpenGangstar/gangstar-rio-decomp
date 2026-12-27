/* _ZN16GSWeaponShopMenu4ctorEPK12StateMachine
 * GSWeaponShopMenu::ctor(StateMachine const*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 13004
 * Address: 0x003c7a20  Size: 0x164
 * Instruction mode: ARM
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:GSWeaponShopMenu
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 13004
 * Status: analysis listing
 */

003c7a20 <_ZN16GSWeaponShopMenu4ctorEPK12StateMachine>:
  3c7a20:	e92d43f0 	push	{r4, r5, r6, r7, r8, r9, lr}
  3c7a24:	e59f4140 	ldr	r4, [pc, #320]	; 3c7b6c <_ZN16GSWeaponShopMenu4ctorEPK12StateMachine+0x14c>
  3c7a28:	e59f6140 	ldr	r6, [pc, #320]	; 3c7b70 <_ZN16GSWeaponShopMenu4ctorEPK12StateMachine+0x150>
  3c7a2c:	e24dd02c 	sub	sp, sp, #44	; 0x2c
  3c7a30:	e08f4004 	add	r4, pc, r4
  3c7a34:	e1a05000 	mov	r5, r0
  3c7a38:	e7943006 	ldr	r3, [r4, r6]
  3c7a3c:	e5937000 	ldr	r7, [r3]
  3c7a40:	ebff24f7 	bl	390e24 <_ZN13WeaponManager11getInstanceEv>
  3c7a44:	e5973000 	ldr	r3, [r7]
  3c7a48:	e1a08000 	mov	r8, r0
  3c7a4c:	e1a00007 	mov	r0, r7
  3c7a50:	e1a0e00f 	mov	lr, pc
  3c7a54:	e593f164 	ldr	pc, [r3, #356]
  3c7a58:	e5901050 	ldr	r1, [r0, #80]
  3c7a5c:	e1a00008 	mov	r0, r8
  3c7a60:	eb021697 	bl	44d4c4 <_ZN13WeaponManager23getStringIdFromMetatypeEi>
  3c7a64:	e59f3108 	ldr	r3, [pc, #264]	; 3c7b74 <_ZN16GSWeaponShopMenu4ctorEPK12StateMachine+0x154>
  3c7a68:	e7943003 	ldr	r3, [r4, r3]
  3c7a6c:	e5830000 	str	r0, [r3]
  3c7a70:	ebff246a 	bl	390c20 <_ZN13ScriptManager11getInstanceEv>
  3c7a74:	eb063639 	bl	555360 <_ZN13ScriptManager5pauseEv>
  3c7a78:	ebff0c1e 	bl	38aaf8 <_ZN11CHudManager11getInstanceEv>
  3c7a7c:	eb016cf7 	bl	422e60 <_ZN11CHudManager4lockEv>
  3c7a80:	ebff0c1c 	bl	38aaf8 <_ZN11CHudManager11getInstanceEv>
  3c7a84:	eb016cd3 	bl	422dd8 <_ZN11CHudManager4hideEv>
  3c7a88:	e59f30e8 	ldr	r3, [pc, #232]	; 3c7b78 <_ZN16GSWeaponShopMenu4ctorEPK12StateMachine+0x158>
  3c7a8c:	e7943003 	ldr	r3, [r4, r3]
  3c7a90:	e5930000 	ldr	r0, [r3]
  3c7a94:	eb059ebf 	bl	52f598 <_ZN15TouchScreenBase5clearEv>
  3c7a98:	ebff0c16 	bl	38aaf8 <_ZN11CHudManager11getInstanceEv>
  3c7a9c:	eb017337 	bl	424780 <_ZN11CHudManager16deactivateScreenEv>
  3c7aa0:	ebff23d9 	bl	390a0c <_ZN7MenuMgr11getInstanceEv>
  3c7aa4:	e3a01001 	mov	r1, #1	; 0x1
  3c7aa8:	eb07f7ad 	bl	5c5964 <_ZN7MenuMgr13EnterShopMenuEb>
  3c7aac:	ebff7b2e 	bl	3a676c <_ZN7DayTime3GetEv>
  3c7ab0:	e59f30c4 	ldr	r3, [pc, #196]	; 3c7b7c <_ZN16GSWeaponShopMenu4ctorEPK12StateMachine+0x15c>
  3c7ab4:	e3a02000 	mov	r2, #0	; 0x0
  3c7ab8:	e7943003 	ldr	r3, [r4, r3]
  3c7abc:	e1c081d0 	ldrd	r8, [r0, #16]
  3c7ac0:	e1c581f0 	strd	r8, [r5, #16]
  3c7ac4:	e5c02034 	strb	r2, [r0, #52]
  3c7ac8:	e5d33000 	ldrb	r3, [r3]
  3c7acc:	e1530002 	cmp	r3, r2
  3c7ad0:	0a00001a 	beq	3c7b40 <_ZN16GSWeaponShopMenu4ctorEPK12StateMachine+0x120>
  3c7ad4:	e7943006 	ldr	r3, [r4, r6]
  3c7ad8:	e5932000 	ldr	r2, [r3]
  3c7adc:	e5922700 	ldr	r2, [r2, #1792]
  3c7ae0:	e59220b0 	ldr	r2, [r2, #176]
  3c7ae4:	e585201c 	str	r2, [r5, #28]
  3c7ae8:	e5932000 	ldr	r2, [r3]
  3c7aec:	e5922700 	ldr	r2, [r2, #1792]
  3c7af0:	e59220b4 	ldr	r2, [r2, #180]
  3c7af4:	e5852020 	str	r2, [r5, #32]
  3c7af8:	e5932000 	ldr	r2, [r3]
  3c7afc:	e5922700 	ldr	r2, [r2, #1792]
  3c7b00:	e59220b8 	ldr	r2, [r2, #184]
  3c7b04:	e5852024 	str	r2, [r5, #36]
  3c7b08:	e5932000 	ldr	r2, [r3]
  3c7b0c:	e5922700 	ldr	r2, [r2, #1792]
  3c7b10:	e59220bc 	ldr	r2, [r2, #188]
  3c7b14:	e5852028 	str	r2, [r5, #40]
  3c7b18:	e5932000 	ldr	r2, [r3]
  3c7b1c:	e5922700 	ldr	r2, [r2, #1792]
  3c7b20:	e59220c0 	ldr	r2, [r2, #192]
  3c7b24:	e585202c 	str	r2, [r5, #44]
  3c7b28:	e5933000 	ldr	r3, [r3]
  3c7b2c:	e5933700 	ldr	r3, [r3, #1792]
  3c7b30:	e59330c4 	ldr	r3, [r3, #196]
  3c7b34:	e5853030 	str	r3, [r5, #48]
  3c7b38:	e28dd02c 	add	sp, sp, #44	; 0x2c
  3c7b3c:	e8bd83f0 	pop	{r4, r5, r6, r7, r8, r9, pc}
  3c7b40:	ebff247a 	bl	390d30 <_ZN12SoundManager11getInstanceEv>
  3c7b44:	e59f2034 	ldr	r2, [pc, #52]	; 3c7b80 <_ZN16GSWeaponShopMenu4ctorEPK12StateMachine+0x160>
  3c7b48:	e3a03001 	mov	r3, #1	; 0x1
  3c7b4c:	e1a0700d 	mov	r7, sp
  3c7b50:	e08f2002 	add	r2, pc, r2
  3c7b54:	e1a01000 	mov	r1, r0
  3c7b58:	e1a0000d 	mov	r0, sp
  3c7b5c:	eb01498f 	bl	41a1a0 <_ZSt22__uninitialized_move_aIPN6glitch5scene15SLodSegmentInfoES3_NS0_4core10SAllocatorIS2_LNS0_6memory13E_MEMORY_HINTE0EEEET0_T_SA_S9_RT1_+0x1988>
  3c7b60:	e1a0000d 	mov	r0, sp
  3c7b64:	eb154323 	bl	9187f8 <_ZN3vox13EmitterHandleD1Ev>
  3c7b68:	eaffffd9 	b	3c7ad4 <_ZN16GSWeaponShopMenu4ctorEPK12StateMachine+0xb4>
  3c7b6c:	00abda74 	.word	0x00abda74
  3c7b70:	00003748 	.word	0x00003748
  3c7b74:	00003128 	.word	0x00003128
  3c7b78:	00000654 	.word	0x00000654
  3c7b7c:	00003d30 	.word	0x00003d30
  3c7b80:	00965820 	.word	0x00965820

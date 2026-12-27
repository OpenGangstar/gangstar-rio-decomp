/* _ZN12GSBustedMenu4ctorEPK12StateMachine
 * GSBustedMenu::ctor(StateMachine const*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 20219
 * Address: 0x003b9b48  Size: 0xf4
 * Instruction mode: ARM
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:GSBustedMenu
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 20219
 * Status: analysis listing
 */

003b9b48 <_ZN12GSBustedMenu4ctorEPK12StateMachine>:
  3b9b48:	e92d4070 	push	{r4, r5, r6, lr}
  3b9b4c:	e59f40cc 	ldr	r4, [pc, #204]	; 3b9c20 <_ZN12GSBustedMenu4ctorEPK12StateMachine+0xd8>
  3b9b50:	e59f30cc 	ldr	r3, [pc, #204]	; 3b9c24 <_ZN12GSBustedMenu4ctorEPK12StateMachine+0xdc>
  3b9b54:	e08f4004 	add	r4, pc, r4
  3b9b58:	e7943003 	ldr	r3, [r4, r3]
  3b9b5c:	e5933000 	ldr	r3, [r3]
  3b9b60:	e3530000 	cmp	r3, #0	; 0x0
  3b9b64:	0a000002 	beq	3b9b74 <_ZN12GSBustedMenu4ctorEPK12StateMachine+0x2c>
  3b9b68:	e5d3310e 	ldrb	r3, [r3, #270]
  3b9b6c:	e3530000 	cmp	r3, #0	; 0x0
  3b9b70:	1a000025 	bne	3b9c0c <_ZN12GSBustedMenu4ctorEPK12StateMachine+0xc4>
  3b9b74:	e59f30ac 	ldr	r3, [pc, #172]	; 3b9c28 <_ZN12GSBustedMenu4ctorEPK12StateMachine+0xe0>
  3b9b78:	e7942003 	ldr	r2, [r4, r3]
  3b9b7c:	e59f30a8 	ldr	r3, [pc, #168]	; 3b9c2c <_ZN12GSBustedMenu4ctorEPK12StateMachine+0xe4>
  3b9b80:	e5920000 	ldr	r0, [r2]
  3b9b84:	e3a02001 	mov	r2, #1	; 0x1
  3b9b88:	e7943003 	ldr	r3, [r4, r3]
  3b9b8c:	e5c32000 	strb	r2, [r3]
  3b9b90:	eb05d680 	bl	52f598 <_ZN15TouchScreenBase5clearEv>
  3b9b94:	ebff5c21 	bl	390c20 <_ZN13ScriptManager11getInstanceEv>
  3b9b98:	eb066df0 	bl	555360 <_ZN13ScriptManager5pauseEv>
  3b9b9c:	ebff43d5 	bl	38aaf8 <_ZN11CHudManager11getInstanceEv>
  3b9ba0:	eb01a48c 	bl	422dd8 <_ZN11CHudManager4hideEv>
  3b9ba4:	ebff5b98 	bl	390a0c <_ZN7MenuMgr11getInstanceEv>
  3b9ba8:	e5903004 	ldr	r3, [r0, #4]
  3b9bac:	e3530000 	cmp	r3, #0	; 0x0
  3b9bb0:	0a000018 	beq	3b9c18 <_ZN12GSBustedMenu4ctorEPK12StateMachine+0xd0>
  3b9bb4:	ebff5b94 	bl	390a0c <_ZN7MenuMgr11getInstanceEv>
  3b9bb8:	e59f5070 	ldr	r5, [pc, #112]	; 3b9c30 <_ZN12GSBustedMenu4ctorEPK12StateMachine+0xe8>
  3b9bbc:	e5906004 	ldr	r6, [r0, #4]
  3b9bc0:	ebff5c97 	bl	390e24 <_ZN13WeaponManager11getInstanceEv>
  3b9bc4:	e7943005 	ldr	r3, [r4, r5]
  3b9bc8:	e5931000 	ldr	r1, [r3]
  3b9bcc:	eb0249aa 	bl	44c27c <_ZN13WeaponManager28getKeepWeaponsWhenBustedCostEP6Player>
  3b9bd0:	e59f305c 	ldr	r3, [pc, #92]	; 3b9c34 <_ZN12GSBustedMenu4ctorEPK12StateMachine+0xec>
  3b9bd4:	e30310f0 	movw	r1, #12528	; 0x30f0
  3b9bd8:	e7943003 	ldr	r3, [r4, r3]
  3b9bdc:	e5932000 	ldr	r2, [r3]
  3b9be0:	e0802002 	add	r2, r0, r2
  3b9be4:	e1a00006 	mov	r0, r6
  3b9be8:	eb0812ca 	bl	5be718 <_ZN16InGameTextLayout12showBribeBoxEii>
  3b9bec:	e59f3044 	ldr	r3, [pc, #68]	; 3b9c38 <_ZN12GSBustedMenu4ctorEPK12StateMachine+0xf0>
  3b9bf0:	e7942005 	ldr	r2, [r4, r5]
  3b9bf4:	e7943003 	ldr	r3, [r4, r3]
  3b9bf8:	e5920000 	ldr	r0, [r2]
  3b9bfc:	e3a02000 	mov	r2, #0	; 0x0
  3b9c00:	e5c32000 	strb	r2, [r3]
  3b9c04:	e8bd4070 	pop	{r4, r5, r6, lr}
  3b9c08:	ea03f065 	b	4b5da4 <_ZN6Player9clearGotoEv>
  3b9c0c:	ebff5b7e 	bl	390a0c <_ZN7MenuMgr11getInstanceEv>
  3b9c10:	eb082e18 	bl	5c5478 <_ZN7MenuMgr15ApplyPostEffectEv>
  3b9c14:	eaffffd6 	b	3b9b74 <_ZN12GSBustedMenu4ctorEPK12StateMachine+0x2c>
  3b9c18:	e59f5010 	ldr	r5, [pc, #16]	; 3b9c30 <_ZN12GSBustedMenu4ctorEPK12StateMachine+0xe8>
  3b9c1c:	eafffff2 	b	3b9bec <_ZN12GSBustedMenu4ctorEPK12StateMachine+0xa4>
  3b9c20:	00acb950 	.word	0x00acb950
  3b9c24:	000019f8 	.word	0x000019f8
  3b9c28:	00000654 	.word	0x00000654
  3b9c2c:	00004b30 	.word	0x00004b30
  3b9c30:	00003748 	.word	0x00003748
  3b9c34:	00004760 	.word	0x00004760
  3b9c38:	00003194 	.word	0x00003194

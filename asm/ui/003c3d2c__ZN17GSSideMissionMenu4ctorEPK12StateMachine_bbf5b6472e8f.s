/* _ZN17GSSideMissionMenu4ctorEPK12StateMachine
 * GSSideMissionMenu::ctor(StateMachine const*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 6452
 * Address: 0x003c3d2c  Size: 0xfc
 * Instruction mode: ARM
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:GSSideMissionMenu
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 6452
 * Status: analysis listing
 */

003c3d2c <_ZN17GSSideMissionMenu4ctorEPK12StateMachine>:
  3c3d2c:	e92d4070 	push	{r4, r5, r6, lr}
  3c3d30:	e59f40d8 	ldr	r4, [pc, #216]	; 3c3e10 <_ZN17GSSideMissionMenu4ctorEPK12StateMachine+0xe4>
  3c3d34:	e59f30d8 	ldr	r3, [pc, #216]	; 3c3e14 <_ZN17GSSideMissionMenu4ctorEPK12StateMachine+0xe8>
  3c3d38:	e1a05000 	mov	r5, r0
  3c3d3c:	e08f4004 	add	r4, pc, r4
  3c3d40:	e7943003 	ldr	r3, [r4, r3]
  3c3d44:	e5933000 	ldr	r3, [r3]
  3c3d48:	e3530000 	cmp	r3, #0	; 0x0
  3c3d4c:	0a000002 	beq	3c3d5c <_ZN17GSSideMissionMenu4ctorEPK12StateMachine+0x30>
  3c3d50:	e5d3310e 	ldrb	r3, [r3, #270]
  3c3d54:	e3530000 	cmp	r3, #0	; 0x0
  3c3d58:	1a000029 	bne	3c3e04 <_ZN17GSSideMissionMenu4ctorEPK12StateMachine+0xd8>
  3c3d5c:	e59f30b4 	ldr	r3, [pc, #180]	; 3c3e18 <_ZN17GSSideMissionMenu4ctorEPK12StateMachine+0xec>
  3c3d60:	e7942003 	ldr	r2, [r4, r3]
  3c3d64:	e59f30b0 	ldr	r3, [pc, #176]	; 3c3e1c <_ZN17GSSideMissionMenu4ctorEPK12StateMachine+0xf0>
  3c3d68:	e5920000 	ldr	r0, [r2]
  3c3d6c:	e3a02001 	mov	r2, #1	; 0x1
  3c3d70:	e7943003 	ldr	r3, [r4, r3]
  3c3d74:	e5c32000 	strb	r2, [r3]
  3c3d78:	eb05ae06 	bl	52f598 <_ZN15TouchScreenBase5clearEv>
  3c3d7c:	ebff33a7 	bl	390c20 <_ZN13ScriptManager11getInstanceEv>
  3c3d80:	eb064576 	bl	555360 <_ZN13ScriptManager5pauseEv>
  3c3d84:	ebff1b5b 	bl	38aaf8 <_ZN11CHudManager11getInstanceEv>
  3c3d88:	eb017c12 	bl	422dd8 <_ZN11CHudManager4hideEv>
  3c3d8c:	ebff331e 	bl	390a0c <_ZN7MenuMgr11getInstanceEv>
  3c3d90:	e5903004 	ldr	r3, [r0, #4]
  3c3d94:	e3530000 	cmp	r3, #0	; 0x0
  3c3d98:	0a00000b 	beq	3c3dcc <_ZN17GSSideMissionMenu4ctorEPK12StateMachine+0xa0>
  3c3d9c:	ebff331a 	bl	390a0c <_ZN7MenuMgr11getInstanceEv>
  3c3da0:	e59f3078 	ldr	r3, [pc, #120]	; 3c3e20 <_ZN17GSSideMissionMenu4ctorEPK12StateMachine+0xf4>
  3c3da4:	e7943003 	ldr	r3, [r4, r3]
  3c3da8:	e5932000 	ldr	r2, [r3]
  3c3dac:	e5923000 	ldr	r3, [r2]
  3c3db0:	e5906004 	ldr	r6, [r0, #4]
  3c3db4:	e1a00002 	mov	r0, r2
  3c3db8:	e1a0e00f 	mov	lr, pc
  3c3dbc:	e593f01c 	ldr	pc, [r3, #28]
  3c3dc0:	e1a01000 	mov	r1, r0
  3c3dc4:	e1a00006 	mov	r0, r6
  3c3dc8:	eb07ea18 	bl	5be630 <_ZN16InGameTextLayout14showConfirmBoxEi>
  3c3dcc:	e59f3050 	ldr	r3, [pc, #80]	; 3c3e24 <_ZN17GSSideMissionMenu4ctorEPK12StateMachine+0xf8>
  3c3dd0:	e7943003 	ldr	r3, [r4, r3]
  3c3dd4:	e5933000 	ldr	r3, [r3]
  3c3dd8:	e1a00003 	mov	r0, r3
  3c3ddc:	e5933000 	ldr	r3, [r3]
  3c3de0:	e1a0e00f 	mov	lr, pc
  3c3de4:	e593f140 	ldr	pc, [r3, #320]
  3c3de8:	e3500000 	cmp	r0, #0	; 0x0
  3c3dec:	e5850008 	str	r0, [r5, #8]
  3c3df0:	08bd8070 	popeq	{r4, r5, r6, pc}
  3c3df4:	e5903000 	ldr	r3, [r0]
  3c3df8:	e1a0e00f 	mov	lr, pc
  3c3dfc:	e593f0c4 	ldr	pc, [r3, #196]
  3c3e00:	e8bd8070 	pop	{r4, r5, r6, pc}
  3c3e04:	ebff3300 	bl	390a0c <_ZN7MenuMgr11getInstanceEv>
  3c3e08:	eb08059a 	bl	5c5478 <_ZN7MenuMgr15ApplyPostEffectEv>
  3c3e0c:	eaffffd2 	b	3c3d5c <_ZN17GSSideMissionMenu4ctorEPK12StateMachine+0x30>
  3c3e10:	00ac1768 	.word	0x00ac1768
  3c3e14:	000019f8 	.word	0x000019f8
  3c3e18:	00000654 	.word	0x00000654
  3c3e1c:	00004b30 	.word	0x00004b30
  3c3e20:	00002638 	.word	0x00002638
  3c3e24:	00003748 	.word	0x00003748

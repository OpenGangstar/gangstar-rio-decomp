/* _ZN12GSBustedMenu6updateEP12StateMachine
 * GSBustedMenu::update(StateMachine*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 21754
 * Address: 0x003b9cb8  Size: 0x284
 * Instruction mode: ARM
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:GSBustedMenu
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 21754
 * Status: analysis listing
 */

003b9cb8 <_ZN12GSBustedMenu6updateEP12StateMachine>:
  3b9cb8:	e92d40f0 	push	{r4, r5, r6, r7, lr}
  3b9cbc:	e59f4240 	ldr	r4, [pc, #576]	; 3b9f04 <_ZN12GSBustedMenu6updateEP12StateMachine+0x24c>
  3b9cc0:	e59f2240 	ldr	r2, [pc, #576]	; 3b9f08 <_ZN12GSBustedMenu6updateEP12StateMachine+0x250>
  3b9cc4:	e3073abc 	movw	r3, #31420	; 0x7abc
  3b9cc8:	e08f4004 	add	r4, pc, r4
  3b9ccc:	e3403001 	movt	r3, #1	; 0x1
  3b9cd0:	e24dd064 	sub	sp, sp, #100	; 0x64
  3b9cd4:	e7942002 	ldr	r2, [r4, r2]
  3b9cd8:	e5922000 	ldr	r2, [r2]
  3b9cdc:	e7923003 	ldr	r3, [r2, r3]
  3b9ce0:	e5935018 	ldr	r5, [r3, #24]
  3b9ce4:	e59510d8 	ldr	r1, [r5, #216]
  3b9ce8:	e3510000 	cmp	r1, #0	; 0x0
  3b9cec:	0a00007a 	beq	3b9edc <_ZN12GSBustedMenu6updateEP12StateMachine+0x224>
  3b9cf0:	e28d5054 	add	r5, sp, #84	; 0x54
  3b9cf4:	e1a00005 	mov	r0, r5
  3b9cf8:	eb0b7af8 	bl	6988e0 <_ZNK6glitch5scene10ISceneNode19getAbsolutePositionEv>
  3b9cfc:	e59f3208 	ldr	r3, [pc, #520]	; 3b9f0c <_ZN12GSBustedMenu6updateEP12StateMachine+0x254>
  3b9d00:	e59f2208 	ldr	r2, [pc, #520]	; 3b9f10 <_ZN12GSBustedMenu6updateEP12StateMachine+0x258>
  3b9d04:	e1a01005 	mov	r1, r5
  3b9d08:	e7943003 	ldr	r3, [r4, r3]
  3b9d0c:	e7940002 	ldr	r0, [r4, r2]
  3b9d10:	e5933000 	ldr	r3, [r3]
  3b9d14:	ed937a39 	flds	s14, [r3, #228]
  3b9d18:	edd37a35 	flds	s15, [r3, #212]
  3b9d1c:	eeb87ac7 	fsitos	s14, s14
  3b9d20:	eef87ae7 	fsitos	s15, s15
  3b9d24:	ee173a10 	fmrs	r3, s14
  3b9d28:	ee172a90 	fmrs	r2, s15
  3b9d2c:	eb00d47d 	bl	3eef28 <_ZN5World15UpdateStreamingERN6glitch4core8vector3dIfEEff>
  3b9d30:	ebff5b35 	bl	390a0c <_ZN7MenuMgr11getInstanceEv>
  3b9d34:	e5d030bc 	ldrb	r3, [r0, #188]
  3b9d38:	e3530000 	cmp	r3, #0	; 0x0
  3b9d3c:	1a000001 	bne	3b9d48 <_ZN12GSBustedMenu6updateEP12StateMachine+0x90>
  3b9d40:	e28dd064 	add	sp, sp, #100	; 0x64
  3b9d44:	e8bd80f0 	pop	{r4, r5, r6, r7, pc}
  3b9d48:	ebff5b2f 	bl	390a0c <_ZN7MenuMgr11getInstanceEv>
  3b9d4c:	e59030c0 	ldr	r3, [r0, #192]
  3b9d50:	e3530002 	cmp	r3, #2	; 0x2
  3b9d54:	0a000043 	beq	3b9e68 <_ZN12GSBustedMenu6updateEP12StateMachine+0x1b0>
  3b9d58:	ebff5bf4 	bl	390d30 <_ZN12SoundManager11getInstanceEv>
  3b9d5c:	e59f21b0 	ldr	r2, [pc, #432]	; 3b9f14 <_ZN12GSBustedMenu6updateEP12StateMachine+0x25c>
  3b9d60:	e59f51b0 	ldr	r5, [pc, #432]	; 3b9f18 <_ZN12GSBustedMenu6updateEP12StateMachine+0x260>
  3b9d64:	e3a03000 	mov	r3, #0	; 0x0
  3b9d68:	e08f2002 	add	r2, pc, r2
  3b9d6c:	e1a06003 	mov	r6, r3
  3b9d70:	e1a01000 	mov	r1, r0
  3b9d74:	e1a0000d 	mov	r0, sp
  3b9d78:	eb018108 	bl	41a1a0 <_ZSt22__uninitialized_move_aIPN6glitch5scene15SLodSegmentInfoES3_NS0_4core10SAllocatorIS2_LNS0_6memory13E_MEMORY_HINTE0EEEET0_T_SA_S9_RT1_+0x1988>
  3b9d7c:	e1a0000d 	mov	r0, sp
  3b9d80:	eb157a9c 	bl	9187f8 <_ZN3vox13EmitterHandleD1Ev>
  3b9d84:	ebff5c26 	bl	390e24 <_ZN13WeaponManager11getInstanceEv>
  3b9d88:	e7947005 	ldr	r7, [r4, r5]
  3b9d8c:	e1a02006 	mov	r2, r6
  3b9d90:	e5973000 	ldr	r3, [r7]
  3b9d94:	e5931700 	ldr	r1, [r3, #1792]
  3b9d98:	eb0244b4 	bl	44b070 <_ZN13WeaponManager24lockWeaponInCarryingListER11WeaponInfosb>
  3b9d9c:	e5970000 	ldr	r0, [r7]
  3b9da0:	e1a01006 	mov	r1, r6
  3b9da4:	eb03edc7 	bl	4b54c8 <_ZN6Player8setArmorEi>
  3b9da8:	e5973000 	ldr	r3, [r7]
  3b9dac:	e1a01006 	mov	r1, r6
  3b9db0:	e583660c 	str	r6, [r3, #1548]
  3b9db4:	e5973000 	ldr	r3, [r7]
  3b9db8:	e1a00003 	mov	r0, r3
  3b9dbc:	e5933000 	ldr	r3, [r3]
  3b9dc0:	e1a0e00f 	mov	lr, pc
  3b9dc4:	e593f204 	ldr	pc, [r3, #516]
  3b9dc8:	e59f314c 	ldr	r3, [pc, #332]	; 3b9f1c <_ZN12GSBustedMenu6updateEP12StateMachine+0x264>
  3b9dcc:	e59f214c 	ldr	r2, [pc, #332]	; 3b9f20 <_ZN12GSBustedMenu6updateEP12StateMachine+0x268>
  3b9dd0:	e7943003 	ldr	r3, [r4, r3]
  3b9dd4:	e7942002 	ldr	r2, [r4, r2]
  3b9dd8:	e5d33000 	ldrb	r3, [r3]
  3b9ddc:	e5c26000 	strb	r6, [r2]
  3b9de0:	e1530006 	cmp	r3, r6
  3b9de4:	03a02001 	moveq	r2, #1	; 0x1
  3b9de8:	05973000 	ldreq	r3, [r7]
  3b9dec:	05c32af2 	strbeq	r2, [r3, #2802]
  3b9df0:	e30d38f1 	movw	r3, #55537	; 0xd8f1
  3b9df4:	e59f2128 	ldr	r2, [pc, #296]	; 3b9f24 <_ZN12GSBustedMenu6updateEP12StateMachine+0x26c>
  3b9df8:	e34f3fff 	movt	r3, #65535	; 0xffff
  3b9dfc:	e7942002 	ldr	r2, [r4, r2]
  3b9e00:	e5823000 	str	r3, [r2]
  3b9e04:	ebff5b00 	bl	390a0c <_ZN7MenuMgr11getInstanceEv>
  3b9e08:	e59f2118 	ldr	r2, [pc, #280]	; 3b9f28 <_ZN12GSBustedMenu6updateEP12StateMachine+0x270>
  3b9e0c:	e3a03000 	mov	r3, #0	; 0x0
  3b9e10:	e7942002 	ldr	r2, [r4, r2]
  3b9e14:	e5c030f8 	strb	r3, [r0, #248]
  3b9e18:	e5c030bc 	strb	r3, [r0, #188]
  3b9e1c:	e58030c0 	str	r3, [r0, #192]
  3b9e20:	e5823000 	str	r3, [r2]
  3b9e24:	ebff4333 	bl	38aaf8 <_ZN11CHudManager11getInstanceEv>
  3b9e28:	eb01aa50 	bl	424770 <_ZN11CHudManager14activateScreenEv>
  3b9e2c:	e7944005 	ldr	r4, [r4, r5]
  3b9e30:	e3a01001 	mov	r1, #1	; 0x1
  3b9e34:	e5943000 	ldr	r3, [r4]
  3b9e38:	e1a00003 	mov	r0, r3
  3b9e3c:	e5933000 	ldr	r3, [r3]
  3b9e40:	e1a0e00f 	mov	lr, pc
  3b9e44:	e593f120 	ldr	pc, [r3, #288]
  3b9e48:	e5943000 	ldr	r3, [r4]
  3b9e4c:	e1a00003 	mov	r0, r3
  3b9e50:	e5933000 	ldr	r3, [r3]
  3b9e54:	e1a0e00f 	mov	lr, pc
  3b9e58:	e593f0c4 	ldr	pc, [r3, #196]
  3b9e5c:	ebff5c1e 	bl	390edc <_ZN12StateMachine11getInstanceEv>
  3b9e60:	ebffb166 	bl	3a6400 <_ZN12StateMachine8popStateEv>
  3b9e64:	eaffffb5 	b	3b9d40 <_ZN12GSBustedMenu6updateEP12StateMachine+0x88>
  3b9e68:	ebff5bb0 	bl	390d30 <_ZN12SoundManager11getInstanceEv>
  3b9e6c:	e59f20b8 	ldr	r2, [pc, #184]	; 3b9f2c <_ZN12GSBustedMenu6updateEP12StateMachine+0x274>
  3b9e70:	e28d7028 	add	r7, sp, #40	; 0x28
  3b9e74:	e59f509c 	ldr	r5, [pc, #156]	; 3b9f18 <_ZN12GSBustedMenu6updateEP12StateMachine+0x260>
  3b9e78:	e08f2002 	add	r2, pc, r2
  3b9e7c:	e3a03000 	mov	r3, #0	; 0x0
  3b9e80:	e1a06003 	mov	r6, r3
  3b9e84:	e1a01000 	mov	r1, r0
  3b9e88:	e1a00007 	mov	r0, r7
  3b9e8c:	eb0180c3 	bl	41a1a0 <_ZSt22__uninitialized_move_aIPN6glitch5scene15SLodSegmentInfoES3_NS0_4core10SAllocatorIS2_LNS0_6memory13E_MEMORY_HINTE0EEEET0_T_SA_S9_RT1_+0x1988>
  3b9e90:	e1a00007 	mov	r0, r7
  3b9e94:	eb157a57 	bl	9187f8 <_ZN3vox13EmitterHandleD1Ev>
  3b9e98:	e7947005 	ldr	r7, [r4, r5]
  3b9e9c:	e1a01006 	mov	r1, r6
  3b9ea0:	e5973000 	ldr	r3, [r7]
  3b9ea4:	e1a00003 	mov	r0, r3
  3b9ea8:	e5933000 	ldr	r3, [r3]
  3b9eac:	e1a0e00f 	mov	lr, pc
  3b9eb0:	e593f204 	ldr	pc, [r3, #516]
  3b9eb4:	e5973000 	ldr	r3, [r7]
  3b9eb8:	e5c36af1 	strb	r6, [r3, #2801]
  3b9ebc:	ebff5c28 	bl	390f64 <_ZN18WantedLevelManager11getInstanceEv>
  3b9ec0:	e1a01006 	mov	r1, r6
  3b9ec4:	eb025d9e 	bl	451544 <_ZN18WantedLevelManager16forceWantedLevelEi>
  3b9ec8:	e59f3054 	ldr	r3, [pc, #84]	; 3b9f24 <_ZN12GSBustedMenu6updateEP12StateMachine+0x26c>
  3b9ecc:	e3a02e7d 	mov	r2, #2000	; 0x7d0
  3b9ed0:	e7943003 	ldr	r3, [r4, r3]
  3b9ed4:	e5832000 	str	r2, [r3]
  3b9ed8:	eaffffc9 	b	3b9e04 <_ZN12GSBustedMenu6updateEP12StateMachine+0x14c>
  3b9edc:	e59f004c 	ldr	r0, [pc, #76]	; 3b9f30 <_ZN12GSBustedMenu6updateEP12StateMachine+0x278>
  3b9ee0:	e3a010a6 	mov	r1, #166	; 0xa6
  3b9ee4:	e59f2048 	ldr	r2, [pc, #72]	; 3b9f34 <_ZN12GSBustedMenu6updateEP12StateMachine+0x27c>
  3b9ee8:	e59f3048 	ldr	r3, [pc, #72]	; 3b9f38 <_ZN12GSBustedMenu6updateEP12StateMachine+0x280>
  3b9eec:	e08f0000 	add	r0, pc, r0
  3b9ef0:	e08f2002 	add	r2, pc, r2
  3b9ef4:	e08f3003 	add	r3, pc, r3
  3b9ef8:	ebfedd20 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  3b9efc:	e59510d8 	ldr	r1, [r5, #216]
  3b9f00:	eaffff7a 	b	3b9cf0 <_ZN12GSBustedMenu6updateEP12StateMachine+0x38>
  3b9f04:	00acb7dc 	.word	0x00acb7dc
  3b9f08:	000047e0 	.word	0x000047e0
  3b9f0c:	000019f8 	.word	0x000019f8
  3b9f10:	000025b4 	.word	0x000025b4
  3b9f14:	009735a4 	.word	0x009735a4
  3b9f18:	00003748 	.word	0x00003748
  3b9f1c:	00004190 	.word	0x00004190
  3b9f20:	00003194 	.word	0x00003194
  3b9f24:	00000b0c 	.word	0x00000b0c
  3b9f28:	0000336c 	.word	0x0000336c
  3b9f2c:	0097348c 	.word	0x0097348c
  3b9f30:	0096fea8 	.word	0x0096fea8
  3b9f34:	00978db4 	.word	0x00978db4
  3b9f38:	0096fedc 	.word	0x0096fedc

/* _ZN17GSSideMissionMenu6updateEP12StateMachine
 * GSSideMissionMenu::update(StateMachine*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 10225
 * Address: 0x003c3e54  Size: 0xc0
 * Instruction mode: ARM
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:GSSideMissionMenu
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 10225
 * Status: analysis listing
 */

003c3e54 <_ZN17GSSideMissionMenu6updateEP12StateMachine>:
  3c3e54:	e92d4010 	push	{r4, lr}
  3c3e58:	e24dd050 	sub	sp, sp, #80	; 0x50
  3c3e5c:	ebff32ea 	bl	390a0c <_ZN7MenuMgr11getInstanceEv>
  3c3e60:	e5d030bc 	ldrb	r3, [r0, #188]
  3c3e64:	e3530000 	cmp	r3, #0	; 0x0
  3c3e68:	1a000001 	bne	3c3e74 <_ZN17GSSideMissionMenu6updateEP12StateMachine+0x20>
  3c3e6c:	e28dd050 	add	sp, sp, #80	; 0x50
  3c3e70:	e8bd8010 	pop	{r4, pc}
  3c3e74:	ebff32e4 	bl	390a0c <_ZN7MenuMgr11getInstanceEv>
  3c3e78:	e59030c0 	ldr	r3, [r0, #192]
  3c3e7c:	e3530002 	cmp	r3, #2	; 0x2
  3c3e80:	0a000013 	beq	3c3ed4 <_ZN17GSSideMissionMenu6updateEP12StateMachine+0x80>
  3c3e84:	ebff33a9 	bl	390d30 <_ZN12SoundManager11getInstanceEv>
  3c3e88:	e59f207c 	ldr	r2, [pc, #124]	; 3c3f0c <_ZN17GSSideMissionMenu6updateEP12StateMachine+0xb8>
  3c3e8c:	e3a03000 	mov	r3, #0	; 0x0
  3c3e90:	e1a0400d 	mov	r4, sp
  3c3e94:	e08f2002 	add	r2, pc, r2
  3c3e98:	e1a01000 	mov	r1, r0
  3c3e9c:	e1a0000d 	mov	r0, sp
  3c3ea0:	eb0158be 	bl	41a1a0 <_ZSt22__uninitialized_move_aIPN6glitch5scene15SLodSegmentInfoES3_NS0_4core10SAllocatorIS2_LNS0_6memory13E_MEMORY_HINTE0EEEET0_T_SA_S9_RT1_+0x1988>
  3c3ea4:	e1a0000d 	mov	r0, sp
  3c3ea8:	eb155252 	bl	9187f8 <_ZN3vox13EmitterHandleD1Ev>
  3c3eac:	e3a00001 	mov	r0, #1	; 0x1
  3c3eb0:	eb02e37b 	bl	47cca4 <_ZN18SideMissionManager4stopEb>
  3c3eb4:	ebff3408 	bl	390edc <_ZN12StateMachine11getInstanceEv>
  3c3eb8:	ebff8950 	bl	3a6400 <_ZN12StateMachine8popStateEv>
  3c3ebc:	ebff32d2 	bl	390a0c <_ZN7MenuMgr11getInstanceEv>
  3c3ec0:	e3a03000 	mov	r3, #0	; 0x0
  3c3ec4:	e5c030f8 	strb	r3, [r0, #248]
  3c3ec8:	e5c030bc 	strb	r3, [r0, #188]
  3c3ecc:	e58030c0 	str	r3, [r0, #192]
  3c3ed0:	eaffffe5 	b	3c3e6c <_ZN17GSSideMissionMenu6updateEP12StateMachine+0x18>
  3c3ed4:	ebff3395 	bl	390d30 <_ZN12SoundManager11getInstanceEv>
  3c3ed8:	e59f2030 	ldr	r2, [pc, #48]	; 3c3f10 <_ZN17GSSideMissionMenu6updateEP12StateMachine+0xbc>
  3c3edc:	e28d4028 	add	r4, sp, #40	; 0x28
  3c3ee0:	e3a03000 	mov	r3, #0	; 0x0
  3c3ee4:	e08f2002 	add	r2, pc, r2
  3c3ee8:	e1a01000 	mov	r1, r0
  3c3eec:	e1a00004 	mov	r0, r4
  3c3ef0:	eb0158aa 	bl	41a1a0 <_ZSt22__uninitialized_move_aIPN6glitch5scene15SLodSegmentInfoES3_NS0_4core10SAllocatorIS2_LNS0_6memory13E_MEMORY_HINTE0EEEET0_T_SA_S9_RT1_+0x1988>
  3c3ef4:	e1a00004 	mov	r0, r4
  3c3ef8:	eb15523e 	bl	9187f8 <_ZN3vox13EmitterHandleD1Ev>
  3c3efc:	ebff33f6 	bl	390edc <_ZN12StateMachine11getInstanceEv>
  3c3f00:	ebff893e 	bl	3a6400 <_ZN12StateMachine8popStateEv>
  3c3f04:	eb02e442 	bl	47d014 <_ZN18SideMissionManager7confirmEv>
  3c3f08:	eaffffeb 	b	3c3ebc <_ZN17GSSideMissionMenu6updateEP12StateMachine+0x68>
  3c3f0c:	00969478 	.word	0x00969478
  3c3f10:	00969420 	.word	0x00969420

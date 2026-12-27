/* _ZN17GSRespectShopMenu6updateEP12StateMachine
 * GSRespectShopMenu::update(StateMachine*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 18444
 * Address: 0x003c3af8  Size: 0x160
 * Instruction mode: ARM
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:GSRespectShopMenu
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 18444
 * Status: analysis listing
 */

003c3af8 <_ZN17GSRespectShopMenu6updateEP12StateMachine>:
  3c3af8:	e92d40f0 	push	{r4, r5, r6, r7, lr}
  3c3afc:	e24dd02c 	sub	sp, sp, #44	; 0x2c
  3c3b00:	e1a06000 	mov	r6, r0
  3c3b04:	e1a07001 	mov	r7, r1
  3c3b08:	ebff33bf 	bl	390a0c <_ZN7MenuMgr11getInstanceEv>
  3c3b0c:	e59f4134 	ldr	r4, [pc, #308]	; 3c3c48 <_ZN17GSRespectShopMenu6updateEP12StateMachine+0x150>
  3c3b10:	e08f4004 	add	r4, pc, r4
  3c3b14:	e590302c 	ldr	r3, [r0, #44]
  3c3b18:	e3530000 	cmp	r3, #0	; 0x0
  3c3b1c:	0a00000a 	beq	3c3b4c <_ZN17GSRespectShopMenu6updateEP12StateMachine+0x54>
  3c3b20:	ebff33b9 	bl	390a0c <_ZN7MenuMgr11getInstanceEv>
  3c3b24:	e590502c 	ldr	r5, [r0, #44]
  3c3b28:	e1a00007 	mov	r0, r7
  3c3b2c:	e5953000 	ldr	r3, [r5]
  3c3b30:	e5937008 	ldr	r7, [r3, #8]
  3c3b34:	ebff8a55 	bl	3a6490 <_ZNK12StateMachine12getTimeStampEv>
  3c3b38:	ec410b16 	vmov	d6, r0, r1
  3c3b3c:	eefd7bc6 	ftosizd	s15, d6
  3c3b40:	e1a00005 	mov	r0, r5
  3c3b44:	ee171a90 	fmrs	r1, s15
  3c3b48:	e12fff37 	blx	r7
  3c3b4c:	ebff33ae 	bl	390a0c <_ZN7MenuMgr11getInstanceEv>
  3c3b50:	e5d030b6 	ldrb	r3, [r0, #182]
  3c3b54:	e3530000 	cmp	r3, #0	; 0x0
  3c3b58:	1a000016 	bne	3c3bb8 <_ZN17GSRespectShopMenu6updateEP12StateMachine+0xc0>
  3c3b5c:	e5d63004 	ldrb	r3, [r6, #4]
  3c3b60:	e3530000 	cmp	r3, #0	; 0x0
  3c3b64:	0a00001c 	beq	3c3bdc <_ZN17GSRespectShopMenu6updateEP12StateMachine+0xe4>
  3c3b68:	e5d63005 	ldrb	r3, [r6, #5]
  3c3b6c:	e3530000 	cmp	r3, #0	; 0x0
  3c3b70:	0a000012 	beq	3c3bc0 <_ZN17GSRespectShopMenu6updateEP12StateMachine+0xc8>
  3c3b74:	ebff34d8 	bl	390edc <_ZN12StateMachine11getInstanceEv>
  3c3b78:	ebff8a20 	bl	3a6400 <_ZN12StateMachine8popStateEv>
  3c3b7c:	ebff34d6 	bl	390edc <_ZN12StateMachine11getInstanceEv>
  3c3b80:	eb00c91a 	bl	3f5ff0 <_ZN12StateMachine9getStateTI12GSInGameMenuEEPT_v>
  3c3b84:	e3a03001 	mov	r3, #1	; 0x1
  3c3b88:	e5c03081 	strb	r3, [r0, #129]
  3c3b8c:	ebff34d2 	bl	390edc <_ZN12StateMachine11getInstanceEv>
  3c3b90:	e59f50b4 	ldr	r5, [pc, #180]	; 3c3c4c <_ZN17GSRespectShopMenu6updateEP12StateMachine+0x154>
  3c3b94:	eb00c915 	bl	3f5ff0 <_ZN12StateMachine9getStateTI12GSInGameMenuEEPT_v>
  3c3b98:	e3a03001 	mov	r3, #1	; 0x1
  3c3b9c:	e5c03083 	strb	r3, [r0, #131]
  3c3ba0:	ebff34cd 	bl	390edc <_ZN12StateMachine11getInstanceEv>
  3c3ba4:	eb00c911 	bl	3f5ff0 <_ZN12StateMachine9getStateTI12GSInGameMenuEEPT_v>
  3c3ba8:	ebfffae0 	bl	3c2730 <_ZN12GSInGameMenu13askForClosingEv>
  3c3bac:	e7943005 	ldr	r3, [r4, r5]
  3c3bb0:	e3a02000 	mov	r2, #0	; 0x0
  3c3bb4:	e5c32000 	strb	r2, [r3]
  3c3bb8:	e28dd02c 	add	sp, sp, #44	; 0x2c
  3c3bbc:	e8bd80f0 	pop	{r4, r5, r6, r7, pc}
  3c3bc0:	ebff34c5 	bl	390edc <_ZN12StateMachine11getInstanceEv>
  3c3bc4:	ebff8a0d 	bl	3a6400 <_ZN12StateMachine8popStateEv>
  3c3bc8:	ebff34c3 	bl	390edc <_ZN12StateMachine11getInstanceEv>
  3c3bcc:	eb00c907 	bl	3f5ff0 <_ZN12StateMachine9getStateTI12GSInGameMenuEEPT_v>
  3c3bd0:	e3a03001 	mov	r3, #1	; 0x1
  3c3bd4:	e5c03084 	strb	r3, [r0, #132]
  3c3bd8:	eaffffeb 	b	3c3b8c <_ZN17GSRespectShopMenu6updateEP12StateMachine+0x94>
  3c3bdc:	e59f5068 	ldr	r5, [pc, #104]	; 3c3c4c <_ZN17GSRespectShopMenu6updateEP12StateMachine+0x154>
  3c3be0:	ebff34bd 	bl	390edc <_ZN12StateMachine11getInstanceEv>
  3c3be4:	ebff8a05 	bl	3a6400 <_ZN12StateMachine8popStateEv>
  3c3be8:	e7943005 	ldr	r3, [r4, r5]
  3c3bec:	e5d33000 	ldrb	r3, [r3]
  3c3bf0:	e3530000 	cmp	r3, #0	; 0x0
  3c3bf4:	1a00000f 	bne	3c3c38 <_ZN17GSRespectShopMenu6updateEP12StateMachine+0x140>
  3c3bf8:	ebff344c 	bl	390d30 <_ZN12SoundManager11getInstanceEv>
  3c3bfc:	e59f104c 	ldr	r1, [pc, #76]	; 3c3c50 <_ZN17GSRespectShopMenu6updateEP12StateMachine+0x158>
  3c3c00:	e3a02000 	mov	r2, #0	; 0x0
  3c3c04:	e1a0600d 	mov	r6, sp
  3c3c08:	e08f1001 	add	r1, pc, r1
  3c3c0c:	eb05f63c 	bl	541504 <_ZN12SoundManager4stopEPKcf>
  3c3c10:	ebff3446 	bl	390d30 <_ZN12SoundManager11getInstanceEv>
  3c3c14:	e59f2038 	ldr	r2, [pc, #56]	; 3c3c54 <_ZN17GSRespectShopMenu6updateEP12StateMachine+0x15c>
  3c3c18:	e3a03000 	mov	r3, #0	; 0x0
  3c3c1c:	e08f2002 	add	r2, pc, r2
  3c3c20:	e1a01000 	mov	r1, r0
  3c3c24:	e1a0000d 	mov	r0, sp
  3c3c28:	eb01595c 	bl	41a1a0 <_ZSt22__uninitialized_move_aIPN6glitch5scene15SLodSegmentInfoES3_NS0_4core10SAllocatorIS2_LNS0_6memory13E_MEMORY_HINTE0EEEET0_T_SA_S9_RT1_+0x1988>
  3c3c2c:	e1a0000d 	mov	r0, sp
  3c3c30:	eb1552f0 	bl	9187f8 <_ZN3vox13EmitterHandleD1Ev>
  3c3c34:	eaffffdc 	b	3c3bac <_ZN17GSRespectShopMenu6updateEP12StateMachine+0xb4>
  3c3c38:	ebff3373 	bl	390a0c <_ZN7MenuMgr11getInstanceEv>
  3c3c3c:	e5900018 	ldr	r0, [r0, #24]
  3c3c40:	eb07fb68 	bl	5c29e8 <_ZN16InGameMenuLayout9setCameraEv>
  3c3c44:	eaffffeb 	b	3c3bf8 <_ZN17GSRespectShopMenu6updateEP12StateMachine+0x100>
  3c3c48:	00ac1994 	.word	0x00ac1994
  3c3c4c:	00003d30 	.word	0x00003d30
  3c3c50:	00969768 	.word	0x00969768
  3c3c54:	009696f0 	.word	0x009696f0

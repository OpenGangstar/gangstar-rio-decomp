/* _ZN6GSMain11LoadingMenu6updateEPS_
 * GSMain::LoadingMenu::update(GSMain*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 26815
 * Address: 0x003c68c8  Size: 0x194
 * Instruction mode: ARM
 * Gameplay area: app
 * Component: unassigned
 * Attribution evidence: symbol scope:GSMain
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 26815
 * Status: analysis listing
 */

003c68c8 <_ZN6GSMain11LoadingMenu6updateEPS_>:
  3c68c8:	e92d45f0 	push	{r4, r5, r6, r7, r8, sl, lr}
  3c68cc:	e24dd014 	sub	sp, sp, #20	; 0x14
  3c68d0:	e1a05000 	mov	r5, r0
  3c68d4:	e1a06001 	mov	r6, r1
  3c68d8:	eb057659 	bl	524244 <_ZN13StringManager33haveToShowLanguageSelectionScreenEv>
  3c68dc:	e59f415c 	ldr	r4, [pc, #348]	; 3c6a40 <_ZN6GSMain11LoadingMenu6updateEPS_+0x178>
  3c68e0:	e08f4004 	add	r4, pc, r4
  3c68e4:	e2507000 	subs	r7, r0, #0	; 0x0
  3c68e8:	1a000009 	bne	3c6914 <_ZN6GSMain11LoadingMenu6updateEPS_+0x4c>
  3c68ec:	e5953004 	ldr	r3, [r5, #4]
  3c68f0:	e3530010 	cmp	r3, #16	; 0x10
  3c68f4:	c2833001 	addgt	r3, r3, #1	; 0x1
  3c68f8:	c5853004 	strgt	r3, [r5, #4]
  3c68fc:	da000006 	ble	3c691c <_ZN6GSMain11LoadingMenu6updateEPS_+0x54>
  3c6900:	e3530011 	cmp	r3, #17	; 0x11
  3c6904:	da000002 	ble	3c6914 <_ZN6GSMain11LoadingMenu6updateEPS_+0x4c>
  3c6908:	e5d5300c 	ldrb	r3, [r5, #12]
  3c690c:	e3530000 	cmp	r3, #0	; 0x0
  3c6910:	0a000043 	beq	3c6a24 <_ZN6GSMain11LoadingMenu6updateEPS_+0x15c>
  3c6914:	e28dd014 	add	sp, sp, #20	; 0x14
  3c6918:	e8bd85f0 	pop	{r4, r5, r6, r7, r8, sl, pc}
  3c691c:	e59f1120 	ldr	r1, [pc, #288]	; 3c6a44 <_ZN6GSMain11LoadingMenu6updateEPS_+0x17c>
  3c6920:	e28d8004 	add	r8, sp, #4	; 0x4
  3c6924:	e3a02001 	mov	r2, #1	; 0x1
  3c6928:	e1a00008 	mov	r0, r8
  3c692c:	e7941001 	ldr	r1, [r4, r1]
  3c6930:	e7911103 	ldr	r1, [r1, r3, lsl #2]
  3c6934:	ebff2ac9 	bl	391460 <_ZN10TimedScopeC1EPKcb>
  3c6938:	e595a004 	ldr	sl, [r5, #4]
  3c693c:	e2851008 	add	r1, r5, #8	; 0x8
  3c6940:	e1a0000a 	mov	r0, sl
  3c6944:	ebff8d20 	bl	3a9dcc <_ZN9GS3DStuff4loadEiRi>
  3c6948:	e5850004 	str	r0, [r5, #4]
  3c694c:	e1a00008 	mov	r0, r8
  3c6950:	ebff2af1 	bl	39151c <_ZNK10TimedScope7getTimeEv>
  3c6954:	e59f30ec 	ldr	r3, [pc, #236]	; 3c6a48 <_ZN6GSMain11LoadingMenu6updateEPS_+0x180>
  3c6958:	e7943003 	ldr	r3, [r4, r3]
  3c695c:	e783010a 	str	r0, [r3, sl, lsl #2]
  3c6960:	e1a00008 	mov	r0, r8
  3c6964:	ebff2adb 	bl	3914d8 <_ZN10TimedScopeD1Ev>
  3c6968:	e5953004 	ldr	r3, [r5, #4]
  3c696c:	e3530011 	cmp	r3, #17	; 0x11
  3c6970:	1affffe2 	bne	3c6900 <_ZN6GSMain11LoadingMenu6updateEPS_+0x38>
  3c6974:	ebff2b0b 	bl	3915a8 <_Z9GetDevicev>
  3c6978:	e590301c 	ldr	r3, [r0, #28]
  3c697c:	e1a00003 	mov	r0, r3
  3c6980:	e5933000 	ldr	r3, [r3]
  3c6984:	e1a0e00f 	mov	lr, pc
  3c6988:	e593f00c 	ldr	pc, [r3, #12]
  3c698c:	e59f30b8 	ldr	r3, [pc, #184]	; 3c6a4c <_ZN6GSMain11LoadingMenu6updateEPS_+0x184>
  3c6990:	e5961008 	ldr	r1, [r6, #8]
  3c6994:	e3a00001 	mov	r0, #1	; 0x1
  3c6998:	e7942003 	ldr	r2, [r4, r3]
  3c699c:	e59f30ac 	ldr	r3, [pc, #172]	; 3c6a50 <_ZN6GSMain11LoadingMenu6updateEPS_+0x188>
  3c69a0:	e5c100b5 	strb	r0, [r1, #181]
  3c69a4:	e5920000 	ldr	r0, [r2]
  3c69a8:	e7943003 	ldr	r3, [r4, r3]
  3c69ac:	e5c37000 	strb	r7, [r3]
  3c69b0:	eb05a2f8 	bl	52f598 <_ZN15TouchScreenBase5clearEv>
  3c69b4:	e59f3098 	ldr	r3, [pc, #152]	; 3c6a54 <_ZN6GSMain11LoadingMenu6updateEPS_+0x18c>
  3c69b8:	e7943003 	ldr	r3, [r4, r3]
  3c69bc:	e5930000 	ldr	r0, [r3]
  3c69c0:	ebff4940 	bl	398ec8 <_ZN11Application16startSoundThreadEv>
  3c69c4:	ebff28d9 	bl	390d30 <_ZN12SoundManager11getInstanceEv>
  3c69c8:	e1a04000 	mov	r4, r0
  3c69cc:	ebff28d7 	bl	390d30 <_ZN12SoundManager11getInstanceEv>
  3c69d0:	eb05eed5 	bl	54252c <_ZNK12SoundManager18getSfxOptionVolumeEv>
  3c69d4:	e1a01000 	mov	r1, r0
  3c69d8:	e1a00004 	mov	r0, r4
  3c69dc:	eb05eef5 	bl	5425b8 <_ZN12SoundManager12setSfxVolumeEf>
  3c69e0:	ebff28d2 	bl	390d30 <_ZN12SoundManager11getInstanceEv>
  3c69e4:	e1a04000 	mov	r4, r0
  3c69e8:	ebff28d0 	bl	390d30 <_ZN12SoundManager11getInstanceEv>
  3c69ec:	eb05eed4 	bl	542544 <_ZNK12SoundManager18getVfxOptionVolumeEv>
  3c69f0:	e1a01000 	mov	r1, r0
  3c69f4:	e1a00004 	mov	r0, r4
  3c69f8:	eb05ef19 	bl	542664 <_ZN12SoundManager12setVfxVolumeEf>
  3c69fc:	ebff28cb 	bl	390d30 <_ZN12SoundManager11getInstanceEv>
  3c6a00:	e1a04000 	mov	r4, r0
  3c6a04:	ebff28c9 	bl	390d30 <_ZN12SoundManager11getInstanceEv>
  3c6a08:	eb05eed3 	bl	54255c <_ZNK12SoundManager20getMusicOptionVolumeEv>
  3c6a0c:	e1a01000 	mov	r1, r0
  3c6a10:	e1a00004 	mov	r0, r4
  3c6a14:	eb05ee9a 	bl	542484 <_ZN12SoundManager14setMusicVolumeEf>
  3c6a18:	e1a00006 	mov	r0, r6
  3c6a1c:	ebffff09 	bl	3c6648 <_ZN6GSMain17playMainMenuMusicEv>
  3c6a20:	eaffffbb 	b	3c6914 <_ZN6GSMain11LoadingMenu6updateEPS_+0x4c>
  3c6a24:	e59f202c 	ldr	r2, [pc, #44]	; 3c6a58 <_ZN6GSMain11LoadingMenu6updateEPS_+0x190>
  3c6a28:	e3a03001 	mov	r3, #1	; 0x1
  3c6a2c:	e5c5300c 	strb	r3, [r5, #12]
  3c6a30:	e7942002 	ldr	r2, [r4, r2]
  3c6a34:	e5c23000 	strb	r3, [r2]
  3c6a38:	eb0602a6 	bl	5474d8 <_Z13setDisableKeyv>
  3c6a3c:	eaffffb4 	b	3c6914 <_ZN6GSMain11LoadingMenu6updateEPS_+0x4c>
  3c6a40:	00abebc4 	.word	0x00abebc4
  3c6a44:	00002800 	.word	0x00002800
  3c6a48:	000024ec 	.word	0x000024ec
  3c6a4c:	00000654 	.word	0x00000654
  3c6a50:	00004014 	.word	0x00004014
  3c6a54:	000047e0 	.word	0x000047e0
  3c6a58:	0000227c 	.word	0x0000227c

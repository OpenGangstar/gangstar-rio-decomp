/* _ZN10Helicopter6UpdateEi
 * Helicopter::Update(int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 7038
 * Address: 0x004e8a08  Size: 0x14c
 * Instruction mode: ARM
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Helicopter; source candidate from embedded path
 * Source file candidate: Helicopter.cpp
 * Section: .text
 * Alias symbol indices: 7038
 * Status: analysis listing
 */

004e8a08 <_ZN10Helicopter6UpdateEi>:
  4e8a08:	e92d40f0 	push	{r4, r5, r6, r7, lr}
  4e8a0c:	e24dd014 	sub	sp, sp, #20	; 0x14
  4e8a10:	e1a04000 	mov	r4, r0
  4e8a14:	eb04e3a4 	bl	6218ac <_ZN7Vehicle6UpdateEi>
  4e8a18:	e59f312c 	ldr	r3, [pc, #300]	; 4e8b4c <_ZN10Helicopter6UpdateEi+0x144>
  4e8a1c:	e79f5003 	ldr	r5, [pc, r3]
  4e8a20:	e5957000 	ldr	r7, [r5]
  4e8a24:	e3570000 	cmp	r7, #0	; 0x0
  4e8a28:	0a000039 	beq	4e8b14 <_ZN10Helicopter6UpdateEi+0x10c>
  4e8a2c:	e59437d0 	ldr	r3, [r4, #2000]
  4e8a30:	e3530000 	cmp	r3, #0	; 0x0
  4e8a34:	da000005 	ble	4e8a50 <_ZN10Helicopter6UpdateEi+0x48>
  4e8a38:	e59437dc 	ldr	r3, [r4, #2012]
  4e8a3c:	e5933000 	ldr	r3, [r3]
  4e8a40:	e3530000 	cmp	r3, #0	; 0x0
  4e8a44:	0a000001 	beq	4e8a50 <_ZN10Helicopter6UpdateEi+0x48>
  4e8a48:	e28dd014 	add	sp, sp, #20	; 0x14
  4e8a4c:	e8bd80f0 	pop	{r4, r5, r6, r7, pc}
  4e8a50:	e5d437e0 	ldrb	r3, [r4, #2016]
  4e8a54:	e3530000 	cmp	r3, #0	; 0x0
  4e8a58:	0afffffa 	beq	4e8a48 <_ZN10Helicopter6UpdateEi+0x40>
  4e8a5c:	ed947a25 	flds	s14, [r4, #148]
  4e8a60:	eeb57ac0 	fcmpezs	s14
  4e8a64:	e2843e52 	add	r3, r4, #1312	; 0x520
  4e8a68:	eddf7a36 	flds	s15, [pc, #216]
  4e8a6c:	e283300c 	add	r3, r3, #12	; 0xc
  4e8a70:	edd36a00 	flds	s13, [r3]
  4e8a74:	e2845e89 	add	r5, r4, #2192	; 0x890
  4e8a78:	e1a00007 	mov	r0, r7
  4e8a7c:	ee766aa7 	fadds	s13, s13, s15
  4e8a80:	eef1fa10 	fmstat
  4e8a84:	e1a01005 	mov	r1, r5
  4e8a88:	4e777a67 	fsubsmi	s15, s14, s15
  4e8a8c:	ee163a90 	fmrs	r3, s13
  4e8a90:	e584352c 	str	r3, [r4, #1324]
  4e8a94:	e2843e51 	add	r3, r4, #1296	; 0x510
  4e8a98:	5e777a27 	faddspl	s15, s14, s15
  4e8a9c:	ed9f7a29 	flds	s14, [pc, #164]
  4e8aa0:	edc47a25 	fsts	s15, [r4, #148]
  4e8aa4:	edd47a24 	flds	s15, [r4, #144]
  4e8aa8:	eef57ac0 	fcmpezs	s15
  4e8aac:	eef1fa10 	fmstat
  4e8ab0:	4e777ac7 	fsubsmi	s15, s15, s14
  4e8ab4:	5e777a87 	faddspl	s15, s15, s14
  4e8ab8:	eef57ac0 	fcmpezs	s15
  4e8abc:	edc47a24 	fsts	s15, [r4, #144]
  4e8ac0:	eddf7a20 	flds	s15, [pc, #128]
  4e8ac4:	ed937a00 	flds	s14, [r3]
  4e8ac8:	eef1fa10 	fmstat
  4e8acc:	4e777a27 	faddsmi	s15, s14, s15
  4e8ad0:	5e777a67 	fsubspl	s15, s14, s15
  4e8ad4:	ee173a90 	fmrs	r3, s15
  4e8ad8:	e5843510 	str	r3, [r4, #1296]
  4e8adc:	eb01663f 	bl	5423e0 <_ZN12SoundManager14isSoundPlayingERN3vox13EmitterHandleE>
  4e8ae0:	e3500000 	cmp	r0, #0	; 0x0
  4e8ae4:	0affffd7 	beq	4e8a48 <_ZN10Helicopter6UpdateEi+0x40>
  4e8ae8:	e28d6004 	add	r6, sp, #4	; 0x4
  4e8aec:	e1a01004 	mov	r1, r4
  4e8af0:	e1a00006 	mov	r0, r6
  4e8af4:	e5943000 	ldr	r3, [r4]
  4e8af8:	e1a0e00f 	mov	lr, pc
  4e8afc:	e593f06c 	ldr	pc, [r3, #108]
  4e8b00:	e1a00007 	mov	r0, r7
  4e8b04:	e1a01005 	mov	r1, r5
  4e8b08:	e1a02006 	mov	r2, r6
  4e8b0c:	eb01673b 	bl	542800 <_ZN12SoundManager12setSourcePosERN3vox13EmitterHandleERKN6glitch4core8vector3dIfEE>
  4e8b10:	eaffffcc 	b	4e8a48 <_ZN10Helicopter6UpdateEi+0x40>
  4e8b14:	eb109eef 	bl	9106d8 <_ZN3vox9VoxEngine12GetVoxEngineEv>
  4e8b18:	e59f1030 	ldr	r1, [pc, #48]	; 4e8b50 <_ZN10Helicopter6UpdateEi+0x148>
  4e8b1c:	e30021df 	movw	r2, #479	; 0x1df
  4e8b20:	e3a03001 	mov	r3, #1	; 0x1
  4e8b24:	e08f1001 	add	r1, pc, r1
  4e8b28:	e1a06000 	mov	r6, r0
  4e8b2c:	e3a00f56 	mov	r0, #344	; 0x158
  4e8b30:	ebfa8ddd 	bl	38c2ac <_Z11CustomAllocjPKcii>
  4e8b34:	e1a01006 	mov	r1, r6
  4e8b38:	e1a07000 	mov	r7, r0
  4e8b3c:	eb015eb3 	bl	540610 <_ZN12SoundManagerC1ERN3vox9VoxEngineE>
  4e8b40:	e5857000 	str	r7, [r5]
  4e8b44:	eaffffb8 	b	4e8a2c <_ZN10Helicopter6UpdateEi+0x24>
  4e8b48:	3c23d70a 	.word	0x3c23d70a
  4e8b4c:	0099e55c 	.word	0x0099e55c
  4e8b50:	00841414 	.word	0x00841414

/* _ZNK12SoundManager26getPlaylistIndexFromStringEPKc
 * SoundManager::getPlaylistIndexFromString(char const*) const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 2228
 * Address: 0x0054196c  Size: 0x270
 * Instruction mode: ARM
 * Gameplay area: audio
 * Component: unassigned
 * Attribution evidence: symbol scope:SoundManager; source candidate from embedded path
 * Source file candidate: SoundManager.cpp
 * Section: .text
 * Alias symbol indices: 2228
 * Status: analysis listing
 */

0054196c <_ZNK12SoundManager26getPlaylistIndexFromStringEPKc>:
  54196c:	e92d4ff0 	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
  541970:	e1a00001 	mov	r0, r1
  541974:	e1a05001 	mov	r5, r1
  541978:	e59f124c 	ldr	r1, [pc, #588]	; 541bcc <_ZNK12SoundManager26getPlaylistIndexFromStringEPKc+0x260>
  54197c:	e24dd024 	sub	sp, sp, #36	; 0x24
  541980:	e59f4248 	ldr	r4, [pc, #584]	; 541bd0 <_ZNK12SoundManager26getPlaylistIndexFromStringEPKc+0x264>
  541984:	e08f1001 	add	r1, pc, r1
  541988:	ebf8bc2a 	bl	370a38 <_ZN3glf11GlobalsBaseD1Ev-0xb10>
  54198c:	e08f4004 	add	r4, pc, r4
  541990:	e3500000 	cmp	r0, #0	; 0x0
  541994:	03e04001 	mvneq	r4, #1	; 0x1
  541998:	1a000002 	bne	5419a8 <_ZNK12SoundManager26getPlaylistIndexFromStringEPKc+0x3c>
  54199c:	e1a00004 	mov	r0, r4
  5419a0:	e28dd024 	add	sp, sp, #36	; 0x24
  5419a4:	e8bd8ff0 	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
  5419a8:	e59f1224 	ldr	r1, [pc, #548]	; 541bd4 <_ZNK12SoundManager26getPlaylistIndexFromStringEPKc+0x268>
  5419ac:	e1a00005 	mov	r0, r5
  5419b0:	e08f1001 	add	r1, pc, r1
  5419b4:	ebf8bc1f 	bl	370a38 <_ZN3glf11GlobalsBaseD1Ev-0xb10>
  5419b8:	e3500000 	cmp	r0, #0	; 0x0
  5419bc:	03e04000 	mvneq	r4, #0	; 0x0
  5419c0:	0afffff5 	beq	54199c <_ZNK12SoundManager26getPlaylistIndexFromStringEPKc+0x30>
  5419c4:	e59f820c 	ldr	r8, [pc, #524]	; 541bd8 <_ZNK12SoundManager26getPlaylistIndexFromStringEPKc+0x26c>
  5419c8:	e1a01005 	mov	r1, r5
  5419cc:	e28d201c 	add	r2, sp, #28	; 0x1c
  5419d0:	e28d0008 	add	r0, sp, #8	; 0x8
  5419d4:	ebfacd9b 	bl	3f5048 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEEC1EPKcRKS2_>
  5419d8:	e28d7004 	add	r7, sp, #4	; 0x4
  5419dc:	e7943008 	ldr	r3, [r4, r8]
  5419e0:	e28d6018 	add	r6, sp, #24	; 0x18
  5419e4:	e1a02006 	mov	r2, r6
  5419e8:	e1a00007 	mov	r0, r7
  5419ec:	e5931000 	ldr	r1, [r3]
  5419f0:	ebfacd94 	bl	3f5048 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEEC1EPKcRKS2_>
  5419f4:	e59d1004 	ldr	r1, [sp, #4]
  5419f8:	e59d0008 	ldr	r0, [sp, #8]
  5419fc:	e241500c 	sub	r5, r1, #12	; 0xc
  541a00:	e511200c 	ldr	r2, [r1, #-12]
  541a04:	e510a00c 	ldr	sl, [r0, #-12]
  541a08:	e35a007f 	cmp	sl, #127	; 0x7f
  541a0c:	23a0a07f 	movcs	sl, #127	; 0x7f
  541a10:	e352007f 	cmp	r2, #127	; 0x7f
  541a14:	81a0200a 	movhi	r2, sl
  541a18:	83a0907f 	movhi	r9, #127	; 0x7f
  541a1c:	8a000002 	bhi	541a2c <_ZNK12SoundManager26getPlaylistIndexFromStringEPKc+0xc0>
  541a20:	e152000a 	cmp	r2, sl
  541a24:	e1a09002 	mov	r9, r2
  541a28:	21a0200a 	movcs	r2, sl
  541a2c:	ebf8bcb8 	bl	370d14 <_ZN3glf11GlobalsBaseD1Ev-0x834>
  541a30:	e3500000 	cmp	r0, #0	; 0x0
  541a34:	1a000002 	bne	541a44 <_ZNK12SoundManager26getPlaylistIndexFromStringEPKc+0xd8>
  541a38:	e15a0009 	cmp	sl, r9
  541a3c:	01a04000 	moveq	r4, r0
  541a40:	0a00005d 	beq	541bbc <_ZNK12SoundManager26getPlaylistIndexFromStringEPKc+0x250>
  541a44:	e28da010 	add	sl, sp, #16	; 0x10
  541a48:	e1a00005 	mov	r0, r5
  541a4c:	e1a0100a 	mov	r1, sl
  541a50:	ebfb0d82 	bl	405060 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE4_Rep10_M_disposeERKS2_>
  541a54:	e7943008 	ldr	r3, [r4, r8]
  541a58:	e1a02006 	mov	r2, r6
  541a5c:	e1a00007 	mov	r0, r7
  541a60:	e5931004 	ldr	r1, [r3, #4]
  541a64:	ebfacd77 	bl	3f5048 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEEC1EPKcRKS2_>
  541a68:	e59d1004 	ldr	r1, [sp, #4]
  541a6c:	e59d0008 	ldr	r0, [sp, #8]
  541a70:	e241500c 	sub	r5, r1, #12	; 0xc
  541a74:	e511200c 	ldr	r2, [r1, #-12]
  541a78:	e510900c 	ldr	r9, [r0, #-12]
  541a7c:	e359007f 	cmp	r9, #127	; 0x7f
  541a80:	23a0907f 	movcs	r9, #127	; 0x7f
  541a84:	e352007f 	cmp	r2, #127	; 0x7f
  541a88:	81a02009 	movhi	r2, r9
  541a8c:	83a0b07f 	movhi	fp, #127	; 0x7f
  541a90:	8a000002 	bhi	541aa0 <_ZNK12SoundManager26getPlaylistIndexFromStringEPKc+0x134>
  541a94:	e1590002 	cmp	r9, r2
  541a98:	e1a0b002 	mov	fp, r2
  541a9c:	91a02009 	movls	r2, r9
  541aa0:	ebf8bc9b 	bl	370d14 <_ZN3glf11GlobalsBaseD1Ev-0x834>
  541aa4:	e3500000 	cmp	r0, #0	; 0x0
  541aa8:	1a000002 	bne	541ab8 <_ZNK12SoundManager26getPlaylistIndexFromStringEPKc+0x14c>
  541aac:	e159000b 	cmp	r9, fp
  541ab0:	03a04001 	moveq	r4, #1	; 0x1
  541ab4:	0a000040 	beq	541bbc <_ZNK12SoundManager26getPlaylistIndexFromStringEPKc+0x250>
  541ab8:	e1a00005 	mov	r0, r5
  541abc:	e1a0100a 	mov	r1, sl
  541ac0:	ebfb0d66 	bl	405060 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE4_Rep10_M_disposeERKS2_>
  541ac4:	e7943008 	ldr	r3, [r4, r8]
  541ac8:	e1a02006 	mov	r2, r6
  541acc:	e1a00007 	mov	r0, r7
  541ad0:	e5931008 	ldr	r1, [r3, #8]
  541ad4:	ebfacd5b 	bl	3f5048 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEEC1EPKcRKS2_>
  541ad8:	e59d1004 	ldr	r1, [sp, #4]
  541adc:	e59d0008 	ldr	r0, [sp, #8]
  541ae0:	e241500c 	sub	r5, r1, #12	; 0xc
  541ae4:	e511200c 	ldr	r2, [r1, #-12]
  541ae8:	e510900c 	ldr	r9, [r0, #-12]
  541aec:	e359007f 	cmp	r9, #127	; 0x7f
  541af0:	23a0907f 	movcs	r9, #127	; 0x7f
  541af4:	e352007f 	cmp	r2, #127	; 0x7f
  541af8:	81a02009 	movhi	r2, r9
  541afc:	83a0b07f 	movhi	fp, #127	; 0x7f
  541b00:	8a000002 	bhi	541b10 <_ZNK12SoundManager26getPlaylistIndexFromStringEPKc+0x1a4>
  541b04:	e1590002 	cmp	r9, r2
  541b08:	e1a0b002 	mov	fp, r2
  541b0c:	91a02009 	movls	r2, r9
  541b10:	ebf8bc7f 	bl	370d14 <_ZN3glf11GlobalsBaseD1Ev-0x834>
  541b14:	e3500000 	cmp	r0, #0	; 0x0
  541b18:	1a000002 	bne	541b28 <_ZNK12SoundManager26getPlaylistIndexFromStringEPKc+0x1bc>
  541b1c:	e159000b 	cmp	r9, fp
  541b20:	03a04002 	moveq	r4, #2	; 0x2
  541b24:	0a000024 	beq	541bbc <_ZNK12SoundManager26getPlaylistIndexFromStringEPKc+0x250>
  541b28:	e1a00005 	mov	r0, r5
  541b2c:	e1a0100a 	mov	r1, sl
  541b30:	ebfb0d4a 	bl	405060 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE4_Rep10_M_disposeERKS2_>
  541b34:	e7943008 	ldr	r3, [r4, r8]
  541b38:	e1a02006 	mov	r2, r6
  541b3c:	e1a00007 	mov	r0, r7
  541b40:	e593100c 	ldr	r1, [r3, #12]
  541b44:	ebfacd3f 	bl	3f5048 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEEC1EPKcRKS2_>
  541b48:	e59d1004 	ldr	r1, [sp, #4]
  541b4c:	e59d0008 	ldr	r0, [sp, #8]
  541b50:	e241500c 	sub	r5, r1, #12	; 0xc
  541b54:	e511200c 	ldr	r2, [r1, #-12]
  541b58:	e510400c 	ldr	r4, [r0, #-12]
  541b5c:	e354007f 	cmp	r4, #127	; 0x7f
  541b60:	23a0407f 	movcs	r4, #127	; 0x7f
  541b64:	e352007f 	cmp	r2, #127	; 0x7f
  541b68:	81a02004 	movhi	r2, r4
  541b6c:	83a0607f 	movhi	r6, #127	; 0x7f
  541b70:	8a000002 	bhi	541b80 <_ZNK12SoundManager26getPlaylistIndexFromStringEPKc+0x214>
  541b74:	e1520004 	cmp	r2, r4
  541b78:	e1a06002 	mov	r6, r2
  541b7c:	21a02004 	movcs	r2, r4
  541b80:	ebf8bc63 	bl	370d14 <_ZN3glf11GlobalsBaseD1Ev-0x834>
  541b84:	e3500000 	cmp	r0, #0	; 0x0
  541b88:	1a000001 	bne	541b94 <_ZNK12SoundManager26getPlaylistIndexFromStringEPKc+0x228>
  541b8c:	e1540006 	cmp	r4, r6
  541b90:	0a000008 	beq	541bb8 <_ZNK12SoundManager26getPlaylistIndexFromStringEPKc+0x24c>
  541b94:	e1a00005 	mov	r0, r5
  541b98:	e1a0100a 	mov	r1, sl
  541b9c:	ebfb0d2f 	bl	405060 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE4_Rep10_M_disposeERKS2_>
  541ba0:	e3e04001 	mvn	r4, #1	; 0x1
  541ba4:	e59d0008 	ldr	r0, [sp, #8]
  541ba8:	e28d100c 	add	r1, sp, #12	; 0xc
  541bac:	e240000c 	sub	r0, r0, #12	; 0xc
  541bb0:	ebfb0d2a 	bl	405060 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE4_Rep10_M_disposeERKS2_>
  541bb4:	eaffff78 	b	54199c <_ZNK12SoundManager26getPlaylistIndexFromStringEPKc+0x30>
  541bb8:	e3a04003 	mov	r4, #3	; 0x3
  541bbc:	e1a00005 	mov	r0, r5
  541bc0:	e28d1014 	add	r1, sp, #20	; 0x14
  541bc4:	ebfb0d25 	bl	405060 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE4_Rep10_M_disposeERKS2_>
  541bc8:	eafffff5 	b	541ba4 <_ZNK12SoundManager26getPlaylistIndexFromStringEPKc+0x238>
  541bcc:	00804f94 	.word	0x00804f94
  541bd0:	00943b18 	.word	0x00943b18
  541bd4:	00804f78 	.word	0x00804f78
  541bd8:	00002cf4 	.word	0x00002cf4

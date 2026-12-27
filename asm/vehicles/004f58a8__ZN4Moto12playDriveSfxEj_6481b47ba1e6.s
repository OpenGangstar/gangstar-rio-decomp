/* _ZN4Moto12playDriveSfxEj
 * Moto::playDriveSfx(unsigned int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 12050
 * Address: 0x004f58a8  Size: 0x404
 * Instruction mode: ARM
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Moto; source candidate from embedded path
 * Source file candidate: Moto.cpp
 * Section: .text
 * Alias symbol indices: 12050
 * Status: analysis listing
 */

004f58a8 <_ZN4Moto12playDriveSfxEj>:
  4f58a8:	e92d47f0 	push	{r4, r5, r6, r7, r8, r9, sl, lr}
  4f58ac:	e5903518 	ldr	r3, [r0, #1304]
  4f58b0:	e24dd0d8 	sub	sp, sp, #216	; 0xd8
  4f58b4:	e1a04000 	mov	r4, r0
  4f58b8:	e3130010 	tst	r3, #16	; 0x10
  4f58bc:	e1a06001 	mov	r6, r1
  4f58c0:	1a000001 	bne	4f58cc <_ZN4Moto12playDriveSfxEj+0x24>
  4f58c4:	e28dd0d8 	add	sp, sp, #216	; 0xd8
  4f58c8:	e8bd87f0 	pop	{r4, r5, r6, r7, r8, r9, sl, pc}
  4f58cc:	eb04a8c7 	bl	61fbf0 <_ZNK7Vehicle13isPlayerInCarEv>
  4f58d0:	e3500000 	cmp	r0, #0	; 0x0
  4f58d4:	0afffffa 	beq	4f58c4 <_ZN4Moto12playDriveSfxEj+0x1c>
  4f58d8:	edd47a40 	flds	s15, [r4, #256]
  4f58dc:	eef57ac0 	fcmpezs	s15
  4f58e0:	eef1fa10 	fmstat
  4f58e4:	ca00006d 	bgt	4f5aa0 <_ZN4Moto12playDriveSfxEj+0x1f8>
  4f58e8:	e3a07000 	mov	r7, #0	; 0x0
  4f58ec:	e2845b01 	add	r5, r4, #1024	; 0x400
  4f58f0:	ebfa6d0e 	bl	390d30 <_ZN12SoundManager11getInstanceEv>
  4f58f4:	e2855008 	add	r5, r5, #8	; 0x8
  4f58f8:	e1a01005 	mov	r1, r5
  4f58fc:	eb0132b7 	bl	5423e0 <_ZN12SoundManager14isSoundPlayingERN3vox13EmitterHandleE>
  4f5900:	e3500000 	cmp	r0, #0	; 0x0
  4f5904:	0a00005e 	beq	4f5a84 <_ZN4Moto12playDriveSfxEj+0x1dc>
  4f5908:	e3a00001 	mov	r0, #1	; 0x1
  4f590c:	e3570000 	cmp	r7, #0	; 0x0
  4f5910:	1a0000a2 	bne	4f5ba0 <_ZN4Moto12playDriveSfxEj+0x2f8>
  4f5914:	e3500000 	cmp	r0, #0	; 0x0
  4f5918:	1a0000a5 	bne	4f5bb4 <_ZN4Moto12playDriveSfxEj+0x30c>
  4f591c:	e5943518 	ldr	r3, [r4, #1304]
  4f5920:	e3130002 	tst	r3, #2	; 0x2
  4f5924:	0a00008c 	beq	4f5b5c <_ZN4Moto12playDriveSfxEj+0x2b4>
  4f5928:	e59432e0 	ldr	r3, [r4, #736]
  4f592c:	e5d32034 	ldrb	r2, [r3, #52]
  4f5930:	e3520000 	cmp	r2, #0	; 0x0
  4f5934:	1a000002 	bne	4f5944 <_ZN4Moto12playDriveSfxEj+0x9c>
  4f5938:	e5d33084 	ldrb	r3, [r3, #132]
  4f593c:	e3530000 	cmp	r3, #0	; 0x0
  4f5940:	0a000085 	beq	4f5b5c <_ZN4Moto12playDriveSfxEj+0x2b4>
  4f5944:	e59472c4 	ldr	r7, [r4, #708]
  4f5948:	e3570001 	cmp	r7, #1	; 0x1
  4f594c:	13a07000 	movne	r7, #0	; 0x0
  4f5950:	03a07001 	moveq	r7, #1	; 0x1
  4f5954:	e2845e43 	add	r5, r4, #1072	; 0x430
  4f5958:	ebfa6cf4 	bl	390d30 <_ZN12SoundManager11getInstanceEv>
  4f595c:	e1a01005 	mov	r1, r5
  4f5960:	eb01329e 	bl	5423e0 <_ZN12SoundManager14isSoundPlayingERN3vox13EmitterHandleE>
  4f5964:	e3500000 	cmp	r0, #0	; 0x0
  4f5968:	0a00003e 	beq	4f5a68 <_ZN4Moto12playDriveSfxEj+0x1c0>
  4f596c:	e3a00001 	mov	r0, #1	; 0x1
  4f5970:	e3570000 	cmp	r7, #0	; 0x0
  4f5974:	1a00007a 	bne	4f5b64 <_ZN4Moto12playDriveSfxEj+0x2bc>
  4f5978:	e3500000 	cmp	r0, #0	; 0x0
  4f597c:	1a00007d 	bne	4f5b78 <_ZN4Moto12playDriveSfxEj+0x2d0>
  4f5980:	e1a00004 	mov	r0, r4
  4f5984:	eb04cdf9 	bl	629170 <_ZNK7Vehicle10isAirborneEv>
  4f5988:	e3500000 	cmp	r0, #0	; 0x0
  4f598c:	0a000049 	beq	4f5ab8 <_ZN4Moto12playDriveSfxEj+0x210>
  4f5990:	e5d43544 	ldrb	r3, [r4, #1348]
  4f5994:	e3530000 	cmp	r3, #0	; 0x0
  4f5998:	03a03001 	moveq	r3, #1	; 0x1
  4f599c:	05c43104 	strbeq	r3, [r4, #260]
  4f59a0:	1a000044 	bne	4f5ab8 <_ZN4Moto12playDriveSfxEj+0x210>
  4f59a4:	e1a00004 	mov	r0, r4
  4f59a8:	eb04ce17 	bl	62920c <_ZNK7Vehicle13hasAWheelDownEv>
  4f59ac:	e3500000 	cmp	r0, #0	; 0x0
  4f59b0:	0a000017 	beq	4f5a14 <_ZN4Moto12playDriveSfxEj+0x16c>
  4f59b4:	e3a07000 	mov	r7, #0	; 0x0
  4f59b8:	e5c47104 	strb	r7, [r4, #260]
  4f59bc:	ebfa6cdb 	bl	390d30 <_ZN12SoundManager11getInstanceEv>
  4f59c0:	e28d80cc 	add	r8, sp, #204	; 0xcc
  4f59c4:	e1a01004 	mov	r1, r4
  4f59c8:	e5943000 	ldr	r3, [r4]
  4f59cc:	e28d5038 	add	r5, sp, #56	; 0x38
  4f59d0:	e1a0a000 	mov	sl, r0
  4f59d4:	e1a00008 	mov	r0, r8
  4f59d8:	e1a0e00f 	mov	lr, pc
  4f59dc:	e593f06c 	ldr	pc, [r3, #108]
  4f59e0:	e59f22b4 	ldr	r2, [pc, #692]	; 4f5c9c <_ZN4Moto12playDriveSfxEj+0x3f4>
  4f59e4:	e1a00005 	mov	r0, r5
  4f59e8:	e1a0100a 	mov	r1, sl
  4f59ec:	e08f2002 	add	r2, pc, r2
  4f59f0:	e1a03008 	mov	r3, r8
  4f59f4:	e3a0c001 	mov	ip, #1	; 0x1
  4f59f8:	eddf7aa6 	flds	s15, [pc, #664]
  4f59fc:	e58d7000 	str	r7, [sp]
  4f5a00:	edcd7a02 	fsts	s15, [sp, #8]
  4f5a04:	e58dc004 	str	ip, [sp, #4]
  4f5a08:	eb009e16 	bl	51d268 <_ZNSt6vectorIP8Teleport13GameAllocatorIS1_EED1Ev+0x23ac>
  4f5a0c:	e1a00005 	mov	r0, r5
  4f5a10:	eb108b78 	bl	9187f8 <_ZN3vox13EmitterHandleD1Ev>
  4f5a14:	ebfa6cc5 	bl	390d30 <_ZN12SoundManager11getInstanceEv>
  4f5a18:	e5943050 	ldr	r3, [r4, #80]
  4f5a1c:	e3530f49 	cmp	r3, #292	; 0x124
  4f5a20:	e1a07000 	mov	r7, r0
  4f5a24:	0a00002b 	beq	4f5ad8 <_ZN4Moto12playDriveSfxEj+0x230>
  4f5a28:	e2845d19 	add	r5, r4, #1600	; 0x640
  4f5a2c:	e2855008 	add	r5, r5, #8	; 0x8
  4f5a30:	e1a00007 	mov	r0, r7
  4f5a34:	e1a01005 	mov	r1, r5
  4f5a38:	eb013268 	bl	5423e0 <_ZN12SoundManager14isSoundPlayingERN3vox13EmitterHandleE>
  4f5a3c:	e3500000 	cmp	r0, #0	; 0x0
  4f5a40:	1a000065 	bne	4f5bdc <_ZN4Moto12playDriveSfxEj+0x334>
  4f5a44:	e5d4354c 	ldrb	r3, [r4, #1356]
  4f5a48:	e3530000 	cmp	r3, #0	; 0x0
  4f5a4c:	0a00006d 	beq	4f5c08 <_ZN4Moto12playDriveSfxEj+0x360>
  4f5a50:	e3560001 	cmp	r6, #1	; 0x1
  4f5a54:	9affff9a 	bls	4f58c4 <_ZN4Moto12playDriveSfxEj+0x1c>
  4f5a58:	e1a00004 	mov	r0, r4
  4f5a5c:	e1a01006 	mov	r1, r6
  4f5a60:	eb04aa18 	bl	6202c8 <_ZN7Vehicle18_adjustEnginePitchEj>
  4f5a64:	eaffff96 	b	4f58c4 <_ZN4Moto12playDriveSfxEj+0x1c>
  4f5a68:	ebfa6cb0 	bl	390d30 <_ZN12SoundManager11getInstanceEv>
  4f5a6c:	e1a01005 	mov	r1, r5
  4f5a70:	eb0137a7 	bl	543914 <_ZN12SoundManager13IsSoundPausedERN3vox13EmitterHandleE>
  4f5a74:	e3500000 	cmp	r0, #0	; 0x0
  4f5a78:	05c405d1 	strbeq	r0, [r4, #1489]
  4f5a7c:	0affffbb 	beq	4f5970 <_ZN4Moto12playDriveSfxEj+0xc8>
  4f5a80:	eaffffb9 	b	4f596c <_ZN4Moto12playDriveSfxEj+0xc4>
  4f5a84:	ebfa6ca9 	bl	390d30 <_ZN12SoundManager11getInstanceEv>
  4f5a88:	e1a01005 	mov	r1, r5
  4f5a8c:	eb0137a0 	bl	543914 <_ZN12SoundManager13IsSoundPausedERN3vox13EmitterHandleE>
  4f5a90:	e3500000 	cmp	r0, #0	; 0x0
  4f5a94:	05c405d0 	strbeq	r0, [r4, #1488]
  4f5a98:	0affff9b 	beq	4f590c <_ZN4Moto12playDriveSfxEj+0x64>
  4f5a9c:	eaffff99 	b	4f5908 <_ZN4Moto12playDriveSfxEj+0x60>
  4f5aa0:	e1a00004 	mov	r0, r4
  4f5aa4:	eb04cdc4 	bl	6291bc <_ZNK7Vehicle20isCompletelyGroundedEv>
  4f5aa8:	e3500000 	cmp	r0, #0	; 0x0
  4f5aac:	13a07001 	movne	r7, #1	; 0x1
  4f5ab0:	1affff8d 	bne	4f58ec <_ZN4Moto12playDriveSfxEj+0x44>
  4f5ab4:	eaffff8b 	b	4f58e8 <_ZN4Moto12playDriveSfxEj+0x40>
  4f5ab8:	e5d43104 	ldrb	r3, [r4, #260]
  4f5abc:	e3530000 	cmp	r3, #0	; 0x0
  4f5ac0:	1affffb7 	bne	4f59a4 <_ZN4Moto12playDriveSfxEj+0xfc>
  4f5ac4:	ebfa6c99 	bl	390d30 <_ZN12SoundManager11getInstanceEv>
  4f5ac8:	e5943050 	ldr	r3, [r4, #80]
  4f5acc:	e3530f49 	cmp	r3, #292	; 0x124
  4f5ad0:	e1a07000 	mov	r7, r0
  4f5ad4:	1affffd3 	bne	4f5a28 <_ZN4Moto12playDriveSfxEj+0x180>
  4f5ad8:	e5d4354c 	ldrb	r3, [r4, #1356]
  4f5adc:	e3530000 	cmp	r3, #0	; 0x0
  4f5ae0:	0affffd0 	beq	4f5a28 <_ZN4Moto12playDriveSfxEj+0x180>
  4f5ae4:	e59482c4 	ldr	r8, [r4, #708]
  4f5ae8:	e3580001 	cmp	r8, #1	; 0x1
  4f5aec:	1affffcd 	bne	4f5a28 <_ZN4Moto12playDriveSfxEj+0x180>
  4f5af0:	e28d90c0 	add	r9, sp, #192	; 0xc0
  4f5af4:	e1a01004 	mov	r1, r4
  4f5af8:	e1a00009 	mov	r0, r9
  4f5afc:	e5943000 	ldr	r3, [r4]
  4f5b00:	e1a0e00f 	mov	lr, pc
  4f5b04:	e593f06c 	ldr	pc, [r3, #108]
  4f5b08:	e59f2190 	ldr	r2, [pc, #400]	; 4f5ca0 <_ZN4Moto12playDriveSfxEj+0x3f8>
  4f5b0c:	e28da010 	add	sl, sp, #16	; 0x10
  4f5b10:	e2845d19 	add	r5, r4, #1600	; 0x640
  4f5b14:	e08f2002 	add	r2, pc, r2
  4f5b18:	e1a03009 	mov	r3, r9
  4f5b1c:	e1a0000a 	mov	r0, sl
  4f5b20:	e1a01007 	mov	r1, r7
  4f5b24:	e2855008 	add	r5, r5, #8	; 0x8
  4f5b28:	eddf7a5a 	flds	s15, [pc, #360]
  4f5b2c:	e58d8004 	str	r8, [sp, #4]
  4f5b30:	edcd7a02 	fsts	s15, [sp, #8]
  4f5b34:	e3a08000 	mov	r8, #0	; 0x0
  4f5b38:	e58d8000 	str	r8, [sp]
  4f5b3c:	eb009dc9 	bl	51d268 <_ZNSt6vectorIP8Teleport13GameAllocatorIS1_EED1Ev+0x23ac>
  4f5b40:	e1a0100a 	mov	r1, sl
  4f5b44:	e1a00005 	mov	r0, r5
  4f5b48:	eb108b8d 	bl	918984 <_ZN3vox13EmitterHandleaSERKS0_>
  4f5b4c:	e1a0000a 	mov	r0, sl
  4f5b50:	eb108b28 	bl	9187f8 <_ZN3vox13EmitterHandleD1Ev>
  4f5b54:	e5c4854c 	strb	r8, [r4, #1356]
  4f5b58:	eaffffb4 	b	4f5a30 <_ZN4Moto12playDriveSfxEj+0x188>
  4f5b5c:	e3a07000 	mov	r7, #0	; 0x0
  4f5b60:	eaffff7b 	b	4f5954 <_ZN4Moto12playDriveSfxEj+0xac>
  4f5b64:	e3500000 	cmp	r0, #0	; 0x0
  4f5b68:	0a00003a 	beq	4f5c58 <_ZN4Moto12playDriveSfxEj+0x3b0>
  4f5b6c:	e5d43104 	ldrb	r3, [r4, #260]
  4f5b70:	e3530000 	cmp	r3, #0	; 0x0
  4f5b74:	0affff81 	beq	4f5980 <_ZN4Moto12playDriveSfxEj+0xd8>
  4f5b78:	e5d435d1 	ldrb	r3, [r4, #1489]
  4f5b7c:	e3530000 	cmp	r3, #0	; 0x0
  4f5b80:	1affff7e 	bne	4f5980 <_ZN4Moto12playDriveSfxEj+0xd8>
  4f5b84:	e3a03001 	mov	r3, #1	; 0x1
  4f5b88:	e5c435d1 	strb	r3, [r4, #1489]
  4f5b8c:	ebfa6c67 	bl	390d30 <_ZN12SoundManager11getInstanceEv>
  4f5b90:	e1a01005 	mov	r1, r5
  4f5b94:	e3a0243f 	mov	r2, #1056964608	; 0x3f000000
  4f5b98:	eb012e49 	bl	5414c4 <_ZN12SoundManager4stopERN3vox13EmitterHandleEf>
  4f5b9c:	eaffff77 	b	4f5980 <_ZN4Moto12playDriveSfxEj+0xd8>
  4f5ba0:	e3500000 	cmp	r0, #0	; 0x0
  4f5ba4:	0a00001b 	beq	4f5c18 <_ZN4Moto12playDriveSfxEj+0x370>
  4f5ba8:	e5d43104 	ldrb	r3, [r4, #260]
  4f5bac:	e3530000 	cmp	r3, #0	; 0x0
  4f5bb0:	0affff59 	beq	4f591c <_ZN4Moto12playDriveSfxEj+0x74>
  4f5bb4:	e5d435d0 	ldrb	r3, [r4, #1488]
  4f5bb8:	e3530000 	cmp	r3, #0	; 0x0
  4f5bbc:	1affff56 	bne	4f591c <_ZN4Moto12playDriveSfxEj+0x74>
  4f5bc0:	e3a03001 	mov	r3, #1	; 0x1
  4f5bc4:	e5c435d0 	strb	r3, [r4, #1488]
  4f5bc8:	ebfa6c58 	bl	390d30 <_ZN12SoundManager11getInstanceEv>
  4f5bcc:	e1a01005 	mov	r1, r5
  4f5bd0:	e3a0243f 	mov	r2, #1056964608	; 0x3f000000
  4f5bd4:	eb012e3a 	bl	5414c4 <_ZN12SoundManager4stopERN3vox13EmitterHandleEf>
  4f5bd8:	eaffff4f 	b	4f591c <_ZN4Moto12playDriveSfxEj+0x74>
  4f5bdc:	e28d80b4 	add	r8, sp, #180	; 0xb4
  4f5be0:	e1a01004 	mov	r1, r4
  4f5be4:	e1a00008 	mov	r0, r8
  4f5be8:	e5943000 	ldr	r3, [r4]
  4f5bec:	e1a0e00f 	mov	lr, pc
  4f5bf0:	e593f06c 	ldr	pc, [r3, #108]
  4f5bf4:	e1a00007 	mov	r0, r7
  4f5bf8:	e1a01005 	mov	r1, r5
  4f5bfc:	e1a02008 	mov	r2, r8
  4f5c00:	eb0132fe 	bl	542800 <_ZN12SoundManager12setSourcePosERN3vox13EmitterHandleERKN6glitch4core8vector3dIfEE>
  4f5c04:	eaffff91 	b	4f5a50 <_ZN4Moto12playDriveSfxEj+0x1a8>
  4f5c08:	e1a00007 	mov	r0, r7
  4f5c0c:	e1a01005 	mov	r1, r5
  4f5c10:	eb012d8e 	bl	541250 <_ZN12SoundManager18resetEmitterHandleERN3vox13EmitterHandleE>
  4f5c14:	eaffff8d 	b	4f5a50 <_ZN4Moto12playDriveSfxEj+0x1a8>
  4f5c18:	ebfa6c44 	bl	390d30 <_ZN12SoundManager11getInstanceEv>
  4f5c1c:	e59f2080 	ldr	r2, [pc, #128]	; 4f5ca4 <_ZN4Moto12playDriveSfxEj+0x3fc>
  4f5c20:	e28d7088 	add	r7, sp, #136	; 0x88
  4f5c24:	e3a03001 	mov	r3, #1	; 0x1
  4f5c28:	e08f2002 	add	r2, pc, r2
  4f5c2c:	eddf7a19 	flds	s15, [pc, #100]
  4f5c30:	edcd7a00 	fsts	s15, [sp]
  4f5c34:	e1a01000 	mov	r1, r0
  4f5c38:	e1a00007 	mov	r0, r7
  4f5c3c:	eb009d5b 	bl	51d1b0 <_ZNSt6vectorIP8Teleport13GameAllocatorIS1_EED1Ev+0x22f4>
  4f5c40:	e1a00005 	mov	r0, r5
  4f5c44:	e1a01007 	mov	r1, r7
  4f5c48:	eb108b4d 	bl	918984 <_ZN3vox13EmitterHandleaSERKS0_>
  4f5c4c:	e1a00007 	mov	r0, r7
  4f5c50:	eb108ae8 	bl	9187f8 <_ZN3vox13EmitterHandleD1Ev>
  4f5c54:	eaffff30 	b	4f591c <_ZN4Moto12playDriveSfxEj+0x74>
  4f5c58:	ebfa6c34 	bl	390d30 <_ZN12SoundManager11getInstanceEv>
  4f5c5c:	e59f2044 	ldr	r2, [pc, #68]	; 4f5ca8 <_ZN4Moto12playDriveSfxEj+0x400>
  4f5c60:	e28d7060 	add	r7, sp, #96	; 0x60
  4f5c64:	e3a03001 	mov	r3, #1	; 0x1
  4f5c68:	e08f2002 	add	r2, pc, r2
  4f5c6c:	eddf7a09 	flds	s15, [pc, #36]
  4f5c70:	edcd7a00 	fsts	s15, [sp]
  4f5c74:	e1a01000 	mov	r1, r0
  4f5c78:	e1a00007 	mov	r0, r7
  4f5c7c:	eb009d4b 	bl	51d1b0 <_ZNSt6vectorIP8Teleport13GameAllocatorIS1_EED1Ev+0x22f4>
  4f5c80:	e1a00005 	mov	r0, r5
  4f5c84:	e1a01007 	mov	r1, r7
  4f5c88:	eb108b3d 	bl	918984 <_ZN3vox13EmitterHandleaSERKS0_>
  4f5c8c:	e1a00007 	mov	r0, r7
  4f5c90:	eb108ad8 	bl	9187f8 <_ZN3vox13EmitterHandleD1Ev>
  4f5c94:	eaffff39 	b	4f5980 <_ZN4Moto12playDriveSfxEj+0xd8>
  4f5c98:	00000000 	.word	0x00000000
  4f5c9c:	0084e1f8 	.word	0x0084e1f8
  4f5ca0:	0084e0e8 	.word	0x0084e0e8
  4f5ca4:	0084dc88 	.word	0x0084dc88
  4f5ca8:	0084dc60 	.word	0x0084dc60

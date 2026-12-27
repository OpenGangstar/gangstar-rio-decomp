/* _ZN4Data9TrainPath4readEP11IStreamBase
 * Data::TrainPath::read(IStreamBase*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 750
 * Address: 0x004f9aa4  Size: 0x1e4
 * Instruction mode: ARM
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: reviewed record responsibility:Data::TrainPath
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 750
 * Status: analysis listing
 */

004f9aa4 <_ZN4Data9TrainPath4readEP11IStreamBase>:
  4f9aa4:	e92d41f0 	push	{r4, r5, r6, r7, r8, lr}
  4f9aa8:	e1a05001 	mov	r5, r1
  4f9aac:	e24dd008 	sub	sp, sp, #8	; 0x8
  4f9ab0:	e3a03000 	mov	r3, #0	; 0x0
  4f9ab4:	e28d6004 	add	r6, sp, #4	; 0x4
  4f9ab8:	e1a04000 	mov	r4, r0
  4f9abc:	e1a01006 	mov	r1, r6
  4f9ac0:	e595c000 	ldr	ip, [r5]
  4f9ac4:	e1a00005 	mov	r0, r5
  4f9ac8:	e3a02004 	mov	r2, #4	; 0x4
  4f9acc:	e1a0e00f 	mov	lr, pc
  4f9ad0:	e59cf014 	ldr	pc, [ip, #20]
  4f9ad4:	e3a03001 	mov	r3, #1	; 0x1
  4f9ad8:	e3530000 	cmp	r3, #0	; 0x0
  4f9adc:	e58d3000 	str	r3, [sp]
  4f9ae0:	1a00000f 	bne	4f9b24 <_ZN4Data9TrainPath4readEP11IStreamBase+0x80>
  4f9ae4:	e2863002 	add	r3, r6, #2	; 0x2
  4f9ae8:	e2866001 	add	r6, r6, #1	; 0x1
  4f9aec:	e5d31001 	ldrb	r1, [r3, #1]
  4f9af0:	e1560003 	cmp	r6, r3
  4f9af4:	e5562001 	ldrb	r2, [r6, #-1]
  4f9af8:	e0212002 	eor	r2, r1, r2
  4f9afc:	e5462001 	strb	r2, [r6, #-1]
  4f9b00:	e5d31001 	ldrb	r1, [r3, #1]
  4f9b04:	e0222001 	eor	r2, r2, r1
  4f9b08:	e5c32001 	strb	r2, [r3, #1]
  4f9b0c:	e5561001 	ldrb	r1, [r6, #-1]
  4f9b10:	e2433001 	sub	r3, r3, #1	; 0x1
  4f9b14:	e0222001 	eor	r2, r2, r1
  4f9b18:	e5462001 	strb	r2, [r6, #-1]
  4f9b1c:	e2866001 	add	r6, r6, #1	; 0x1
  4f9b20:	3afffff1 	bcc	4f9aec <_ZN4Data9TrainPath4readEP11IStreamBase+0x48>
  4f9b24:	e59d8004 	ldr	r8, [sp, #4]
  4f9b28:	e5941004 	ldr	r1, [r4, #4]
  4f9b2c:	e3780113 	cmn	r8, #-1073741820	; 0xc0000004
  4f9b30:	e241300c 	sub	r3, r1, #12	; 0xc
  4f9b34:	e511200c 	ldr	r2, [r1, #-12]
  4f9b38:	8a000049 	bhi	4f9c64 <_ZN4Data9TrainPath4readEP11IStreamBase+0x1c0>
  4f9b3c:	e1580002 	cmp	r8, r2
  4f9b40:	e2846004 	add	r6, r4, #4	; 0x4
  4f9b44:	9a00001a 	bls	4f9bb4 <_ZN4Data9TrainPath4readEP11IStreamBase+0x110>
  4f9b48:	e0588002 	subs	r8, r8, r2
  4f9b4c:	1a000021 	bne	4f9bd8 <_ZN4Data9TrainPath4readEP11IStreamBase+0x134>
  4f9b50:	e5932008 	ldr	r2, [r3, #8]
  4f9b54:	e3520000 	cmp	r2, #0	; 0x0
  4f9b58:	ba00000f 	blt	4f9b9c <_ZN4Data9TrainPath4readEP11IStreamBase+0xf8>
  4f9b5c:	e59f0118 	ldr	r0, [pc, #280]	; 4f9c7c <_ZN4Data9TrainPath4readEP11IStreamBase+0x1d8>
  4f9b60:	e79f0000 	ldr	r0, [pc, r0]
  4f9b64:	e1530000 	cmp	r3, r0
  4f9b68:	0a00000b 	beq	4f9b9c <_ZN4Data9TrainPath4readEP11IStreamBase+0xf8>
  4f9b6c:	e3520000 	cmp	r2, #0	; 0x0
  4f9b70:	0a000006 	beq	4f9b90 <_ZN4Data9TrainPath4readEP11IStreamBase+0xec>
  4f9b74:	e3a01000 	mov	r1, #0	; 0x0
  4f9b78:	e1a00006 	mov	r0, r6
  4f9b7c:	e1a03001 	mov	r3, r1
  4f9b80:	e1a02001 	mov	r2, r1
  4f9b84:	ebfd68fd 	bl	453f80 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE9_M_mutateEjjj>
  4f9b88:	e5943004 	ldr	r3, [r4, #4]
  4f9b8c:	e243300c 	sub	r3, r3, #12	; 0xc
  4f9b90:	e3e02000 	mvn	r2, #0	; 0x0
  4f9b94:	e5832008 	str	r2, [r3, #8]
  4f9b98:	e5941004 	ldr	r1, [r4, #4]
  4f9b9c:	e1a00005 	mov	r0, r5
  4f9ba0:	e59d2004 	ldr	r2, [sp, #4]
  4f9ba4:	e3a03000 	mov	r3, #0	; 0x0
  4f9ba8:	ebfa561c 	bl	38f420 <_ZN12StreamReader12readStringExEP11IStreamBasePcy>
  4f9bac:	e28dd008 	add	sp, sp, #8	; 0x8
  4f9bb0:	e8bd81f0 	pop	{r4, r5, r6, r7, r8, pc}
  4f9bb4:	2affffe5 	bcs	4f9b50 <_ZN4Data9TrainPath4readEP11IStreamBase+0xac>
  4f9bb8:	e1a01008 	mov	r1, r8
  4f9bbc:	e3a03000 	mov	r3, #0	; 0x0
  4f9bc0:	e1a00006 	mov	r0, r6
  4f9bc4:	e0682002 	rsb	r2, r8, r2
  4f9bc8:	ebfd68ec 	bl	453f80 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE9_M_mutateEjjj>
  4f9bcc:	e5941004 	ldr	r1, [r4, #4]
  4f9bd0:	e241300c 	sub	r3, r1, #12	; 0xc
  4f9bd4:	eaffffdd 	b	4f9b50 <_ZN4Data9TrainPath4readEP11IStreamBase+0xac>
  4f9bd8:	e30f0ffc 	movw	r0, #65532	; 0xfffc
  4f9bdc:	e3430fff 	movt	r0, #16383	; 0x3fff
  4f9be0:	e0620000 	rsb	r0, r2, r0
  4f9be4:	e1580000 	cmp	r8, r0
  4f9be8:	8a000020 	bhi	4f9c70 <_ZN4Data9TrainPath4readEP11IStreamBase+0x1cc>
  4f9bec:	e5930004 	ldr	r0, [r3, #4]
  4f9bf0:	e0887002 	add	r7, r8, r2
  4f9bf4:	e1570000 	cmp	r7, r0
  4f9bf8:	8a000002 	bhi	4f9c08 <_ZN4Data9TrainPath4readEP11IStreamBase+0x164>
  4f9bfc:	e5933008 	ldr	r3, [r3, #8]
  4f9c00:	e3530000 	cmp	r3, #0	; 0x0
  4f9c04:	da000004 	ble	4f9c1c <_ZN4Data9TrainPath4readEP11IStreamBase+0x178>
  4f9c08:	e1a01007 	mov	r1, r7
  4f9c0c:	e1a00006 	mov	r0, r6
  4f9c10:	ebfc5918 	bl	410078 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE7reserveEj>
  4f9c14:	e5941004 	ldr	r1, [r4, #4]
  4f9c18:	e511200c 	ldr	r2, [r1, #-12]
  4f9c1c:	e3580001 	cmp	r8, #1	; 0x1
  4f9c20:	e0810002 	add	r0, r1, r2
  4f9c24:	03a03000 	moveq	r3, #0	; 0x0
  4f9c28:	07c13002 	strbeq	r3, [r1, r2]
  4f9c2c:	0a000002 	beq	4f9c3c <_ZN4Data9TrainPath4readEP11IStreamBase+0x198>
  4f9c30:	e1a02008 	mov	r2, r8
  4f9c34:	e3a01000 	mov	r1, #0	; 0x0
  4f9c38:	ebf9dbcc 	bl	370b70 <_ZN3glf11GlobalsBaseD1Ev-0x9d8>
  4f9c3c:	e5942004 	ldr	r2, [r4, #4]
  4f9c40:	e3a03000 	mov	r3, #0	; 0x0
  4f9c44:	e242100c 	sub	r1, r2, #12	; 0xc
  4f9c48:	e0810007 	add	r0, r1, r7
  4f9c4c:	e5813008 	str	r3, [r1, #8]
  4f9c50:	e502700c 	str	r7, [r2, #-12]
  4f9c54:	e5c0300c 	strb	r3, [r0, #12]
  4f9c58:	e5941004 	ldr	r1, [r4, #4]
  4f9c5c:	e241300c 	sub	r3, r1, #12	; 0xc
  4f9c60:	eaffffba 	b	4f9b50 <_ZN4Data9TrainPath4readEP11IStreamBase+0xac>
  4f9c64:	e59f0014 	ldr	r0, [pc, #20]	; 4f9c80 <_ZN4Data9TrainPath4readEP11IStreamBase+0x1dc>
  4f9c68:	e08f0000 	add	r0, pc, r0
  4f9c6c:	eb1cfe2f 	bl	c39530 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x13f4>
  4f9c70:	e59f000c 	ldr	r0, [pc, #12]	; 4f9c84 <_ZN4Data9TrainPath4readEP11IStreamBase+0x1e0>
  4f9c74:	e08f0000 	add	r0, pc, r0
  4f9c78:	eb1cfe2c 	bl	c39530 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x13f4>
  4f9c7c:	0098fafc 	.word	0x0098fafc
  4f9c80:	00834a64 	.word	0x00834a64
  4f9c84:	0083313c 	.word	0x0083313c

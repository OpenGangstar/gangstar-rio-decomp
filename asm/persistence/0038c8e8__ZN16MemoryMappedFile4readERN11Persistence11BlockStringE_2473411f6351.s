/* _ZN16MemoryMappedFile4readERN11Persistence11BlockStringE
 * MemoryMappedFile::read(Persistence::BlockString&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 6417
 * Address: 0x0038c8e8  Size: 0x174
 * Instruction mode: ARM
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: symbol scope:MemoryMappedFile
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 6417
 * Status: analysis listing
 */

0038c8e8 <_ZN16MemoryMappedFile4readERN11Persistence11BlockStringE>:
  38c8e8:	e92d4ff0 	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
  38c8ec:	e59f415c 	ldr	r4, [pc, #348]	; 38ca50 <_ZN16MemoryMappedFile4readERN11Persistence11BlockStringE+0x168>
  38c8f0:	e59f615c 	ldr	r6, [pc, #348]	; 38ca54 <_ZN16MemoryMappedFile4readERN11Persistence11BlockStringE+0x16c>
  38c8f4:	e24dda01 	sub	sp, sp, #4096	; 0x1000
  38c8f8:	e08f4004 	add	r4, pc, r4
  38c8fc:	e24dd02c 	sub	sp, sp, #44	; 0x2c
  38c900:	e28d7a01 	add	r7, sp, #4096	; 0x1000
  38c904:	e59fc14c 	ldr	ip, [pc, #332]	; 38ca58 <_ZN16MemoryMappedFile4readERN11Persistence11BlockStringE+0x170>
  38c908:	e794e006 	ldr	lr, [r4, r6]
  38c90c:	e30e3fd8 	movw	r3, #61400	; 0xefd8
  38c910:	e34f3fff 	movt	r3, #65535	; 0xffff
  38c914:	e1a0a001 	mov	sl, r1
  38c918:	e794c00c 	ldr	ip, [r4, ip]
  38c91c:	e1a0100d 	mov	r1, sp
  38c920:	e59ee000 	ldr	lr, [lr]
  38c924:	e3a0200c 	mov	r2, #12	; 0xc
  38c928:	e28cc008 	add	ip, ip, #8	; 0x8
  38c92c:	e1a09000 	mov	r9, r0
  38c930:	e28d5028 	add	r5, sp, #40	; 0x28
  38c934:	e587e024 	str	lr, [r7, #36]
  38c938:	e28dea01 	add	lr, sp, #4096	; 0x1000
  38c93c:	e28ee028 	add	lr, lr, #40	; 0x28
  38c940:	e2458028 	sub	r8, r5, #40	; 0x28
  38c944:	e78ec003 	str	ip, [lr, r3]
  38c948:	ebffffd4 	bl	38c8a0 <_ZN16MemoryMappedFile4readEPvj>
  38c94c:	e2507000 	subs	r7, r0, #0	; 0x0
  38c950:	1a000009 	bne	38c97c <_ZN16MemoryMappedFile4readERN11Persistence11BlockStringE+0x94>
  38c954:	e7943006 	ldr	r3, [r4, r6]
  38c958:	e28d1a01 	add	r1, sp, #4096	; 0x1000
  38c95c:	e1a00007 	mov	r0, r7
  38c960:	e5912024 	ldr	r2, [r1, #36]
  38c964:	e5933000 	ldr	r3, [r3]
  38c968:	e1520003 	cmp	r2, r3
  38c96c:	1a000036 	bne	38ca4c <_ZN16MemoryMappedFile4readERN11Persistence11BlockStringE+0x164>
  38c970:	e28dd02c 	add	sp, sp, #44	; 0x2c
  38c974:	e28dda01 	add	sp, sp, #4096	; 0x1000
  38c978:	e8bd8ff0 	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
  38c97c:	e5983004 	ldr	r3, [r8, #4]
  38c980:	e1a00009 	mov	r0, r9
  38c984:	e2451018 	sub	r1, r5, #24	; 0x18
  38c988:	e3a02004 	mov	r2, #4	; 0x4
  38c98c:	e58a3004 	str	r3, [sl, #4]
  38c990:	ebffffc2 	bl	38c8a0 <_ZN16MemoryMappedFile4readEPvj>
  38c994:	e2507000 	subs	r7, r0, #0	; 0x0
  38c998:	0affffed 	beq	38c954 <_ZN16MemoryMappedFile4readERN11Persistence11BlockStringE+0x6c>
  38c99c:	e30e3fe8 	movw	r3, #61416	; 0xefe8
  38c9a0:	e28d7a01 	add	r7, sp, #4096	; 0x1000
  38c9a4:	e34f3fff 	movt	r3, #65535	; 0xffff
  38c9a8:	e2877028 	add	r7, r7, #40	; 0x28
  38c9ac:	e245b004 	sub	fp, r5, #4	; 0x4
  38c9b0:	e1a00009 	mov	r0, r9
  38c9b4:	e7972003 	ldr	r2, [r7, r3]
  38c9b8:	e1a0100b 	mov	r1, fp
  38c9bc:	e2822001 	add	r2, r2, #1	; 0x1
  38c9c0:	e3520a01 	cmp	r2, #4096	; 0x1000
  38c9c4:	23a02a01 	movcs	r2, #4096	; 0x1000
  38c9c8:	ebffffb4 	bl	38c8a0 <_ZN16MemoryMappedFile4readEPvj>
  38c9cc:	e2507000 	subs	r7, r0, #0	; 0x0
  38c9d0:	0affffdf 	beq	38c954 <_ZN16MemoryMappedFile4readERN11Persistence11BlockStringE+0x6c>
  38c9d4:	e1a0100b 	mov	r1, fp
  38c9d8:	e245001c 	sub	r0, r5, #28	; 0x1c
  38c9dc:	e2452008 	sub	r2, r5, #8	; 0x8
  38c9e0:	e30e8fe4 	movw	r8, #61412	; 0xefe4
  38c9e4:	eb01a197 	bl	3f5048 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEEC1EPKcRKS2_>
  38c9e8:	e28dca01 	add	ip, sp, #4096	; 0x1000
  38c9ec:	e34f8fff 	movt	r8, #65535	; 0xffff
  38c9f0:	e28cc028 	add	ip, ip, #40	; 0x28
  38c9f4:	e59a000c 	ldr	r0, [sl, #12]
  38c9f8:	e79c3008 	ldr	r3, [ip, r8]
  38c9fc:	e1500003 	cmp	r0, r3
  38ca00:	0a00000d 	beq	38ca3c <_ZN16MemoryMappedFile4readERN11Persistence11BlockStringE+0x154>
  38ca04:	e245900c 	sub	r9, r5, #12	; 0xc
  38ca08:	e243000c 	sub	r0, r3, #12	; 0xc
  38ca0c:	e1a01009 	mov	r1, r9
  38ca10:	e2452010 	sub	r2, r5, #16	; 0x10
  38ca14:	eb01e1a1 	bl	4050a0 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE4_Rep7_M_grabERKS2_S6_>
  38ca18:	e1a01009 	mov	r1, r9
  38ca1c:	e1a0b000 	mov	fp, r0
  38ca20:	e59a000c 	ldr	r0, [sl, #12]
  38ca24:	e240000c 	sub	r0, r0, #12	; 0xc
  38ca28:	eb01e18c 	bl	405060 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE4_Rep10_M_disposeERKS2_>
  38ca2c:	e28dea01 	add	lr, sp, #4096	; 0x1000
  38ca30:	e28ee028 	add	lr, lr, #40	; 0x28
  38ca34:	e79e0008 	ldr	r0, [lr, r8]
  38ca38:	e58ab00c 	str	fp, [sl, #12]
  38ca3c:	e240000c 	sub	r0, r0, #12	; 0xc
  38ca40:	e2451014 	sub	r1, r5, #20	; 0x14
  38ca44:	eb01e185 	bl	405060 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE4_Rep10_M_disposeERKS2_>
  38ca48:	eaffffc1 	b	38c954 <_ZN16MemoryMappedFile4readERN11Persistence11BlockStringE+0x6c>
  38ca4c:	ebff8ff6 	bl	370a2c <_ZN3glf11GlobalsBaseD1Ev-0xb1c>
  38ca50:	00af8bac 	.word	0x00af8bac
  38ca54:	00004038 	.word	0x00004038
  38ca58:	00003e40 	.word	0x00003e40

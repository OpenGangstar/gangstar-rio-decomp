/* _ZN17CCustomFileSystem17createAndOpenFileEPKc
 * CCustomFileSystem::createAndOpenFile(char const*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 8498
 * Address: 0x00467b38  Size: 0x178
 * Instruction mode: ARM
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:CCustomFileSystem; source candidate from embedded path
 * Source file candidate: CCustomFileSystem.cpp
 * Section: .text
 * Alias symbol indices: 8498
 * Status: analysis listing
 */

00467b38 <_ZN17CCustomFileSystem17createAndOpenFileEPKc>:
  467b38:	e92d4ff0 	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
  467b3c:	e59f415c 	ldr	r4, [pc, #348]	; 467ca0 <_ZN17CCustomFileSystem17createAndOpenFileEPKc+0x168>
  467b40:	e59fa15c 	ldr	sl, [pc, #348]	; 467ca4 <_ZN17CCustomFileSystem17createAndOpenFileEPKc+0x16c>
  467b44:	e24ddf83 	sub	sp, sp, #524	; 0x20c
  467b48:	e08f4004 	add	r4, pc, r4
  467b4c:	e59f8154 	ldr	r8, [pc, #340]	; 467ca8 <_ZN17CCustomFileSystem17createAndOpenFileEPKc+0x170>
  467b50:	e1a07002 	mov	r7, r2
  467b54:	e1a05000 	mov	r5, r0
  467b58:	e794300a 	ldr	r3, [r4, sl]
  467b5c:	e1a06001 	mov	r6, r1
  467b60:	e28d9f41 	add	r9, sp, #260	; 0x104
  467b64:	e3a01000 	mov	r1, #0	; 0x0
  467b68:	e7940008 	ldr	r0, [r4, r8]
  467b6c:	e5933000 	ldr	r3, [r3]
  467b70:	e58d3204 	str	r3, [sp, #516]
  467b74:	eb1271dd 	bl	9042f0 <_ZN3glf18ReadWriteMutexLock9writeLockEj>
  467b78:	e1a01007 	mov	r1, r7
  467b7c:	e1a00009 	mov	r0, r9
  467b80:	ebfc2430 	bl	370c48 <_ZN3glf11GlobalsBaseD1Ev-0x900>
  467b84:	e59f3120 	ldr	r3, [pc, #288]	; 467cac <_ZN17CCustomFileSystem17createAndOpenFileEPKc+0x174>
  467b88:	e1a00007 	mov	r0, r7
  467b8c:	e7947003 	ldr	r7, [r4, r3]
  467b90:	e5971000 	ldr	r1, [r7]
  467b94:	eb12710b 	bl	903fc8 <_ZN3glf7StricmpEPKcS1_>
  467b98:	e3500000 	cmp	r0, #0	; 0x0
  467b9c:	0a000005 	beq	467bb8 <_ZN17CCustomFileSystem17createAndOpenFileEPKc+0x80>
  467ba0:	e5977000 	ldr	r7, [r7]
  467ba4:	e1a00009 	mov	r0, r9
  467ba8:	e1a01007 	mov	r1, r7
  467bac:	ebfc25d2 	bl	3712fc <_ZN3glf11GlobalsBaseD1Ev-0x24c>
  467bb0:	e250b000 	subs	fp, r0, #0	; 0x0
  467bb4:	1a000031 	bne	467c80 <_ZN17CCustomFileSystem17createAndOpenFileEPKc+0x148>
  467bb8:	e28d7004 	add	r7, sp, #4	; 0x4
  467bbc:	e1a02009 	mov	r2, r9
  467bc0:	e3a01c01 	mov	r1, #256	; 0x100
  467bc4:	e1a00007 	mov	r0, r7
  467bc8:	eb128f66 	bl	90b968 <_ZN3glf13NormalizePathEPcjPKc>
  467bcc:	e5963000 	ldr	r3, [r6]
  467bd0:	e1a00005 	mov	r0, r5
  467bd4:	e1a01006 	mov	r1, r6
  467bd8:	e1a02007 	mov	r2, r7
  467bdc:	e1a0e00f 	mov	lr, pc
  467be0:	e593f078 	ldr	pc, [r3, #120]
  467be4:	e5953000 	ldr	r3, [r5]
  467be8:	e3530000 	cmp	r3, #0	; 0x0
  467bec:	0a000009 	beq	467c18 <_ZN17CCustomFileSystem17createAndOpenFileEPKc+0xe0>
  467bf0:	e7940008 	ldr	r0, [r4, r8]
  467bf4:	eb12723c 	bl	9044ec <_ZN3glf18ReadWriteMutexLock11writeUnlockEv>
  467bf8:	e794300a 	ldr	r3, [r4, sl]
  467bfc:	e59d2204 	ldr	r2, [sp, #516]
  467c00:	e1a00005 	mov	r0, r5
  467c04:	e5933000 	ldr	r3, [r3]
  467c08:	e1520003 	cmp	r2, r3
  467c0c:	1a000022 	bne	467c9c <_ZN17CCustomFileSystem17createAndOpenFileEPKc+0x164>
  467c10:	e28ddf83 	add	sp, sp, #524	; 0x20c
  467c14:	e8bd8ff0 	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
  467c18:	e3a0102f 	mov	r1, #47	; 0x2f
  467c1c:	e1a00007 	mov	r0, r7
  467c20:	ebfc23c0 	bl	370b28 <_ZN3glf11GlobalsBaseD1Ev-0xa20>
  467c24:	e1a01006 	mov	r1, r6
  467c28:	e5963000 	ldr	r3, [r6]
  467c2c:	e3500000 	cmp	r0, #0	; 0x0
  467c30:	12802001 	addne	r2, r0, #1	; 0x1
  467c34:	02872001 	addeq	r2, r7, #1	; 0x1
  467c38:	e1a0000d 	mov	r0, sp
  467c3c:	e1a0e00f 	mov	lr, pc
  467c40:	e593f078 	ldr	pc, [r3, #120]
  467c44:	e59d6000 	ldr	r6, [sp]
  467c48:	e3560000 	cmp	r6, #0	; 0x0
  467c4c:	0a000001 	beq	467c58 <_ZN17CCustomFileSystem17createAndOpenFileEPKc+0x120>
  467c50:	e2860004 	add	r0, r6, #4	; 0x4
  467c54:	ebfc8657 	bl	3895b8 <_ZN6glitch21intrusive_ptr_add_refEPKNS_21IReferenceCountedBaseE>
  467c58:	e5950000 	ldr	r0, [r5]
  467c5c:	e5856000 	str	r6, [r5]
  467c60:	e3500000 	cmp	r0, #0	; 0x0
  467c64:	0a000000 	beq	467c6c <_ZN17CCustomFileSystem17createAndOpenFileEPKc+0x134>
  467c68:	ebfc865b 	bl	3895dc <_ZN6glitch21intrusive_ptr_releaseEPKNS_17IReferenceCountedE>
  467c6c:	e59d0000 	ldr	r0, [sp]
  467c70:	e3500000 	cmp	r0, #0	; 0x0
  467c74:	0affffdd 	beq	467bf0 <_ZN17CCustomFileSystem17createAndOpenFileEPKc+0xb8>
  467c78:	ebfc8657 	bl	3895dc <_ZN6glitch21intrusive_ptr_releaseEPKNS_17IReferenceCountedE>
  467c7c:	eaffffdb 	b	467bf0 <_ZN17CCustomFileSystem17createAndOpenFileEPKc+0xb8>
  467c80:	e1a00007 	mov	r0, r7
  467c84:	ebfc2236 	bl	370564 <_ZN3glf11GlobalsBaseD1Ev-0xfe4>
  467c88:	e2801001 	add	r1, r0, #1	; 0x1
  467c8c:	e1a00009 	mov	r0, r9
  467c90:	e08b1001 	add	r1, fp, r1
  467c94:	ebfc23eb 	bl	370c48 <_ZN3glf11GlobalsBaseD1Ev-0x900>
  467c98:	eaffffc6 	b	467bb8 <_ZN17CCustomFileSystem17createAndOpenFileEPKc+0x80>
  467c9c:	ebfc2362 	bl	370a2c <_ZN3glf11GlobalsBaseD1Ev-0xb1c>
  467ca0:	00a1d95c 	.word	0x00a1d95c
  467ca4:	00004038 	.word	0x00004038
  467ca8:	000015cc 	.word	0x000015cc
  467cac:	000049a8 	.word	0x000049a8

/* _ZN9AndroidOS11GetSDFolderEv
 * AndroidOS::GetSDFolder()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 14067
 * Address: 0x00377a64  Size: 0x130
 * Instruction mode: ARM
 * Gameplay area: app
 * Component: unassigned
 * Attribution evidence: symbol scope:AndroidOS
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 14067
 * Status: analysis listing
 */

00377a64 <_ZN9AndroidOS11GetSDFolderEv>:
  377a64:	e92d45f0 	push	{r4, r5, r6, r7, r8, sl, lr}
  377a68:	e59f4100 	ldr	r4, [pc, #256]	; 377b70 <_ZN9AndroidOS11GetSDFolderEv+0x10c>
  377a6c:	e59f5100 	ldr	r5, [pc, #256]	; 377b74 <_ZN9AndroidOS11GetSDFolderEv+0x110>
  377a70:	e24dd00c 	sub	sp, sp, #12	; 0xc
  377a74:	e08f4004 	add	r4, pc, r4
  377a78:	e7948005 	ldr	r8, [r4, r5]
  377a7c:	e1d870d0 	ldrsb	r7, [r8]
  377a80:	e3570000 	cmp	r7, #0	; 0x0
  377a84:	0a000002 	beq	377a94 <_ZN9AndroidOS11GetSDFolderEv+0x30>
  377a88:	e7940005 	ldr	r0, [r4, r5]
  377a8c:	e28dd00c 	add	sp, sp, #12	; 0xc
  377a90:	e8bd85f0 	pop	{r4, r5, r6, r7, r8, sl, pc}
  377a94:	ebfffec0 	bl	37759c <AndroidOS_GetEnv>
  377a98:	e59f30d8 	ldr	r3, [pc, #216]	; 377b78 <_ZN9AndroidOS11GetSDFolderEv+0x114>
  377a9c:	e59f20d8 	ldr	r2, [pc, #216]	; 377b7c <_ZN9AndroidOS11GetSDFolderEv+0x118>
  377aa0:	e794a003 	ldr	sl, [r4, r3]
  377aa4:	e08f2002 	add	r2, pc, r2
  377aa8:	e59f30d0 	ldr	r3, [pc, #208]	; 377b80 <_ZN9AndroidOS11GetSDFolderEv+0x11c>
  377aac:	e59a1000 	ldr	r1, [sl]
  377ab0:	e08f3003 	add	r3, pc, r3
  377ab4:	e590c000 	ldr	ip, [r0]
  377ab8:	e1a06000 	mov	r6, r0
  377abc:	e1a0e00f 	mov	lr, pc
  377ac0:	e59cf240 	ldr	pc, [ip, #576]
  377ac4:	e59a1000 	ldr	r1, [sl]
  377ac8:	e5963000 	ldr	r3, [r6]
  377acc:	e1a02000 	mov	r2, r0
  377ad0:	e1a00006 	mov	r0, r6
  377ad4:	e1a0e00f 	mov	lr, pc
  377ad8:	e593f244 	ldr	pc, [r3, #580]
  377adc:	e1a0a000 	mov	sl, r0
  377ae0:	e59f009c 	ldr	r0, [pc, #156]	; 377b84 <_ZN9AndroidOS11GetSDFolderEv+0x120>
  377ae4:	e08f0000 	add	r0, pc, r0
  377ae8:	eb000070 	bl	377cb0 <_ZN9AndroidOS12charToStringEPKc>
  377aec:	e59f2094 	ldr	r2, [pc, #148]	; 377b88 <_ZN9AndroidOS11GetSDFolderEv+0x124>
  377af0:	e58da000 	str	sl, [sp]
  377af4:	e7941002 	ldr	r1, [r4, r2]
  377af8:	e59f208c 	ldr	r2, [pc, #140]	; 377b8c <_ZN9AndroidOS11GetSDFolderEv+0x128>
  377afc:	e5911000 	ldr	r1, [r1]
  377b00:	e7942002 	ldr	r2, [r4, r2]
  377b04:	e5922000 	ldr	r2, [r2]
  377b08:	e1a03000 	mov	r3, r0
  377b0c:	e1a00006 	mov	r0, r6
  377b10:	ebffe710 	bl	371758 <_ZN7_JNIEnv22CallStaticObjectMethodEP7_jclassP10_jmethodIDz>
  377b14:	e5963000 	ldr	r3, [r6]
  377b18:	e1a02007 	mov	r2, r7
  377b1c:	e1a01000 	mov	r1, r0
  377b20:	e1a00006 	mov	r0, r6
  377b24:	e1a0e00f 	mov	lr, pc
  377b28:	e593f2a4 	ldr	pc, [r3, #676]
  377b2c:	e1d030d0 	ldrsb	r3, [r0]
  377b30:	e1a01000 	mov	r1, r0
  377b34:	e3530000 	cmp	r3, #0	; 0x0
  377b38:	1a000009 	bne	377b64 <_ZN9AndroidOS11GetSDFolderEv+0x100>
  377b3c:	e59f604c 	ldr	r6, [pc, #76]	; 377b90 <_ZN9AndroidOS11GetSDFolderEv+0x12c>
  377b40:	e1a0c008 	mov	ip, r8
  377b44:	e08f6006 	add	r6, pc, r6
  377b48:	e8b6000f 	ldm	r6!, {r0, r1, r2, r3}
  377b4c:	e8ac000f 	stmia	ip!, {r0, r1, r2, r3}
  377b50:	e8b6000f 	ldm	r6!, {r0, r1, r2, r3}
  377b54:	e8ac000f 	stmia	ip!, {r0, r1, r2, r3}
  377b58:	e5963000 	ldr	r3, [r6]
  377b5c:	e5cc3000 	strb	r3, [ip]
  377b60:	eaffffc8 	b	377a88 <_ZN9AndroidOS11GetSDFolderEv+0x24>
  377b64:	e1a00008 	mov	r0, r8
  377b68:	ebffe436 	bl	370c48 <strcpy@plt>
  377b6c:	eaffffc5 	b	377a88 <_ZN9AndroidOS11GetSDFolderEv+0x24>
  377b70:	00b0da30 	.word	0x00b0da30
  377b74:	00001274 	.word	0x00001274
  377b78:	00004468 	.word	0x00004468
  377b7c:	009188b8 	.word	0x009188b8
  377b80:	00918670 	.word	0x00918670
  377b84:	0091888c 	.word	0x0091888c
  377b88:	00001054 	.word	0x00001054
  377b8c:	000023a0 	.word	0x000023a0
  377b90:	00918838 	.word	0x00918838

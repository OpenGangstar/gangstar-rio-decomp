/* _ZN9AndroidOS13GetSaveFolderEv
 * AndroidOS::GetSaveFolder()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 23014
 * Address: 0x00377b94  Size: 0xd0
 * Instruction mode: ARM
 * Gameplay area: app
 * Component: unassigned
 * Attribution evidence: symbol scope:AndroidOS
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 23014
 * Status: analysis listing
 */

00377b94 <_ZN9AndroidOS13GetSaveFolderEv>:
  377b94:	e92d41f0 	push	{r4, r5, r6, r7, r8, lr}
  377b98:	e59f40b0 	ldr	r4, [pc, #176]	; 377c50 <_ZN9AndroidOS13GetSaveFolderEv+0xbc>
  377b9c:	e59f60b0 	ldr	r6, [pc, #176]	; 377c54 <_ZN9AndroidOS13GetSaveFolderEv+0xc0>
  377ba0:	e08f4004 	add	r4, pc, r4
  377ba4:	e7945006 	ldr	r5, [r4, r6]
  377ba8:	e1d570d0 	ldrsb	r7, [r5]
  377bac:	e3570000 	cmp	r7, #0	; 0x0
  377bb0:	0a000001 	beq	377bbc <_ZN9AndroidOS13GetSaveFolderEv+0x28>
  377bb4:	e7940006 	ldr	r0, [r4, r6]
  377bb8:	e8bd81f0 	pop	{r4, r5, r6, r7, r8, pc}
  377bbc:	ebfffe76 	bl	37759c <AndroidOS_GetEnv>
  377bc0:	e59f3090 	ldr	r3, [pc, #144]	; 377c58 <_ZN9AndroidOS13GetSaveFolderEv+0xc4>
  377bc4:	e7942003 	ldr	r2, [r4, r3]
  377bc8:	e59f308c 	ldr	r3, [pc, #140]	; 377c5c <_ZN9AndroidOS13GetSaveFolderEv+0xc8>
  377bcc:	e5921000 	ldr	r1, [r2]
  377bd0:	e7943003 	ldr	r3, [r4, r3]
  377bd4:	e5932000 	ldr	r2, [r3]
  377bd8:	e1a08000 	mov	r8, r0
  377bdc:	ebffe6dd 	bl	371758 <_ZN7_JNIEnv22CallStaticObjectMethodEP7_jclassP10_jmethodIDz>
  377be0:	e1a02007 	mov	r2, r7
  377be4:	e5983000 	ldr	r3, [r8]
  377be8:	e1a01000 	mov	r1, r0
  377bec:	e1a00008 	mov	r0, r8
  377bf0:	e1a0e00f 	mov	lr, pc
  377bf4:	e593f2a4 	ldr	pc, [r3, #676]
  377bf8:	e1d030d0 	ldrsb	r3, [r0]
  377bfc:	e1a01000 	mov	r1, r0
  377c00:	e3530000 	cmp	r3, #0	; 0x0
  377c04:	1a00000d 	bne	377c40 <_ZN9AndroidOS13GetSaveFolderEv+0xac>
  377c08:	e59f7050 	ldr	r7, [pc, #80]	; 377c60 <_ZN9AndroidOS13GetSaveFolderEv+0xcc>
  377c0c:	e1a0c005 	mov	ip, r5
  377c10:	e08f7007 	add	r7, pc, r7
  377c14:	e8b7000f 	ldm	r7!, {r0, r1, r2, r3}
  377c18:	e8ac000f 	stmia	ip!, {r0, r1, r2, r3}
  377c1c:	e8b7000f 	ldm	r7!, {r0, r1, r2, r3}
  377c20:	e8ac000f 	stmia	ip!, {r0, r1, r2, r3}
  377c24:	e897000f 	ldm	r7, {r0, r1, r2, r3}
  377c28:	e1a05823 	lsr	r5, r3, #16
  377c2c:	e8ac0007 	stmia	ip!, {r0, r1, r2}
  377c30:	e7940006 	ldr	r0, [r4, r6]
  377c34:	e0cc30b2 	strh	r3, [ip], #2
  377c38:	e5cc5000 	strb	r5, [ip]
  377c3c:	e8bd81f0 	pop	{r4, r5, r6, r7, r8, pc}
  377c40:	e1a00005 	mov	r0, r5
  377c44:	ebffe3ff 	bl	370c48 <strcpy@plt>
  377c48:	e7940006 	ldr	r0, [r4, r6]
  377c4c:	e8bd81f0 	pop	{r4, r5, r6, r7, r8, pc}
  377c50:	00b0d904 	.word	0x00b0d904
  377c54:	00003704 	.word	0x00003704
  377c58:	00001054 	.word	0x00001054
  377c5c:	00002f08 	.word	0x00002f08
  377c60:	00918790 	.word	0x00918790

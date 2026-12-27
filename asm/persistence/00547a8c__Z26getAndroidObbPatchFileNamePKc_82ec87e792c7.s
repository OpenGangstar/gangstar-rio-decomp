/* _Z26getAndroidObbPatchFileNamePKc
 * getAndroidObbPatchFileName(char const*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 16513
 * Address: 0x00547a8c  Size: 0xe8
 * Instruction mode: ARM
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: symbol scope:getAndroidObbPatchFileName
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 16513
 * Status: analysis listing
 */

00547a8c <_Z26getAndroidObbPatchFileNamePKc>:
  547a8c:	e59f30d0 	ldr	r3, [pc, #208]	; 547b64 <_Z26getAndroidObbPatchFileNamePKc+0xd8>
  547a90:	e3a02000 	mov	r2, #0	; 0x0
  547a94:	e92d4070 	push	{r4, r5, r6, lr}
  547a98:	e79f3003 	ldr	r3, [pc, r3]
  547a9c:	e24dd008 	sub	sp, sp, #8	; 0x8
  547aa0:	e1a06000 	mov	r6, r0
  547aa4:	e5933000 	ldr	r3, [r3]
  547aa8:	e28d1004 	add	r1, sp, #4	; 0x4
  547aac:	e1a00003 	mov	r0, r3
  547ab0:	e5933000 	ldr	r3, [r3]
  547ab4:	e1a0e00f 	mov	lr, pc
  547ab8:	e593f010 	ldr	pc, [r3, #16]
  547abc:	e59d3004 	ldr	r3, [sp, #4]
  547ac0:	e59f10a0 	ldr	r1, [pc, #160]	; 547b68 <_Z26getAndroidObbPatchFileNamePKc+0xdc>
  547ac4:	e1a00003 	mov	r0, r3
  547ac8:	e08f1001 	add	r1, pc, r1
  547acc:	e5933000 	ldr	r3, [r3]
  547ad0:	e1a0e00f 	mov	lr, pc
  547ad4:	e593f018 	ldr	pc, [r3, #24]
  547ad8:	e2504000 	subs	r4, r0, #0	; 0x0
  547adc:	0a00001d 	beq	547b58 <_Z26getAndroidObbPatchFileNamePKc+0xcc>
  547ae0:	e59d3004 	ldr	r3, [sp, #4]
  547ae4:	e1a01006 	mov	r1, r6
  547ae8:	e1a00003 	mov	r0, r3
  547aec:	e5933000 	ldr	r3, [r3]
  547af0:	e1a0e00f 	mov	lr, pc
  547af4:	e593f29c 	ldr	pc, [r3, #668]
  547af8:	e59d3004 	ldr	r3, [sp, #4]
  547afc:	e59f2068 	ldr	r2, [pc, #104]	; 547b6c <_Z26getAndroidObbPatchFileNamePKc+0xe0>
  547b00:	e1a01004 	mov	r1, r4
  547b04:	e593c000 	ldr	ip, [r3]
  547b08:	e08f2002 	add	r2, pc, r2
  547b0c:	e1a05000 	mov	r5, r0
  547b10:	e1a00003 	mov	r0, r3
  547b14:	e59f3054 	ldr	r3, [pc, #84]	; 547b70 <_Z26getAndroidObbPatchFileNamePKc+0xe4>
  547b18:	e08f3003 	add	r3, pc, r3
  547b1c:	e1a0e00f 	mov	lr, pc
  547b20:	e59cf1c4 	ldr	pc, [ip, #452]
  547b24:	e1a03005 	mov	r3, r5
  547b28:	e1a01004 	mov	r1, r4
  547b2c:	e1a02000 	mov	r2, r0
  547b30:	e59d0004 	ldr	r0, [sp, #4]
  547b34:	ebf8a707 	bl	371758 <_ZN7_JNIEnv22CallStaticObjectMethodEP7_jclassP10_jmethodIDz>
  547b38:	e59d3004 	ldr	r3, [sp, #4]
  547b3c:	e3a02000 	mov	r2, #0	; 0x0
  547b40:	e1a01000 	mov	r1, r0
  547b44:	e1a00003 	mov	r0, r3
  547b48:	e5933000 	ldr	r3, [r3]
  547b4c:	e1a0e00f 	mov	lr, pc
  547b50:	e593f2a4 	ldr	pc, [r3, #676]
  547b54:	e1a05000 	mov	r5, r0
  547b58:	e1a00005 	mov	r0, r5
  547b5c:	e28dd008 	add	sp, sp, #8	; 0x8
  547b60:	e8bd8070 	pop	{r4, r5, r6, pc}
  547b64:	0093f708 	.word	0x0093f708
  547b68:	007ff228 	.word	0x007ff228
  547b6c:	007ff3c4 	.word	0x007ff3c4
  547b70:	007485f4 	.word	0x007485f4

/* _Z21getAndroidObbFileNamePKc
 * getAndroidObbFileName(char const*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 8477
 * Address: 0x005479a4  Size: 0xe8
 * Instruction mode: ARM
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: symbol scope:getAndroidObbFileName
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 8477
 * Status: analysis listing
 */

005479a4 <_Z21getAndroidObbFileNamePKc>:
  5479a4:	e59f30d0 	ldr	r3, [pc, #208]	; 547a7c <_Z21getAndroidObbFileNamePKc+0xd8>
  5479a8:	e3a02000 	mov	r2, #0	; 0x0
  5479ac:	e92d4070 	push	{r4, r5, r6, lr}
  5479b0:	e79f3003 	ldr	r3, [pc, r3]
  5479b4:	e24dd008 	sub	sp, sp, #8	; 0x8
  5479b8:	e1a06000 	mov	r6, r0
  5479bc:	e5933000 	ldr	r3, [r3]
  5479c0:	e28d1004 	add	r1, sp, #4	; 0x4
  5479c4:	e1a00003 	mov	r0, r3
  5479c8:	e5933000 	ldr	r3, [r3]
  5479cc:	e1a0e00f 	mov	lr, pc
  5479d0:	e593f010 	ldr	pc, [r3, #16]
  5479d4:	e59d3004 	ldr	r3, [sp, #4]
  5479d8:	e59f10a0 	ldr	r1, [pc, #160]	; 547a80 <_Z21getAndroidObbFileNamePKc+0xdc>
  5479dc:	e1a00003 	mov	r0, r3
  5479e0:	e08f1001 	add	r1, pc, r1
  5479e4:	e5933000 	ldr	r3, [r3]
  5479e8:	e1a0e00f 	mov	lr, pc
  5479ec:	e593f018 	ldr	pc, [r3, #24]
  5479f0:	e2504000 	subs	r4, r0, #0	; 0x0
  5479f4:	0a00001d 	beq	547a70 <_Z21getAndroidObbFileNamePKc+0xcc>
  5479f8:	e59d3004 	ldr	r3, [sp, #4]
  5479fc:	e1a01006 	mov	r1, r6
  547a00:	e1a00003 	mov	r0, r3
  547a04:	e5933000 	ldr	r3, [r3]
  547a08:	e1a0e00f 	mov	lr, pc
  547a0c:	e593f29c 	ldr	pc, [r3, #668]
  547a10:	e59d3004 	ldr	r3, [sp, #4]
  547a14:	e59f2068 	ldr	r2, [pc, #104]	; 547a84 <_Z21getAndroidObbFileNamePKc+0xe0>
  547a18:	e1a01004 	mov	r1, r4
  547a1c:	e593c000 	ldr	ip, [r3]
  547a20:	e08f2002 	add	r2, pc, r2
  547a24:	e1a05000 	mov	r5, r0
  547a28:	e1a00003 	mov	r0, r3
  547a2c:	e59f3054 	ldr	r3, [pc, #84]	; 547a88 <_Z21getAndroidObbFileNamePKc+0xe4>
  547a30:	e08f3003 	add	r3, pc, r3
  547a34:	e1a0e00f 	mov	lr, pc
  547a38:	e59cf1c4 	ldr	pc, [ip, #452]
  547a3c:	e1a03005 	mov	r3, r5
  547a40:	e1a01004 	mov	r1, r4
  547a44:	e1a02000 	mov	r2, r0
  547a48:	e59d0004 	ldr	r0, [sp, #4]
  547a4c:	ebf8a741 	bl	371758 <_ZN7_JNIEnv22CallStaticObjectMethodEP7_jclassP10_jmethodIDz>
  547a50:	e59d3004 	ldr	r3, [sp, #4]
  547a54:	e3a02000 	mov	r2, #0	; 0x0
  547a58:	e1a01000 	mov	r1, r0
  547a5c:	e1a00003 	mov	r0, r3
  547a60:	e5933000 	ldr	r3, [r3]
  547a64:	e1a0e00f 	mov	lr, pc
  547a68:	e593f2a4 	ldr	pc, [r3, #676]
  547a6c:	e1a05000 	mov	r5, r0
  547a70:	e1a00005 	mov	r0, r5
  547a74:	e28dd008 	add	sp, sp, #8	; 0x8
  547a78:	e8bd8070 	pop	{r4, r5, r6, pc}
  547a7c:	0093f7f0 	.word	0x0093f7f0
  547a80:	007ff310 	.word	0x007ff310
  547a84:	007ff49c 	.word	0x007ff49c
  547a88:	007486dc 	.word	0x007486dc

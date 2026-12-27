/* _Z17androidGetVersionPc
 * androidGetVersion(char*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 23745
 * Address: 0x00546e9c  Size: 0xe0
 * Instruction mode: ARM
 * Gameplay area: app
 * Component: unassigned
 * Attribution evidence: symbol scope:androidGetVersion
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 23745
 * Status: analysis listing
 */

00546e9c <_Z17androidGetVersionPc>:
  546e9c:	e59f30c8 	ldr	r3, [pc, #200]	; 546f6c <_Z17androidGetVersionPc+0xd0>
  546ea0:	e3a02000 	mov	r2, #0	; 0x0
  546ea4:	e92d4030 	push	{r4, r5, lr}
  546ea8:	e79f3003 	ldr	r3, [pc, r3]
  546eac:	e24dd00c 	sub	sp, sp, #12	; 0xc
  546eb0:	e1a05000 	mov	r5, r0
  546eb4:	e5933000 	ldr	r3, [r3]
  546eb8:	e28d1004 	add	r1, sp, #4	; 0x4
  546ebc:	e1a00003 	mov	r0, r3
  546ec0:	e5933000 	ldr	r3, [r3]
  546ec4:	e1a0e00f 	mov	lr, pc
  546ec8:	e593f010 	ldr	pc, [r3, #16]
  546ecc:	e59d3004 	ldr	r3, [sp, #4]
  546ed0:	e59f1098 	ldr	r1, [pc, #152]	; 546f70 <_Z17androidGetVersionPc+0xd4>
  546ed4:	e1a00003 	mov	r0, r3
  546ed8:	e08f1001 	add	r1, pc, r1
  546edc:	e5933000 	ldr	r3, [r3]
  546ee0:	e1a0e00f 	mov	lr, pc
  546ee4:	e593f018 	ldr	pc, [r3, #24]
  546ee8:	e59d3004 	ldr	r3, [sp, #4]
  546eec:	e1a01000 	mov	r1, r0
  546ef0:	e1a00003 	mov	r0, r3
  546ef4:	e5933000 	ldr	r3, [r3]
  546ef8:	e1a0e00f 	mov	lr, pc
  546efc:	e593f064 	ldr	pc, [r3, #100]
  546f00:	e59d3004 	ldr	r3, [sp, #4]
  546f04:	e59f2068 	ldr	r2, [pc, #104]	; 546f74 <_Z17androidGetVersionPc+0xd8>
  546f08:	e593c000 	ldr	ip, [r3]
  546f0c:	e08f2002 	add	r2, pc, r2
  546f10:	e1a04000 	mov	r4, r0
  546f14:	e1a01000 	mov	r1, r0
  546f18:	e1a00003 	mov	r0, r3
  546f1c:	e59f3054 	ldr	r3, [pc, #84]	; 546f78 <_Z17androidGetVersionPc+0xdc>
  546f20:	e08f3003 	add	r3, pc, r3
  546f24:	e1a0e00f 	mov	lr, pc
  546f28:	e59cf1c4 	ldr	pc, [ip, #452]
  546f2c:	e1a01004 	mov	r1, r4
  546f30:	e1a02000 	mov	r2, r0
  546f34:	e59d0004 	ldr	r0, [sp, #4]
  546f38:	ebf8aa06 	bl	371758 <_ZN7_JNIEnv22CallStaticObjectMethodEP7_jclassP10_jmethodIDz>
  546f3c:	e59d3004 	ldr	r3, [sp, #4]
  546f40:	e3a02000 	mov	r2, #0	; 0x0
  546f44:	e1a01000 	mov	r1, r0
  546f48:	e1a00003 	mov	r0, r3
  546f4c:	e5933000 	ldr	r3, [r3]
  546f50:	e1a0e00f 	mov	lr, pc
  546f54:	e593f2a4 	ldr	pc, [r3, #676]
  546f58:	e1a01000 	mov	r1, r0
  546f5c:	e1a00005 	mov	r0, r5
  546f60:	ebf8a738 	bl	370c48 <_ZN3glf11GlobalsBaseD1Ev-0x900>
  546f64:	e28dd00c 	add	sp, sp, #12	; 0xc
  546f68:	e8bd8030 	pop	{r4, r5, pc}
  546f6c:	009402f8 	.word	0x009402f8
  546f70:	007ffe18 	.word	0x007ffe18
  546f74:	007ffe94 	.word	0x007ffe94
  546f78:	007493b0 	.word	0x007493b0

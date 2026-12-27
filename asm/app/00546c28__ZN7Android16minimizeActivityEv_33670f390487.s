/* _ZN7Android16minimizeActivityEv
 * Android::minimizeActivity()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 8766
 * Address: 0x00546c28  Size: 0xc4
 * Instruction mode: ARM
 * Gameplay area: app
 * Component: unassigned
 * Attribution evidence: symbol scope:Android
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 8766
 * Status: analysis listing
 */

00546c28 <_ZN7Android16minimizeActivityEv>:
  546c28:	e59f00a8 	ldr	r0, [pc, #168]	; 546cd8 <_ZN7Android16minimizeActivityEv+0xb0>
  546c2c:	e92d4010 	push	{r4, lr}
  546c30:	e08f0000 	add	r0, pc, r0
  546c34:	e24dd008 	sub	sp, sp, #8	; 0x8
  546c38:	eb0ef8b2 	bl	904f08 <_ZN3glf7Console7PrintlnEPKcz>
  546c3c:	e59f3098 	ldr	r3, [pc, #152]	; 546cdc <_ZN7Android16minimizeActivityEv+0xb4>
  546c40:	e3a02000 	mov	r2, #0	; 0x0
  546c44:	e28d1004 	add	r1, sp, #4	; 0x4
  546c48:	e79f3003 	ldr	r3, [pc, r3]
  546c4c:	e5933000 	ldr	r3, [r3]
  546c50:	e1a00003 	mov	r0, r3
  546c54:	e5933000 	ldr	r3, [r3]
  546c58:	e1a0e00f 	mov	lr, pc
  546c5c:	e593f010 	ldr	pc, [r3, #16]
  546c60:	e59d3004 	ldr	r3, [sp, #4]
  546c64:	e59f1074 	ldr	r1, [pc, #116]	; 546ce0 <_ZN7Android16minimizeActivityEv+0xb8>
  546c68:	e1a00003 	mov	r0, r3
  546c6c:	e08f1001 	add	r1, pc, r1
  546c70:	e5933000 	ldr	r3, [r3]
  546c74:	e1a0e00f 	mov	lr, pc
  546c78:	e593f018 	ldr	pc, [r3, #24]
  546c7c:	e59d3004 	ldr	r3, [sp, #4]
  546c80:	e1a01000 	mov	r1, r0
  546c84:	e1a00003 	mov	r0, r3
  546c88:	e5933000 	ldr	r3, [r3]
  546c8c:	e1a0e00f 	mov	lr, pc
  546c90:	e593f064 	ldr	pc, [r3, #100]
  546c94:	e59d3004 	ldr	r3, [sp, #4]
  546c98:	e59f2044 	ldr	r2, [pc, #68]	; 546ce4 <_ZN7Android16minimizeActivityEv+0xbc>
  546c9c:	e593c000 	ldr	ip, [r3]
  546ca0:	e08f2002 	add	r2, pc, r2
  546ca4:	e1a04000 	mov	r4, r0
  546ca8:	e1a01000 	mov	r1, r0
  546cac:	e1a00003 	mov	r0, r3
  546cb0:	e59f3030 	ldr	r3, [pc, #48]	; 546ce8 <_ZN7Android16minimizeActivityEv+0xc0>
  546cb4:	e08f3003 	add	r3, pc, r3
  546cb8:	e1a0e00f 	mov	lr, pc
  546cbc:	e59cf1c4 	ldr	pc, [ip, #452]
  546cc0:	e1a01004 	mov	r1, r4
  546cc4:	e1a02000 	mov	r2, r0
  546cc8:	e59d0004 	ldr	r0, [sp, #4]
  546ccc:	ebf8aad5 	bl	371828 <_ZN7_JNIEnv20CallStaticVoidMethodEP7_jclassP10_jmethodIDz>
  546cd0:	e28dd008 	add	sp, sp, #8	; 0x8
  546cd4:	e8bd8010 	pop	{r4, pc}
  546cd8:	008000a8 	.word	0x008000a8
  546cdc:	00940558 	.word	0x00940558
  546ce0:	00800084 	.word	0x00800084
  546ce4:	00800080 	.word	0x00800080
  546ce8:	00748bf4 	.word	0x00748bf4

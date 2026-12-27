/* JNI_OnLoad
 * JNI_OnLoad
 * Annotated retail objdump listing for analysis.
 * Symbol index: 8707
 * Address: 0x00545ec0  Size: 0xb8
 * Instruction mode: ARM
 * Gameplay area: app
 * Component: unassigned
 * Attribution evidence: Android platform glue
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 8707
 * Status: analysis listing
 */

00545ec0 <JNI_OnLoad>:
  545ec0:	e92d4010 	push	{r4, lr}
  545ec4:	e1a04000 	mov	r4, r0
  545ec8:	e59f0094 	ldr	r0, [pc, #148]	; 545f64 <JNI_OnLoad+0xa4>
  545ecc:	e24dd008 	sub	sp, sp, #8	; 0x8
  545ed0:	e08f0000 	add	r0, pc, r0
  545ed4:	eb0efc0b 	bl	904f08 <_ZN3glf7Console7PrintlnEPKcz>
  545ed8:	e59f0088 	ldr	r0, [pc, #136]	; 545f68 <JNI_OnLoad+0xa8>
  545edc:	e1a01004 	mov	r1, r4
  545ee0:	e08f0000 	add	r0, pc, r0
  545ee4:	eb0efc07 	bl	904f08 <_ZN3glf7Console7PrintlnEPKcz>
  545ee8:	e3002004 	movw	r2, #4	; 0x4
  545eec:	e3402001 	movt	r2, #1	; 0x1
  545ef0:	e5943000 	ldr	r3, [r4]
  545ef4:	e1a00004 	mov	r0, r4
  545ef8:	e28d1004 	add	r1, sp, #4	; 0x4
  545efc:	e1a0e00f 	mov	lr, pc
  545f00:	e593f018 	ldr	pc, [r3, #24]
  545f04:	e3500000 	cmp	r0, #0	; 0x0
  545f08:	1a000010 	bne	545f50 <JNI_OnLoad+0x90>
  545f0c:	e1a00004 	mov	r0, r4
  545f10:	eb0ffa44 	bl	944828 <VoxSetJavaVM>
  545f14:	e3a00009 	mov	r0, #9	; 0x9
  545f18:	eb0ffa5a 	bl	944888 <VoxSetAndroidAPILevel>
  545f1c:	e59f3048 	ldr	r3, [pc, #72]	; 545f6c <JNI_OnLoad+0xac>
  545f20:	e59d2004 	ldr	r2, [sp, #4]
  545f24:	e1a00004 	mov	r0, r4
  545f28:	e79f3003 	ldr	r3, [pc, r3]
  545f2c:	e5832000 	str	r2, [r3]
  545f30:	e59f3038 	ldr	r3, [pc, #56]	; 545f70 <JNI_OnLoad+0xb0>
  545f34:	e79f3003 	ldr	r3, [pc, r3]
  545f38:	e5834000 	str	r4, [r3]
  545f3c:	ebf8c7df 	bl	377ec0 <InAppBilling_setJavaVM>
  545f40:	e3000004 	movw	r0, #4	; 0x4
  545f44:	e3400001 	movt	r0, #1	; 0x1
  545f48:	e28dd008 	add	sp, sp, #8	; 0x8
  545f4c:	e8bd8010 	pop	{r4, pc}
  545f50:	e59f001c 	ldr	r0, [pc, #28]	; 545f74 <JNI_OnLoad+0xb4>
  545f54:	e08f0000 	add	r0, pc, r0
  545f58:	eb0efbea 	bl	904f08 <_ZN3glf7Console7PrintlnEPKcz>
  545f5c:	e3e00000 	mvn	r0, #0	; 0x0
  545f60:	eafffff8 	b	545f48 <JNI_OnLoad+0x88>
  545f64:	00800c20 	.word	0x00800c20
  545f68:	00800c28 	.word	0x00800c28
  545f6c:	0094296c 	.word	0x0094296c
  545f70:	0094126c 	.word	0x0094126c
  545f74:	00800bc4 	.word	0x00800bc4

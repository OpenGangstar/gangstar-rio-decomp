/* _ZN11DataSharing13isSharedValueEPKc
 * DataSharing::isSharedValue(char const*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 7108
 * Address: 0x0037fac8  Size: 0x140
 * Instruction mode: ARM
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: symbol scope:DataSharing
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 7108
 * Status: analysis listing
 */

0037fac8 <_ZN11DataSharing13isSharedValueEPKc>:
  37fac8:	e92d41f0 	push	{r4, r5, r6, r7, r8, lr}
  37facc:	e59f4124 	ldr	r4, [pc, #292]	; 37fbf8 <_ZN11DataSharing13isSharedValueEPKc+0x130>
  37fad0:	e59f3124 	ldr	r3, [pc, #292]	; 37fbfc <_ZN11DataSharing13isSharedValueEPKc+0x134>
  37fad4:	e24dd008 	sub	sp, sp, #8	; 0x8
  37fad8:	e08f4004 	add	r4, pc, r4
  37fadc:	e28d6008 	add	r6, sp, #8	; 0x8
  37fae0:	e3002006 	movw	r2, #6	; 0x6
  37fae4:	e1a08000 	mov	r8, r0
  37fae8:	e7945003 	ldr	r5, [r4, r3]
  37faec:	e3402001 	movt	r2, #1	; 0x1
  37faf0:	e3a07000 	mov	r7, #0	; 0x0
  37faf4:	e5267004 	str	r7, [r6, #-4]!
  37faf8:	e1a01006 	mov	r1, r6
  37fafc:	e5953000 	ldr	r3, [r5]
  37fb00:	e1a00003 	mov	r0, r3
  37fb04:	e5933000 	ldr	r3, [r3]
  37fb08:	e1a0e00f 	mov	lr, pc
  37fb0c:	e593f018 	ldr	pc, [r3, #24]
  37fb10:	e3700002 	cmn	r0, #2	; 0x2
  37fb14:	0a000016 	beq	37fb74 <_ZN11DataSharing13isSharedValueEPKc+0xac>
  37fb18:	e1a00008 	mov	r0, r8
  37fb1c:	eb000039 	bl	37fc08 <_ZN11DataSharing12charToStringEPKc>
  37fb20:	e59f20d8 	ldr	r2, [pc, #216]	; 37fc00 <_ZN11DataSharing13isSharedValueEPKc+0x138>
  37fb24:	e7941002 	ldr	r1, [r4, r2]
  37fb28:	e59f20d4 	ldr	r2, [pc, #212]	; 37fc04 <_ZN11DataSharing13isSharedValueEPKc+0x13c>
  37fb2c:	e5911000 	ldr	r1, [r1]
  37fb30:	e7942002 	ldr	r2, [r4, r2]
  37fb34:	e5922000 	ldr	r2, [r2]
  37fb38:	e1a03000 	mov	r3, r0
  37fb3c:	e1a05000 	mov	r5, r0
  37fb40:	e59d0004 	ldr	r0, [sp, #4]
  37fb44:	ebffc710 	bl	37178c <_ZN7_JNIEnv23CallStaticBooleanMethodEP7_jclassP10_jmethodIDz>
  37fb48:	e59d3004 	ldr	r3, [sp, #4]
  37fb4c:	e1a01005 	mov	r1, r5
  37fb50:	e2504000 	subs	r4, r0, #0	; 0x0
  37fb54:	13a04001 	movne	r4, #1	; 0x1
  37fb58:	e1a00003 	mov	r0, r3
  37fb5c:	e5933000 	ldr	r3, [r3]
  37fb60:	e1a0e00f 	mov	lr, pc
  37fb64:	e593f05c 	ldr	pc, [r3, #92]
  37fb68:	e1a00004 	mov	r0, r4
  37fb6c:	e28dd008 	add	sp, sp, #8	; 0x8
  37fb70:	e8bd81f0 	pop	{r4, r5, r6, r7, r8, pc}
  37fb74:	e5953000 	ldr	r3, [r5]
  37fb78:	e1a01006 	mov	r1, r6
  37fb7c:	e1a02007 	mov	r2, r7
  37fb80:	e1a00003 	mov	r0, r3
  37fb84:	e5933000 	ldr	r3, [r3]
  37fb88:	e1a0e00f 	mov	lr, pc
  37fb8c:	e593f010 	ldr	pc, [r3, #16]
  37fb90:	e1a00008 	mov	r0, r8
  37fb94:	eb00001b 	bl	37fc08 <_ZN11DataSharing12charToStringEPKc>
  37fb98:	e59f2060 	ldr	r2, [pc, #96]	; 37fc00 <_ZN11DataSharing13isSharedValueEPKc+0x138>
  37fb9c:	e7941002 	ldr	r1, [r4, r2]
  37fba0:	e59f205c 	ldr	r2, [pc, #92]	; 37fc04 <_ZN11DataSharing13isSharedValueEPKc+0x13c>
  37fba4:	e5911000 	ldr	r1, [r1]
  37fba8:	e7942002 	ldr	r2, [r4, r2]
  37fbac:	e5922000 	ldr	r2, [r2]
  37fbb0:	e1a06000 	mov	r6, r0
  37fbb4:	e1a03000 	mov	r3, r0
  37fbb8:	e59d0004 	ldr	r0, [sp, #4]
  37fbbc:	ebffc6f2 	bl	37178c <_ZN7_JNIEnv23CallStaticBooleanMethodEP7_jclassP10_jmethodIDz>
  37fbc0:	e59d3004 	ldr	r3, [sp, #4]
  37fbc4:	e1a01006 	mov	r1, r6
  37fbc8:	e0504007 	subs	r4, r0, r7
  37fbcc:	13a04001 	movne	r4, #1	; 0x1
  37fbd0:	e1a00003 	mov	r0, r3
  37fbd4:	e5933000 	ldr	r3, [r3]
  37fbd8:	e1a0e00f 	mov	lr, pc
  37fbdc:	e593f05c 	ldr	pc, [r3, #92]
  37fbe0:	e5953000 	ldr	r3, [r5]
  37fbe4:	e1a00003 	mov	r0, r3
  37fbe8:	e5933000 	ldr	r3, [r3]
  37fbec:	e1a0e00f 	mov	lr, pc
  37fbf0:	e593f014 	ldr	pc, [r3, #20]
  37fbf4:	eaffffdb 	b	37fb68 <_ZN11DataSharing13isSharedValueEPKc+0xa0>
  37fbf8:	00b059cc 	.word	0x00b059cc
  37fbfc:	000030c4 	.word	0x000030c4
  37fc00:	00000ffc 	.word	0x00000ffc
  37fc04:	00003bcc 	.word	0x00003bcc

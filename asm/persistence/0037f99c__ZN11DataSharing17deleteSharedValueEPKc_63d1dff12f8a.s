/* _ZN11DataSharing17deleteSharedValueEPKc
 * DataSharing::deleteSharedValue(char const*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 14154
 * Address: 0x0037f99c  Size: 0x12c
 * Instruction mode: ARM
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: symbol scope:DataSharing
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 14154
 * Status: analysis listing
 */

0037f99c <_ZN11DataSharing17deleteSharedValueEPKc>:
  37f99c:	e92d41f0 	push	{r4, r5, r6, r7, r8, lr}
  37f9a0:	e59f4110 	ldr	r4, [pc, #272]	; 37fab8 <_ZN11DataSharing17deleteSharedValueEPKc+0x11c>
  37f9a4:	e59f3110 	ldr	r3, [pc, #272]	; 37fabc <_ZN11DataSharing17deleteSharedValueEPKc+0x120>
  37f9a8:	e24dd008 	sub	sp, sp, #8	; 0x8
  37f9ac:	e08f4004 	add	r4, pc, r4
  37f9b0:	e28d6008 	add	r6, sp, #8	; 0x8
  37f9b4:	e3002006 	movw	r2, #6	; 0x6
  37f9b8:	e1a08000 	mov	r8, r0
  37f9bc:	e7945003 	ldr	r5, [r4, r3]
  37f9c0:	e3402001 	movt	r2, #1	; 0x1
  37f9c4:	e3a07000 	mov	r7, #0	; 0x0
  37f9c8:	e5267004 	str	r7, [r6, #-4]!
  37f9cc:	e1a01006 	mov	r1, r6
  37f9d0:	e5953000 	ldr	r3, [r5]
  37f9d4:	e1a00003 	mov	r0, r3
  37f9d8:	e5933000 	ldr	r3, [r3]
  37f9dc:	e1a0e00f 	mov	lr, pc
  37f9e0:	e593f018 	ldr	pc, [r3, #24]
  37f9e4:	e3700002 	cmn	r0, #2	; 0x2
  37f9e8:	0a000013 	beq	37fa3c <_ZN11DataSharing17deleteSharedValueEPKc+0xa0>
  37f9ec:	e1a00008 	mov	r0, r8
  37f9f0:	eb000084 	bl	37fc08 <_ZN11DataSharing12charToStringEPKc>
  37f9f4:	e59f20c4 	ldr	r2, [pc, #196]	; 37fac0 <_ZN11DataSharing17deleteSharedValueEPKc+0x124>
  37f9f8:	e7941002 	ldr	r1, [r4, r2]
  37f9fc:	e59f20c0 	ldr	r2, [pc, #192]	; 37fac4 <_ZN11DataSharing17deleteSharedValueEPKc+0x128>
  37fa00:	e5911000 	ldr	r1, [r1]
  37fa04:	e7942002 	ldr	r2, [r4, r2]
  37fa08:	e5922000 	ldr	r2, [r2]
  37fa0c:	e1a03000 	mov	r3, r0
  37fa10:	e1a05000 	mov	r5, r0
  37fa14:	e59d0004 	ldr	r0, [sp, #4]
  37fa18:	ebffc782 	bl	371828 <_ZN7_JNIEnv20CallStaticVoidMethodEP7_jclassP10_jmethodIDz>
  37fa1c:	e59d3004 	ldr	r3, [sp, #4]
  37fa20:	e1a01005 	mov	r1, r5
  37fa24:	e1a00003 	mov	r0, r3
  37fa28:	e5933000 	ldr	r3, [r3]
  37fa2c:	e1a0e00f 	mov	lr, pc
  37fa30:	e593f05c 	ldr	pc, [r3, #92]
  37fa34:	e28dd008 	add	sp, sp, #8	; 0x8
  37fa38:	e8bd81f0 	pop	{r4, r5, r6, r7, r8, pc}
  37fa3c:	e5953000 	ldr	r3, [r5]
  37fa40:	e1a01006 	mov	r1, r6
  37fa44:	e1a02007 	mov	r2, r7
  37fa48:	e1a00003 	mov	r0, r3
  37fa4c:	e5933000 	ldr	r3, [r3]
  37fa50:	e1a0e00f 	mov	lr, pc
  37fa54:	e593f010 	ldr	pc, [r3, #16]
  37fa58:	e1a00008 	mov	r0, r8
  37fa5c:	eb000069 	bl	37fc08 <_ZN11DataSharing12charToStringEPKc>
  37fa60:	e59f2058 	ldr	r2, [pc, #88]	; 37fac0 <_ZN11DataSharing17deleteSharedValueEPKc+0x124>
  37fa64:	e7941002 	ldr	r1, [r4, r2]
  37fa68:	e59f2054 	ldr	r2, [pc, #84]	; 37fac4 <_ZN11DataSharing17deleteSharedValueEPKc+0x128>
  37fa6c:	e5911000 	ldr	r1, [r1]
  37fa70:	e7942002 	ldr	r2, [r4, r2]
  37fa74:	e5922000 	ldr	r2, [r2]
  37fa78:	e1a06000 	mov	r6, r0
  37fa7c:	e1a03000 	mov	r3, r0
  37fa80:	e59d0004 	ldr	r0, [sp, #4]
  37fa84:	ebffc767 	bl	371828 <_ZN7_JNIEnv20CallStaticVoidMethodEP7_jclassP10_jmethodIDz>
  37fa88:	e59d3004 	ldr	r3, [sp, #4]
  37fa8c:	e1a01006 	mov	r1, r6
  37fa90:	e1a00003 	mov	r0, r3
  37fa94:	e5933000 	ldr	r3, [r3]
  37fa98:	e1a0e00f 	mov	lr, pc
  37fa9c:	e593f05c 	ldr	pc, [r3, #92]
  37faa0:	e5953000 	ldr	r3, [r5]
  37faa4:	e1a00003 	mov	r0, r3
  37faa8:	e5933000 	ldr	r3, [r3]
  37faac:	e1a0e00f 	mov	lr, pc
  37fab0:	e593f014 	ldr	pc, [r3, #20]
  37fab4:	eaffffde 	b	37fa34 <_ZN11DataSharing17deleteSharedValueEPKc+0x98>
  37fab8:	00b05af8 	.word	0x00b05af8
  37fabc:	000030c4 	.word	0x000030c4
  37fac0:	00000ffc 	.word	0x00000ffc
  37fac4:	00001d58 	.word	0x00001d58

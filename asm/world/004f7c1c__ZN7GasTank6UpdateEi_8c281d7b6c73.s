/* _ZN7GasTank6UpdateEi
 * GasTank::Update(int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 12773
 * Address: 0x004f7c1c  Size: 0x128
 * Instruction mode: ARM
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:GasTank
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 12773
 * Status: analysis listing
 */

004f7c1c <_ZN7GasTank6UpdateEi>:
  4f7c1c:	e92d4070 	push	{r4, r5, r6, lr}
  4f7c20:	e1a04000 	mov	r4, r0
  4f7c24:	e24dd060 	sub	sp, sp, #96	; 0x60
  4f7c28:	ebfffaf9 	bl	4f6814 <_ZN10GameObject6UpdateEi>
  4f7c2c:	e1a00004 	mov	r0, r4
  4f7c30:	e5943000 	ldr	r3, [r4]
  4f7c34:	e1a0e00f 	mov	lr, pc
  4f7c38:	e593f098 	ldr	pc, [r3, #152]
  4f7c3c:	e3500000 	cmp	r0, #0	; 0x0
  4f7c40:	1a000001 	bne	4f7c4c <_ZN7GasTank6UpdateEi+0x30>
  4f7c44:	e28dd060 	add	sp, sp, #96	; 0x60
  4f7c48:	e8bd8070 	pop	{r4, r5, r6, pc}
  4f7c4c:	ebfa6437 	bl	390d30 <_ZN12SoundManager11getInstanceEv>
  4f7c50:	e1a01004 	mov	r1, r4
  4f7c54:	e5943000 	ldr	r3, [r4]
  4f7c58:	e1a05000 	mov	r5, r0
  4f7c5c:	e28d0054 	add	r0, sp, #84	; 0x54
  4f7c60:	e1a0e00f 	mov	lr, pc
  4f7c64:	e593f06c 	ldr	pc, [r3, #108]
  4f7c68:	e59f30c8 	ldr	r3, [pc, #200]	; 4f7d38 <_ZN7GasTank6UpdateEi+0x11c>
  4f7c6c:	e28d0048 	add	r0, sp, #72	; 0x48
  4f7c70:	e79f3003 	ldr	r3, [pc, r3]
  4f7c74:	e5933000 	ldr	r3, [r3]
  4f7c78:	e1a01003 	mov	r1, r3
  4f7c7c:	e5933000 	ldr	r3, [r3]
  4f7c80:	e1a0e00f 	mov	lr, pc
  4f7c84:	e593f06c 	ldr	pc, [r3, #108]
  4f7c88:	ed9d7a16 	flds	s14, [sp, #88]
  4f7c8c:	eddd7a13 	flds	s15, [sp, #76]
  4f7c90:	ee777a67 	fsubs	s15, s14, s15
  4f7c94:	eddd6a15 	flds	s13, [sp, #84]
  4f7c98:	ed9d7a12 	flds	s14, [sp, #72]
  4f7c9c:	ee677aa7 	fmuls	s15, s15, s15
  4f7ca0:	ee367ac7 	fsubs	s14, s13, s14
  4f7ca4:	eddd6a17 	flds	s13, [sp, #92]
  4f7ca8:	ee477a07 	fmacs	s15, s14, s14
  4f7cac:	ed9d7a14 	flds	s14, [sp, #80]
  4f7cb0:	ee367ac7 	fsubs	s14, s13, s14
  4f7cb4:	ee477a07 	fmacs	s15, s14, s14
  4f7cb8:	ed9f7a1d 	flds	s14, [pc, #116]
  4f7cbc:	eef47ac7 	fcmpes	s15, s14
  4f7cc0:	eef1fa10 	fmstat
  4f7cc4:	4a000005 	bmi	4f7ce0 <_ZN7GasTank6UpdateEi+0xc4>
  4f7cc8:	e59f106c 	ldr	r1, [pc, #108]	; 4f7d3c <_ZN7GasTank6UpdateEi+0x120>
  4f7ccc:	e1a00005 	mov	r0, r5
  4f7cd0:	e3a025fe 	mov	r2, #1065353216	; 0x3f800000
  4f7cd4:	e08f1001 	add	r1, pc, r1
  4f7cd8:	eb012609 	bl	541504 <_ZN12SoundManager4stopEPKcf>
  4f7cdc:	eaffffd8 	b	4f7c44 <_ZN7GasTank6UpdateEi+0x28>
  4f7ce0:	e28d603c 	add	r6, sp, #60	; 0x3c
  4f7ce4:	e1a01004 	mov	r1, r4
  4f7ce8:	e1a00006 	mov	r0, r6
  4f7cec:	e5943000 	ldr	r3, [r4]
  4f7cf0:	e1a0e00f 	mov	lr, pc
  4f7cf4:	e593f06c 	ldr	pc, [r3, #108]
  4f7cf8:	eef77a00 	fconsts	s15, #112
  4f7cfc:	e59f203c 	ldr	r2, [pc, #60]	; 4f7d40 <_ZN7GasTank6UpdateEi+0x124>
  4f7d00:	e28d4010 	add	r4, sp, #16	; 0x10
  4f7d04:	e1a00004 	mov	r0, r4
  4f7d08:	e1a01005 	mov	r1, r5
  4f7d0c:	e1a03006 	mov	r3, r6
  4f7d10:	e08f2002 	add	r2, pc, r2
  4f7d14:	e3a0c001 	mov	ip, #1	; 0x1
  4f7d18:	e58dc004 	str	ip, [sp, #4]
  4f7d1c:	e58dc000 	str	ip, [sp]
  4f7d20:	edcd7a02 	fsts	s15, [sp, #8]
  4f7d24:	eb00954f 	bl	51d268 <_ZNSt6vectorIP8Teleport13GameAllocatorIS1_EED1Ev+0x23ac>
  4f7d28:	e1a00004 	mov	r0, r4
  4f7d2c:	eb1082b1 	bl	9187f8 <_ZN3vox13EmitterHandleD1Ev>
  4f7d30:	eaffffc3 	b	4f7c44 <_ZN7GasTank6UpdateEi+0x28>
  4f7d34:	4a742400 	.word	0x4a742400
  4f7d38:	00990f7c 	.word	0x00990f7c
  4f7d3c:	0084bf94 	.word	0x0084bf94
  4f7d40:	0084bf58 	.word	0x0084bf58

/* _ZN5Jesus17setDestroyedStateEb
 * Jesus::setDestroyedState(bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 10043
 * Address: 0x004f8c0c  Size: 0x218
 * Instruction mode: ARM
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:Jesus
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 10043
 * Status: analysis listing
 */

004f8c0c <_ZN5Jesus17setDestroyedStateEb>:
  4f8c0c:	e3510000 	cmp	r1, #0	; 0x0
  4f8c10:	e92d41f0 	push	{r4, r5, r6, r7, r8, lr}
  4f8c14:	e1a04000 	mov	r4, r0
  4f8c18:	1a000038 	bne	4f8d00 <_ZN5Jesus17setDestroyedStateEb+0xf4>
  4f8c1c:	e5903100 	ldr	r3, [r0, #256]
  4f8c20:	e59020c0 	ldr	r2, [r0, #192]
  4f8c24:	e3530000 	cmp	r3, #0	; 0x0
  4f8c28:	e5c010ec 	strb	r1, [r0, #236]
  4f8c2c:	e58020b8 	str	r2, [r0, #184]
  4f8c30:	0a00000b 	beq	4f8c64 <_ZN5Jesus17setDestroyedStateEb+0x58>
  4f8c34:	e1a00003 	mov	r0, r3
  4f8c38:	e3a015fe 	mov	r1, #1065353216	; 0x3f800000
  4f8c3c:	e5933000 	ldr	r3, [r3]
  4f8c40:	e1a0e00f 	mov	lr, pc
  4f8c44:	e593f04c 	ldr	pc, [r3, #76]
  4f8c48:	e5943100 	ldr	r3, [r4, #256]
  4f8c4c:	e59f11ac 	ldr	r1, [pc, #428]	; 4f8e00 <_ZN5Jesus17setDestroyedStateEb+0x1f4>
  4f8c50:	e1a00003 	mov	r0, r3
  4f8c54:	e08f1001 	add	r1, pc, r1
  4f8c58:	e5933000 	ldr	r3, [r3]
  4f8c5c:	e1a0e00f 	mov	lr, pc
  4f8c60:	e593f018 	ldr	pc, [r3, #24]
  4f8c64:	e59f3198 	ldr	r3, [pc, #408]	; 4f8e04 <_ZN5Jesus17setDestroyedStateEb+0x1f8>
  4f8c68:	e79f6003 	ldr	r6, [pc, r3]
  4f8c6c:	e5965000 	ldr	r5, [r6]
  4f8c70:	e3550000 	cmp	r5, #0	; 0x0
  4f8c74:	0a00001b 	beq	4f8ce8 <_ZN5Jesus17setDestroyedStateEb+0xdc>
  4f8c78:	e5953000 	ldr	r3, [r5]
  4f8c7c:	e3a01001 	mov	r1, #1	; 0x1
  4f8c80:	e513000c 	ldr	r0, [r3, #-12]
  4f8c84:	e2800004 	add	r0, r0, #4	; 0x4
  4f8c88:	e0850000 	add	r0, r5, r0
  4f8c8c:	ebfa37eb 	bl	386c40 <__aeabi_uwrite8+0x610>
  4f8c90:	e5953000 	ldr	r3, [r5]
  4f8c94:	e513000c 	ldr	r0, [r3, #-12]
  4f8c98:	e0850000 	add	r0, r5, r0
  4f8c9c:	ebfa424e 	bl	3895dc <_ZN6glitch21intrusive_ptr_releaseEPKNS_17IReferenceCountedE>
  4f8ca0:	e5965000 	ldr	r5, [r6]
  4f8ca4:	e3550000 	cmp	r5, #0	; 0x0
  4f8ca8:	0a000042 	beq	4f8db8 <_ZN5Jesus17setDestroyedStateEb+0x1ac>
  4f8cac:	e5953000 	ldr	r3, [r5]
  4f8cb0:	e3a01001 	mov	r1, #1	; 0x1
  4f8cb4:	e513000c 	ldr	r0, [r3, #-12]
  4f8cb8:	e2800004 	add	r0, r0, #4	; 0x4
  4f8cbc:	e0850000 	add	r0, r5, r0
  4f8cc0:	ebfa37de 	bl	386c40 <__aeabi_uwrite8+0x610>
  4f8cc4:	e1a00005 	mov	r0, r5
  4f8cc8:	e5953000 	ldr	r3, [r5]
  4f8ccc:	e3a01001 	mov	r1, #1	; 0x1
  4f8cd0:	e1a0e00f 	mov	lr, pc
  4f8cd4:	e593f054 	ldr	pc, [r3, #84]
  4f8cd8:	e5953000 	ldr	r3, [r5]
  4f8cdc:	e513000c 	ldr	r0, [r3, #-12]
  4f8ce0:	e0850000 	add	r0, r5, r0
  4f8ce4:	ebfa423c 	bl	3895dc <_ZN6glitch21intrusive_ptr_releaseEPKNS_17IReferenceCountedE>
  4f8ce8:	e59400b0 	ldr	r0, [r4, #176]
  4f8cec:	e3500000 	cmp	r0, #0	; 0x0
  4f8cf0:	08bd81f0 	popeq	{r4, r5, r6, r7, r8, pc}
  4f8cf4:	e3a01001 	mov	r1, #1	; 0x1
  4f8cf8:	e8bd41f0 	pop	{r4, r5, r6, r7, r8, lr}
  4f8cfc:	ea11c5d4 	b	96a454 <_ZN6b2Body9SetActiveEb>
  4f8d00:	e3a03000 	mov	r3, #0	; 0x0
  4f8d04:	e3a06001 	mov	r6, #1	; 0x1
  4f8d08:	e58030b8 	str	r3, [r0, #184]
  4f8d0c:	e5c060ec 	strb	r6, [r0, #236]
  4f8d10:	e5903000 	ldr	r3, [r0]
  4f8d14:	e1a0e00f 	mov	lr, pc
  4f8d18:	e593f014 	ldr	pc, [r3, #20]
  4f8d1c:	e59f30e4 	ldr	r3, [pc, #228]	; 4f8e08 <_ZN5Jesus17setDestroyedStateEb+0x1fc>
  4f8d20:	e79f7003 	ldr	r7, [pc, r3]
  4f8d24:	e5975000 	ldr	r5, [r7]
  4f8d28:	e3550000 	cmp	r5, #0	; 0x0
  4f8d2c:	0a00001b 	beq	4f8da0 <_ZN5Jesus17setDestroyedStateEb+0x194>
  4f8d30:	e5953000 	ldr	r3, [r5]
  4f8d34:	e1a01006 	mov	r1, r6
  4f8d38:	e513000c 	ldr	r0, [r3, #-12]
  4f8d3c:	e2800004 	add	r0, r0, #4	; 0x4
  4f8d40:	e0850000 	add	r0, r5, r0
  4f8d44:	ebfa37bd 	bl	386c40 <__aeabi_uwrite8+0x610>
  4f8d48:	e5953000 	ldr	r3, [r5]
  4f8d4c:	e513000c 	ldr	r0, [r3, #-12]
  4f8d50:	e0850000 	add	r0, r5, r0
  4f8d54:	ebfa4220 	bl	3895dc <_ZN6glitch21intrusive_ptr_releaseEPKNS_17IReferenceCountedE>
  4f8d58:	e5975000 	ldr	r5, [r7]
  4f8d5c:	e3550000 	cmp	r5, #0	; 0x0
  4f8d60:	0a00001d 	beq	4f8ddc <_ZN5Jesus17setDestroyedStateEb+0x1d0>
  4f8d64:	e5953000 	ldr	r3, [r5]
  4f8d68:	e1a01006 	mov	r1, r6
  4f8d6c:	e513000c 	ldr	r0, [r3, #-12]
  4f8d70:	e2800004 	add	r0, r0, #4	; 0x4
  4f8d74:	e0850000 	add	r0, r5, r0
  4f8d78:	ebfa37b0 	bl	386c40 <__aeabi_uwrite8+0x610>
  4f8d7c:	e1a00005 	mov	r0, r5
  4f8d80:	e5953000 	ldr	r3, [r5]
  4f8d84:	e3a01000 	mov	r1, #0	; 0x0
  4f8d88:	e1a0e00f 	mov	lr, pc
  4f8d8c:	e593f054 	ldr	pc, [r3, #84]
  4f8d90:	e5953000 	ldr	r3, [r5]
  4f8d94:	e513000c 	ldr	r0, [r3, #-12]
  4f8d98:	e0850000 	add	r0, r5, r0
  4f8d9c:	ebfa420e 	bl	3895dc <_ZN6glitch21intrusive_ptr_releaseEPKNS_17IReferenceCountedE>
  4f8da0:	e59400b0 	ldr	r0, [r4, #176]
  4f8da4:	e3500000 	cmp	r0, #0	; 0x0
  4f8da8:	08bd81f0 	popeq	{r4, r5, r6, r7, r8, pc}
  4f8dac:	e3a01000 	mov	r1, #0	; 0x0
  4f8db0:	e8bd41f0 	pop	{r4, r5, r6, r7, r8, lr}
  4f8db4:	ea11c5a6 	b	96a454 <_ZN6b2Body9SetActiveEb>
  4f8db8:	e59f004c 	ldr	r0, [pc, #76]	; 4f8e0c <_ZN5Jesus17setDestroyedStateEb+0x200>
  4f8dbc:	e3a010a6 	mov	r1, #166	; 0xa6
  4f8dc0:	e59f2048 	ldr	r2, [pc, #72]	; 4f8e10 <_ZN5Jesus17setDestroyedStateEb+0x204>
  4f8dc4:	e59f3048 	ldr	r3, [pc, #72]	; 4f8e14 <_ZN5Jesus17setDestroyedStateEb+0x208>
  4f8dc8:	e08f0000 	add	r0, pc, r0
  4f8dcc:	e08f2002 	add	r2, pc, r2
  4f8dd0:	e08f3003 	add	r3, pc, r3
  4f8dd4:	ebf9e169 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  4f8dd8:	eaffffb9 	b	4f8cc4 <_ZN5Jesus17setDestroyedStateEb+0xb8>
  4f8ddc:	e59f0034 	ldr	r0, [pc, #52]	; 4f8e18 <_ZN5Jesus17setDestroyedStateEb+0x20c>
  4f8de0:	e3a010a6 	mov	r1, #166	; 0xa6
  4f8de4:	e59f2030 	ldr	r2, [pc, #48]	; 4f8e1c <_ZN5Jesus17setDestroyedStateEb+0x210>
  4f8de8:	e59f3030 	ldr	r3, [pc, #48]	; 4f8e20 <_ZN5Jesus17setDestroyedStateEb+0x214>
  4f8dec:	e08f0000 	add	r0, pc, r0
  4f8df0:	e08f2002 	add	r2, pc, r2
  4f8df4:	e08f3003 	add	r3, pc, r3
  4f8df8:	ebf9e160 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  4f8dfc:	eaffffde 	b	4f8d7c <_ZN5Jesus17setDestroyedStateEb+0x170>
  4f8e00:	00849cc8 	.word	0x00849cc8
  4f8e04:	00991104 	.word	0x00991104
  4f8e08:	0099104c 	.word	0x0099104c
  4f8e0c:	00830fcc 	.word	0x00830fcc
  4f8e10:	0084bcb4 	.word	0x0084bcb4
  4f8e14:	00831000 	.word	0x00831000
  4f8e18:	00830fa8 	.word	0x00830fa8
  4f8e1c:	0084bc90 	.word	0x0084bc90
  4f8e20:	00830fdc 	.word	0x00830fdc

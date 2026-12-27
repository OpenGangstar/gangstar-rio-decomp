/* _ZN5Jesus7OnEventEN10GameObject5EventEPv
 * Jesus::OnEvent(GameObject::Event, void*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 31218
 * Address: 0x004f8a48  Size: 0x14c
 * Instruction mode: ARM
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:Jesus
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 31218
 * Status: analysis listing
 */

004f8a48 <_ZN5Jesus7OnEventEN10GameObject5EventEPv>:
  4f8a48:	e3510004 	cmp	r1, #4	; 0x4
  4f8a4c:	e92d4070 	push	{r4, r5, r6, lr}
  4f8a50:	e1a04000 	mov	r4, r0
  4f8a54:	18bd8070 	popne	{r4, r5, r6, pc}
  4f8a58:	e5903100 	ldr	r3, [r0, #256]
  4f8a5c:	e3530000 	cmp	r3, #0	; 0x0
  4f8a60:	0a00000b 	beq	4f8a94 <_ZN5Jesus7OnEventEN10GameObject5EventEPv+0x4c>
  4f8a64:	e1a00003 	mov	r0, r3
  4f8a68:	e3a01000 	mov	r1, #0	; 0x0
  4f8a6c:	e5933000 	ldr	r3, [r3]
  4f8a70:	e1a0e00f 	mov	lr, pc
  4f8a74:	e593f044 	ldr	pc, [r3, #68]
  4f8a78:	e5943100 	ldr	r3, [r4, #256]
  4f8a7c:	e59f10fc 	ldr	r1, [pc, #252]	; 4f8b80 <_ZN5Jesus7OnEventEN10GameObject5EventEPv+0x138>
  4f8a80:	e1a00003 	mov	r0, r3
  4f8a84:	e08f1001 	add	r1, pc, r1
  4f8a88:	e5933000 	ldr	r3, [r3]
  4f8a8c:	e1a0e00f 	mov	lr, pc
  4f8a90:	e593f018 	ldr	pc, [r3, #24]
  4f8a94:	e59f30e8 	ldr	r3, [pc, #232]	; 4f8b84 <_ZN5Jesus7OnEventEN10GameObject5EventEPv+0x13c>
  4f8a98:	e79f6003 	ldr	r6, [pc, r3]
  4f8a9c:	e5965000 	ldr	r5, [r6]
  4f8aa0:	e3550000 	cmp	r5, #0	; 0x0
  4f8aa4:	0a00001b 	beq	4f8b18 <_ZN5Jesus7OnEventEN10GameObject5EventEPv+0xd0>
  4f8aa8:	e5953000 	ldr	r3, [r5]
  4f8aac:	e3a01001 	mov	r1, #1	; 0x1
  4f8ab0:	e513000c 	ldr	r0, [r3, #-12]
  4f8ab4:	e2800004 	add	r0, r0, #4	; 0x4
  4f8ab8:	e0850000 	add	r0, r5, r0
  4f8abc:	ebfa385f 	bl	386c40 <__aeabi_uwrite8+0x610>
  4f8ac0:	e5953000 	ldr	r3, [r5]
  4f8ac4:	e513000c 	ldr	r0, [r3, #-12]
  4f8ac8:	e0850000 	add	r0, r5, r0
  4f8acc:	ebfa42c2 	bl	3895dc <_ZN6glitch21intrusive_ptr_releaseEPKNS_17IReferenceCountedE>
  4f8ad0:	e5965000 	ldr	r5, [r6]
  4f8ad4:	e3550000 	cmp	r5, #0	; 0x0
  4f8ad8:	0a00001f 	beq	4f8b5c <_ZN5Jesus7OnEventEN10GameObject5EventEPv+0x114>
  4f8adc:	e5953000 	ldr	r3, [r5]
  4f8ae0:	e3a01001 	mov	r1, #1	; 0x1
  4f8ae4:	e513000c 	ldr	r0, [r3, #-12]
  4f8ae8:	e2800004 	add	r0, r0, #4	; 0x4
  4f8aec:	e0850000 	add	r0, r5, r0
  4f8af0:	ebfa3852 	bl	386c40 <__aeabi_uwrite8+0x610>
  4f8af4:	e1a00005 	mov	r0, r5
  4f8af8:	e5953000 	ldr	r3, [r5]
  4f8afc:	e3a01000 	mov	r1, #0	; 0x0
  4f8b00:	e1a0e00f 	mov	lr, pc
  4f8b04:	e593f054 	ldr	pc, [r3, #84]
  4f8b08:	e5953000 	ldr	r3, [r5]
  4f8b0c:	e513000c 	ldr	r0, [r3, #-12]
  4f8b10:	e0850000 	add	r0, r5, r0
  4f8b14:	ebfa42b0 	bl	3895dc <_ZN6glitch21intrusive_ptr_releaseEPKNS_17IReferenceCountedE>
  4f8b18:	e59400b0 	ldr	r0, [r4, #176]
  4f8b1c:	e3500000 	cmp	r0, #0	; 0x0
  4f8b20:	0a000001 	beq	4f8b2c <_ZN5Jesus7OnEventEN10GameObject5EventEPv+0xe4>
  4f8b24:	e3a01000 	mov	r1, #0	; 0x0
  4f8b28:	eb11c649 	bl	96a454 <_ZN6b2Body9SetActiveEb>
  4f8b2c:	e59430b4 	ldr	r3, [r4, #180]
  4f8b30:	e3130801 	tst	r3, #65536	; 0x10000
  4f8b34:	08bd8070 	popeq	{r4, r5, r6, pc}
  4f8b38:	e1a00004 	mov	r0, r4
  4f8b3c:	e3a01000 	mov	r1, #0	; 0x0
  4f8b40:	e3a02001 	mov	r2, #1	; 0x1
  4f8b44:	e5943000 	ldr	r3, [r4]
  4f8b48:	e1a0e00f 	mov	lr, pc
  4f8b4c:	e593f144 	ldr	pc, [r3, #324]
  4f8b50:	ebfa6032 	bl	390c20 <_ZN13ScriptManager11getInstanceEv>
  4f8b54:	e8bd4070 	pop	{r4, r5, r6, lr}
  4f8b58:	ea017143 	b	55506c <_ZN13ScriptManager12taggedKilledEv>
  4f8b5c:	e59f0024 	ldr	r0, [pc, #36]	; 4f8b88 <_ZN5Jesus7OnEventEN10GameObject5EventEPv+0x140>
  4f8b60:	e3a010a6 	mov	r1, #166	; 0xa6
  4f8b64:	e59f2020 	ldr	r2, [pc, #32]	; 4f8b8c <_ZN5Jesus7OnEventEN10GameObject5EventEPv+0x144>
  4f8b68:	e59f3020 	ldr	r3, [pc, #32]	; 4f8b90 <_ZN5Jesus7OnEventEN10GameObject5EventEPv+0x148>
  4f8b6c:	e08f0000 	add	r0, pc, r0
  4f8b70:	e08f2002 	add	r2, pc, r2
  4f8b74:	e08f3003 	add	r3, pc, r3
  4f8b78:	ebf9e200 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  4f8b7c:	eaffffdc 	b	4f8af4 <_ZN5Jesus7OnEventEN10GameObject5EventEPv+0xac>
  4f8b80:	0084b25c 	.word	0x0084b25c
  4f8b84:	009912d4 	.word	0x009912d4
  4f8b88:	00831228 	.word	0x00831228
  4f8b8c:	0084bf10 	.word	0x0084bf10
  4f8b90:	0083125c 	.word	0x0083125c

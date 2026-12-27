/* _ZN4Lock5cleanEv
 * Lock::clean()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 17035
 * Address: 0x004a4f48  Size: 0xb8
 * Instruction mode: ARM
 * Gameplay area: core
 * Component: unassigned
 * Attribution evidence: symbol scope:Lock; source candidate from embedded path
 * Source file candidate: Lock.cpp
 * Section: .text
 * Alias symbol indices: 17035
 * Status: analysis listing
 */

004a4f48 <_ZN4Lock5cleanEv>:
  4a4f48:	e92d4070 	push	{r4, r5, r6, lr}
  4a4f4c:	e59f50a4 	ldr	r5, [pc, #164]	; 4a4ff8 <_ZN4Lock5cleanEv+0xb0>
  4a4f50:	e59f60a4 	ldr	r6, [pc, #164]	; 4a4ffc <_ZN4Lock5cleanEv+0xb4>
  4a4f54:	e08f5005 	add	r5, pc, r5
  4a4f58:	e7953006 	ldr	r3, [r5, r6]
  4a4f5c:	e5934000 	ldr	r4, [r3]
  4a4f60:	e3540000 	cmp	r4, #0	; 0x0
  4a4f64:	08bd8070 	popeq	{r4, r5, r6, pc}
  4a4f68:	e2840018 	add	r0, r4, #24	; 0x18
  4a4f6c:	ebfd3eac 	bl	3f4a24 <_ZN5boost13intrusive_ptrIN6glitch5video9CMaterialEED1Ev>
  4a4f70:	e5943014 	ldr	r3, [r4, #20]
  4a4f74:	e3530000 	cmp	r3, #0	; 0x0
  4a4f78:	0a000003 	beq	4a4f8c <_ZN4Lock5cleanEv+0x44>
  4a4f7c:	e5932000 	ldr	r2, [r3]
  4a4f80:	e512000c 	ldr	r0, [r2, #-12]
  4a4f84:	e0830000 	add	r0, r3, r0
  4a4f88:	ebfb9193 	bl	3895dc <_ZN6glitch21intrusive_ptr_releaseEPKNS_17IReferenceCountedE>
  4a4f8c:	e5943010 	ldr	r3, [r4, #16]
  4a4f90:	e3530000 	cmp	r3, #0	; 0x0
  4a4f94:	0a000003 	beq	4a4fa8 <_ZN4Lock5cleanEv+0x60>
  4a4f98:	e5932000 	ldr	r2, [r3]
  4a4f9c:	e512000c 	ldr	r0, [r2, #-12]
  4a4fa0:	e0830000 	add	r0, r3, r0
  4a4fa4:	ebfb918c 	bl	3895dc <_ZN6glitch21intrusive_ptr_releaseEPKNS_17IReferenceCountedE>
  4a4fa8:	e594300c 	ldr	r3, [r4, #12]
  4a4fac:	e3530000 	cmp	r3, #0	; 0x0
  4a4fb0:	0a000003 	beq	4a4fc4 <_ZN4Lock5cleanEv+0x7c>
  4a4fb4:	e5932000 	ldr	r2, [r3]
  4a4fb8:	e512000c 	ldr	r0, [r2, #-12]
  4a4fbc:	e0830000 	add	r0, r3, r0
  4a4fc0:	ebfb9185 	bl	3895dc <_ZN6glitch21intrusive_ptr_releaseEPKNS_17IReferenceCountedE>
  4a4fc4:	e5943008 	ldr	r3, [r4, #8]
  4a4fc8:	e3530000 	cmp	r3, #0	; 0x0
  4a4fcc:	0a000003 	beq	4a4fe0 <_ZN4Lock5cleanEv+0x98>
  4a4fd0:	e5932000 	ldr	r2, [r3]
  4a4fd4:	e512000c 	ldr	r0, [r2, #-12]
  4a4fd8:	e0830000 	add	r0, r3, r0
  4a4fdc:	ebfb917e 	bl	3895dc <_ZN6glitch21intrusive_ptr_releaseEPKNS_17IReferenceCountedE>
  4a4fe0:	e1a00004 	mov	r0, r4
  4a4fe4:	ebfb9d9e 	bl	38c664 <_ZdlPv>
  4a4fe8:	e7953006 	ldr	r3, [r5, r6]
  4a4fec:	e3a02000 	mov	r2, #0	; 0x0
  4a4ff0:	e5832000 	str	r2, [r3]
  4a4ff4:	e8bd8070 	pop	{r4, r5, r6, pc}
  4a4ff8:	009e0550 	.word	0x009e0550
  4a4ffc:	00000a18 	.word	0x00000a18

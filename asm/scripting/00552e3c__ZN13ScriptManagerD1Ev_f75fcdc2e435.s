/* _ZN13ScriptManagerD1Ev
 * ScriptManager::~ScriptManager()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 34579
 * Address: 0x00552e3c  Size: 0x22c
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptManager; source candidate from embedded path
 * Source file candidate: ScriptManager.cpp
 * Section: .text
 * Alias symbol indices: 34579
 * Status: analysis listing
 */

00552e3c <_ZN13ScriptManagerD1Ev>:
  552e3c:	e92d41f0 	push	{r4, r5, r6, r7, r8, lr}
  552e40:	e59f6214 	ldr	r6, [pc, #532]	; 55305c <_ZN13ScriptManagerD1Ev+0x220>
  552e44:	e59f3214 	ldr	r3, [pc, #532]	; 553060 <_ZN13ScriptManagerD1Ev+0x224>
  552e48:	e1a05000 	mov	r5, r0
  552e4c:	e08f6006 	add	r6, pc, r6
  552e50:	e1a07000 	mov	r7, r0
  552e54:	e7963003 	ldr	r3, [r6, r3]
  552e58:	e2833008 	add	r3, r3, #8	; 0x8
  552e5c:	e48535a0 	str	r3, [r5], #1440
  552e60:	e59005a0 	ldr	r0, [r0, #1440]
  552e64:	e1500005 	cmp	r0, r5
  552e68:	0a000004 	beq	552e80 <_ZN13ScriptManagerD1Ev+0x44>
  552e6c:	e5904000 	ldr	r4, [r0]
  552e70:	ebf8e5fb 	bl	38c664 <_ZdlPv>
  552e74:	e1540005 	cmp	r4, r5
  552e78:	e1a00004 	mov	r0, r4
  552e7c:	1afffffa 	bne	552e6c <_ZN13ScriptManagerD1Ev+0x30>
  552e80:	e5974590 	ldr	r4, [r7, #1424]
  552e84:	e5978594 	ldr	r8, [r7, #1428]
  552e88:	e1540008 	cmp	r4, r8
  552e8c:	0a000054 	beq	552fe4 <_ZN13ScriptManagerD1Ev+0x1a8>
  552e90:	e59f31cc 	ldr	r3, [pc, #460]	; 553064 <_ZN13ScriptManagerD1Ev+0x228>
  552e94:	e7965003 	ldr	r5, [r6, r3]
  552e98:	e4946004 	ldr	r6, [r4], #4
  552e9c:	e246600c 	sub	r6, r6, #12	; 0xc
  552ea0:	e1560005 	cmp	r6, r5
  552ea4:	1a00005a 	bne	553014 <_ZN13ScriptManagerD1Ev+0x1d8>
  552ea8:	e1580004 	cmp	r8, r4
  552eac:	1afffff9 	bne	552e98 <_ZN13ScriptManagerD1Ev+0x5c>
  552eb0:	e5970590 	ldr	r0, [r7, #1424]
  552eb4:	e3500000 	cmp	r0, #0	; 0x0
  552eb8:	0a000001 	beq	552ec4 <_ZN13ScriptManagerD1Ev+0x88>
  552ebc:	e3a01000 	mov	r1, #0	; 0x0
  552ec0:	ebf8e52e 	bl	38c380 <_Z10CustomFreePvi>
  552ec4:	e5974584 	ldr	r4, [r7, #1412]
  552ec8:	e5978588 	ldr	r8, [r7, #1416]
  552ecc:	e1540008 	cmp	r4, r8
  552ed0:	0a000005 	beq	552eec <_ZN13ScriptManagerD1Ev+0xb0>
  552ed4:	e4946004 	ldr	r6, [r4], #4
  552ed8:	e246600c 	sub	r6, r6, #12	; 0xc
  552edc:	e1560005 	cmp	r6, r5
  552ee0:	1a000042 	bne	552ff0 <_ZN13ScriptManagerD1Ev+0x1b4>
  552ee4:	e1580004 	cmp	r8, r4
  552ee8:	1afffff9 	bne	552ed4 <_ZN13ScriptManagerD1Ev+0x98>
  552eec:	e5970584 	ldr	r0, [r7, #1412]
  552ef0:	e3500000 	cmp	r0, #0	; 0x0
  552ef4:	0a000001 	beq	552f00 <_ZN13ScriptManagerD1Ev+0xc4>
  552ef8:	e3a01000 	mov	r1, #0	; 0x0
  552efc:	ebf8e51f 	bl	38c380 <_Z10CustomFreePvi>
  552f00:	e5974570 	ldr	r4, [r7, #1392]
  552f04:	e244400c 	sub	r4, r4, #12	; 0xc
  552f08:	e1540005 	cmp	r4, r5
  552f0c:	1a000049 	bne	553038 <_ZN13ScriptManagerD1Ev+0x1fc>
  552f10:	e597055c 	ldr	r0, [r7, #1372]
  552f14:	e3500000 	cmp	r0, #0	; 0x0
  552f18:	0a000001 	beq	552f24 <_ZN13ScriptManagerD1Ev+0xe8>
  552f1c:	e3a01000 	mov	r1, #0	; 0x0
  552f20:	ebf8e516 	bl	38c380 <_Z10CustomFreePvi>
  552f24:	e5970550 	ldr	r0, [r7, #1360]
  552f28:	e3500000 	cmp	r0, #0	; 0x0
  552f2c:	0a000001 	beq	552f38 <_ZN13ScriptManagerD1Ev+0xfc>
  552f30:	e3a01000 	mov	r1, #0	; 0x0
  552f34:	ebf8e511 	bl	38c380 <_Z10CustomFreePvi>
  552f38:	e5974544 	ldr	r4, [r7, #1348]
  552f3c:	e3540000 	cmp	r4, #0	; 0x0
  552f40:	0a000007 	beq	552f64 <_ZN13ScriptManagerD1Ev+0x128>
  552f44:	e5943000 	ldr	r3, [r4]
  552f48:	e3a01001 	mov	r1, #1	; 0x1
  552f4c:	e513600c 	ldr	r6, [r3, #-12]
  552f50:	e0845006 	add	r5, r4, r6
  552f54:	e2850004 	add	r0, r5, #4	; 0x4
  552f58:	ebf8cf46 	bl	386c78 <__aeabi_uwrite8+0x648>
  552f5c:	e3500000 	cmp	r0, #0	; 0x0
  552f60:	0a000016 	beq	552fc0 <_ZN13ScriptManagerD1Ev+0x184>
  552f64:	e5974540 	ldr	r4, [r7, #1344]
  552f68:	e3540000 	cmp	r4, #0	; 0x0
  552f6c:	0a000007 	beq	552f90 <_ZN13ScriptManagerD1Ev+0x154>
  552f70:	e5943000 	ldr	r3, [r4]
  552f74:	e3a01001 	mov	r1, #1	; 0x1
  552f78:	e513600c 	ldr	r6, [r3, #-12]
  552f7c:	e0845006 	add	r5, r4, r6
  552f80:	e2850004 	add	r0, r5, #4	; 0x4
  552f84:	ebf8cf3b 	bl	386c78 <__aeabi_uwrite8+0x648>
  552f88:	e3500000 	cmp	r0, #0	; 0x0
  552f8c:	0a000001 	beq	552f98 <_ZN13ScriptManagerD1Ev+0x15c>
  552f90:	e1a00007 	mov	r0, r7
  552f94:	e8bd81f0 	pop	{r4, r5, r6, r7, r8, pc}
  552f98:	e1a00005 	mov	r0, r5
  552f9c:	e7943006 	ldr	r3, [r4, r6]
  552fa0:	e1a0e00f 	mov	lr, pc
  552fa4:	e593f008 	ldr	pc, [r3, #8]
  552fa8:	e7943006 	ldr	r3, [r4, r6]
  552fac:	e1a00005 	mov	r0, r5
  552fb0:	e1a0e00f 	mov	lr, pc
  552fb4:	e593f004 	ldr	pc, [r3, #4]
  552fb8:	e1a00007 	mov	r0, r7
  552fbc:	e8bd81f0 	pop	{r4, r5, r6, r7, r8, pc}
  552fc0:	e1a00005 	mov	r0, r5
  552fc4:	e7943006 	ldr	r3, [r4, r6]
  552fc8:	e1a0e00f 	mov	lr, pc
  552fcc:	e593f008 	ldr	pc, [r3, #8]
  552fd0:	e7943006 	ldr	r3, [r4, r6]
  552fd4:	e1a00005 	mov	r0, r5
  552fd8:	e1a0e00f 	mov	lr, pc
  552fdc:	e593f004 	ldr	pc, [r3, #4]
  552fe0:	eaffffdf 	b	552f64 <_ZN13ScriptManagerD1Ev+0x128>
  552fe4:	e59f3078 	ldr	r3, [pc, #120]	; 553064 <_ZN13ScriptManagerD1Ev+0x228>
  552fe8:	e7965003 	ldr	r5, [r6, r3]
  552fec:	eaffffaf 	b	552eb0 <_ZN13ScriptManagerD1Ev+0x74>
  552ff0:	e3e01000 	mvn	r1, #0	; 0x0
  552ff4:	e2860008 	add	r0, r6, #8	; 0x8
  552ff8:	eb1cc3b8 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  552ffc:	e3500000 	cmp	r0, #0	; 0x0
  553000:	caffffb7 	bgt	552ee4 <_ZN13ScriptManagerD1Ev+0xa8>
  553004:	e1a00006 	mov	r0, r6
  553008:	e3a01000 	mov	r1, #0	; 0x0
  55300c:	ebf8e4db 	bl	38c380 <_Z10CustomFreePvi>
  553010:	eaffffb3 	b	552ee4 <_ZN13ScriptManagerD1Ev+0xa8>
  553014:	e3e01000 	mvn	r1, #0	; 0x0
  553018:	e2860008 	add	r0, r6, #8	; 0x8
  55301c:	eb1cc3af 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  553020:	e3500000 	cmp	r0, #0	; 0x0
  553024:	caffff9f 	bgt	552ea8 <_ZN13ScriptManagerD1Ev+0x6c>
  553028:	e1a00006 	mov	r0, r6
  55302c:	e3a01000 	mov	r1, #0	; 0x0
  553030:	ebf8e4d2 	bl	38c380 <_Z10CustomFreePvi>
  553034:	eaffff9b 	b	552ea8 <_ZN13ScriptManagerD1Ev+0x6c>
  553038:	e2840008 	add	r0, r4, #8	; 0x8
  55303c:	e3e01000 	mvn	r1, #0	; 0x0
  553040:	eb1cc3a6 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  553044:	e3500000 	cmp	r0, #0	; 0x0
  553048:	caffffb0 	bgt	552f10 <_ZN13ScriptManagerD1Ev+0xd4>
  55304c:	e1a00004 	mov	r0, r4
  553050:	e3a01000 	mov	r1, #0	; 0x0
  553054:	ebf8e4c9 	bl	38c380 <_Z10CustomFreePvi>
  553058:	eaffffac 	b	552f10 <_ZN13ScriptManagerD1Ev+0xd4>
  55305c:	00932658 	.word	0x00932658
  553060:	00001c90 	.word	0x00001c90
  553064:	000041b8 	.word	0x000041b8

/* _ZN13ScriptManagerD2Ev
 * ScriptManager::~ScriptManager()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 1210
 * Address: 0x00552c10  Size: 0x22c
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptManager; source candidate from embedded path
 * Source file candidate: ScriptManager.cpp
 * Section: .text
 * Alias symbol indices: 1210
 * Status: analysis listing
 */

00552c10 <_ZN13ScriptManagerD2Ev>:
  552c10:	e92d41f0 	push	{r4, r5, r6, r7, r8, lr}
  552c14:	e59f6214 	ldr	r6, [pc, #532]	; 552e30 <_ZN13ScriptManagerD2Ev+0x220>
  552c18:	e59f3214 	ldr	r3, [pc, #532]	; 552e34 <_ZN13ScriptManagerD2Ev+0x224>
  552c1c:	e1a05000 	mov	r5, r0
  552c20:	e08f6006 	add	r6, pc, r6
  552c24:	e1a07000 	mov	r7, r0
  552c28:	e7963003 	ldr	r3, [r6, r3]
  552c2c:	e2833008 	add	r3, r3, #8	; 0x8
  552c30:	e48535a0 	str	r3, [r5], #1440
  552c34:	e59005a0 	ldr	r0, [r0, #1440]
  552c38:	e1500005 	cmp	r0, r5
  552c3c:	0a000004 	beq	552c54 <_ZN13ScriptManagerD2Ev+0x44>
  552c40:	e5904000 	ldr	r4, [r0]
  552c44:	ebf8e686 	bl	38c664 <_ZdlPv>
  552c48:	e1540005 	cmp	r4, r5
  552c4c:	e1a00004 	mov	r0, r4
  552c50:	1afffffa 	bne	552c40 <_ZN13ScriptManagerD2Ev+0x30>
  552c54:	e5974590 	ldr	r4, [r7, #1424]
  552c58:	e5978594 	ldr	r8, [r7, #1428]
  552c5c:	e1540008 	cmp	r4, r8
  552c60:	0a000054 	beq	552db8 <_ZN13ScriptManagerD2Ev+0x1a8>
  552c64:	e59f31cc 	ldr	r3, [pc, #460]	; 552e38 <_ZN13ScriptManagerD2Ev+0x228>
  552c68:	e7965003 	ldr	r5, [r6, r3]
  552c6c:	e4946004 	ldr	r6, [r4], #4
  552c70:	e246600c 	sub	r6, r6, #12	; 0xc
  552c74:	e1560005 	cmp	r6, r5
  552c78:	1a00005a 	bne	552de8 <_ZN13ScriptManagerD2Ev+0x1d8>
  552c7c:	e1580004 	cmp	r8, r4
  552c80:	1afffff9 	bne	552c6c <_ZN13ScriptManagerD2Ev+0x5c>
  552c84:	e5970590 	ldr	r0, [r7, #1424]
  552c88:	e3500000 	cmp	r0, #0	; 0x0
  552c8c:	0a000001 	beq	552c98 <_ZN13ScriptManagerD2Ev+0x88>
  552c90:	e3a01000 	mov	r1, #0	; 0x0
  552c94:	ebf8e5b9 	bl	38c380 <_Z10CustomFreePvi>
  552c98:	e5974584 	ldr	r4, [r7, #1412]
  552c9c:	e5978588 	ldr	r8, [r7, #1416]
  552ca0:	e1540008 	cmp	r4, r8
  552ca4:	0a000005 	beq	552cc0 <_ZN13ScriptManagerD2Ev+0xb0>
  552ca8:	e4946004 	ldr	r6, [r4], #4
  552cac:	e246600c 	sub	r6, r6, #12	; 0xc
  552cb0:	e1560005 	cmp	r6, r5
  552cb4:	1a000042 	bne	552dc4 <_ZN13ScriptManagerD2Ev+0x1b4>
  552cb8:	e1580004 	cmp	r8, r4
  552cbc:	1afffff9 	bne	552ca8 <_ZN13ScriptManagerD2Ev+0x98>
  552cc0:	e5970584 	ldr	r0, [r7, #1412]
  552cc4:	e3500000 	cmp	r0, #0	; 0x0
  552cc8:	0a000001 	beq	552cd4 <_ZN13ScriptManagerD2Ev+0xc4>
  552ccc:	e3a01000 	mov	r1, #0	; 0x0
  552cd0:	ebf8e5aa 	bl	38c380 <_Z10CustomFreePvi>
  552cd4:	e5974570 	ldr	r4, [r7, #1392]
  552cd8:	e244400c 	sub	r4, r4, #12	; 0xc
  552cdc:	e1540005 	cmp	r4, r5
  552ce0:	1a000049 	bne	552e0c <_ZN13ScriptManagerD2Ev+0x1fc>
  552ce4:	e597055c 	ldr	r0, [r7, #1372]
  552ce8:	e3500000 	cmp	r0, #0	; 0x0
  552cec:	0a000001 	beq	552cf8 <_ZN13ScriptManagerD2Ev+0xe8>
  552cf0:	e3a01000 	mov	r1, #0	; 0x0
  552cf4:	ebf8e5a1 	bl	38c380 <_Z10CustomFreePvi>
  552cf8:	e5970550 	ldr	r0, [r7, #1360]
  552cfc:	e3500000 	cmp	r0, #0	; 0x0
  552d00:	0a000001 	beq	552d0c <_ZN13ScriptManagerD2Ev+0xfc>
  552d04:	e3a01000 	mov	r1, #0	; 0x0
  552d08:	ebf8e59c 	bl	38c380 <_Z10CustomFreePvi>
  552d0c:	e5974544 	ldr	r4, [r7, #1348]
  552d10:	e3540000 	cmp	r4, #0	; 0x0
  552d14:	0a000007 	beq	552d38 <_ZN13ScriptManagerD2Ev+0x128>
  552d18:	e5943000 	ldr	r3, [r4]
  552d1c:	e3a01001 	mov	r1, #1	; 0x1
  552d20:	e513600c 	ldr	r6, [r3, #-12]
  552d24:	e0845006 	add	r5, r4, r6
  552d28:	e2850004 	add	r0, r5, #4	; 0x4
  552d2c:	ebf8cfd1 	bl	386c78 <__aeabi_uwrite8+0x648>
  552d30:	e3500000 	cmp	r0, #0	; 0x0
  552d34:	0a000016 	beq	552d94 <_ZN13ScriptManagerD2Ev+0x184>
  552d38:	e5974540 	ldr	r4, [r7, #1344]
  552d3c:	e3540000 	cmp	r4, #0	; 0x0
  552d40:	0a000007 	beq	552d64 <_ZN13ScriptManagerD2Ev+0x154>
  552d44:	e5943000 	ldr	r3, [r4]
  552d48:	e3a01001 	mov	r1, #1	; 0x1
  552d4c:	e513600c 	ldr	r6, [r3, #-12]
  552d50:	e0845006 	add	r5, r4, r6
  552d54:	e2850004 	add	r0, r5, #4	; 0x4
  552d58:	ebf8cfc6 	bl	386c78 <__aeabi_uwrite8+0x648>
  552d5c:	e3500000 	cmp	r0, #0	; 0x0
  552d60:	0a000001 	beq	552d6c <_ZN13ScriptManagerD2Ev+0x15c>
  552d64:	e1a00007 	mov	r0, r7
  552d68:	e8bd81f0 	pop	{r4, r5, r6, r7, r8, pc}
  552d6c:	e1a00005 	mov	r0, r5
  552d70:	e7943006 	ldr	r3, [r4, r6]
  552d74:	e1a0e00f 	mov	lr, pc
  552d78:	e593f008 	ldr	pc, [r3, #8]
  552d7c:	e7943006 	ldr	r3, [r4, r6]
  552d80:	e1a00005 	mov	r0, r5
  552d84:	e1a0e00f 	mov	lr, pc
  552d88:	e593f004 	ldr	pc, [r3, #4]
  552d8c:	e1a00007 	mov	r0, r7
  552d90:	e8bd81f0 	pop	{r4, r5, r6, r7, r8, pc}
  552d94:	e1a00005 	mov	r0, r5
  552d98:	e7943006 	ldr	r3, [r4, r6]
  552d9c:	e1a0e00f 	mov	lr, pc
  552da0:	e593f008 	ldr	pc, [r3, #8]
  552da4:	e7943006 	ldr	r3, [r4, r6]
  552da8:	e1a00005 	mov	r0, r5
  552dac:	e1a0e00f 	mov	lr, pc
  552db0:	e593f004 	ldr	pc, [r3, #4]
  552db4:	eaffffdf 	b	552d38 <_ZN13ScriptManagerD2Ev+0x128>
  552db8:	e59f3078 	ldr	r3, [pc, #120]	; 552e38 <_ZN13ScriptManagerD2Ev+0x228>
  552dbc:	e7965003 	ldr	r5, [r6, r3]
  552dc0:	eaffffaf 	b	552c84 <_ZN13ScriptManagerD2Ev+0x74>
  552dc4:	e3e01000 	mvn	r1, #0	; 0x0
  552dc8:	e2860008 	add	r0, r6, #8	; 0x8
  552dcc:	eb1cc443 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  552dd0:	e3500000 	cmp	r0, #0	; 0x0
  552dd4:	caffffb7 	bgt	552cb8 <_ZN13ScriptManagerD2Ev+0xa8>
  552dd8:	e1a00006 	mov	r0, r6
  552ddc:	e3a01000 	mov	r1, #0	; 0x0
  552de0:	ebf8e566 	bl	38c380 <_Z10CustomFreePvi>
  552de4:	eaffffb3 	b	552cb8 <_ZN13ScriptManagerD2Ev+0xa8>
  552de8:	e3e01000 	mvn	r1, #0	; 0x0
  552dec:	e2860008 	add	r0, r6, #8	; 0x8
  552df0:	eb1cc43a 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  552df4:	e3500000 	cmp	r0, #0	; 0x0
  552df8:	caffff9f 	bgt	552c7c <_ZN13ScriptManagerD2Ev+0x6c>
  552dfc:	e1a00006 	mov	r0, r6
  552e00:	e3a01000 	mov	r1, #0	; 0x0
  552e04:	ebf8e55d 	bl	38c380 <_Z10CustomFreePvi>
  552e08:	eaffff9b 	b	552c7c <_ZN13ScriptManagerD2Ev+0x6c>
  552e0c:	e2840008 	add	r0, r4, #8	; 0x8
  552e10:	e3e01000 	mvn	r1, #0	; 0x0
  552e14:	eb1cc431 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  552e18:	e3500000 	cmp	r0, #0	; 0x0
  552e1c:	caffffb0 	bgt	552ce4 <_ZN13ScriptManagerD2Ev+0xd4>
  552e20:	e1a00004 	mov	r0, r4
  552e24:	e3a01000 	mov	r1, #0	; 0x0
  552e28:	ebf8e554 	bl	38c380 <_Z10CustomFreePvi>
  552e2c:	eaffffac 	b	552ce4 <_ZN13ScriptManagerD2Ev+0xd4>
  552e30:	00932884 	.word	0x00932884
  552e34:	00001c90 	.word	0x00001c90
  552e38:	000041b8 	.word	0x000041b8

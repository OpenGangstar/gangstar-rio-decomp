/* _ZN3GPSD1Ev
 * GPS::~GPS()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 8882
 * Address: 0x0042b978  Size: 0x1c4
 * Instruction mode: ARM
 * Gameplay area: hud
 * Component: unassigned
 * Attribution evidence: symbol scope:GPS; source candidate from embedded path
 * Source file candidate: GPS.cpp
 * Section: .text
 * Alias symbol indices: 8882
 * Status: analysis listing
 */

0042b978 <_ZN3GPSD1Ev>:
  42b978:	e92d4070 	push	{r4, r5, r6, lr}
  42b97c:	e59050c4 	ldr	r5, [r0, #196]
  42b980:	e1a04000 	mov	r4, r0
  42b984:	e3550000 	cmp	r5, #0	; 0x0
  42b988:	0a000004 	beq	42b9a0 <_ZN3GPSD1Ev+0x28>
  42b98c:	e1a00005 	mov	r0, r5
  42b990:	e3a01001 	mov	r1, #1	; 0x1
  42b994:	ebfd6cb7 	bl	386c78 <__aeabi_uwrite8+0x648>
  42b998:	e3500000 	cmp	r0, #0	; 0x0
  42b99c:	0a000046 	beq	42babc <_ZN3GPSD1Ev+0x144>
  42b9a0:	e59450c0 	ldr	r5, [r4, #192]
  42b9a4:	e3550000 	cmp	r5, #0	; 0x0
  42b9a8:	0a000004 	beq	42b9c0 <_ZN3GPSD1Ev+0x48>
  42b9ac:	e2850004 	add	r0, r5, #4	; 0x4
  42b9b0:	e3a01001 	mov	r1, #1	; 0x1
  42b9b4:	ebfd6caf 	bl	386c78 <__aeabi_uwrite8+0x648>
  42b9b8:	e3500000 	cmp	r0, #0	; 0x0
  42b9bc:	0a000055 	beq	42bb18 <_ZN3GPSD1Ev+0x1a0>
  42b9c0:	e59450bc 	ldr	r5, [r4, #188]
  42b9c4:	e3550000 	cmp	r5, #0	; 0x0
  42b9c8:	0a000004 	beq	42b9e0 <_ZN3GPSD1Ev+0x68>
  42b9cc:	e2850004 	add	r0, r5, #4	; 0x4
  42b9d0:	e3a01001 	mov	r1, #1	; 0x1
  42b9d4:	ebfd6ca7 	bl	386c78 <__aeabi_uwrite8+0x648>
  42b9d8:	e3500000 	cmp	r0, #0	; 0x0
  42b9dc:	0a000044 	beq	42baf4 <_ZN3GPSD1Ev+0x17c>
  42b9e0:	e59450b8 	ldr	r5, [r4, #184]
  42b9e4:	e3550000 	cmp	r5, #0	; 0x0
  42b9e8:	0a000004 	beq	42ba00 <_ZN3GPSD1Ev+0x88>
  42b9ec:	e2850004 	add	r0, r5, #4	; 0x4
  42b9f0:	e3a01001 	mov	r1, #1	; 0x1
  42b9f4:	ebfd6c9f 	bl	386c78 <__aeabi_uwrite8+0x648>
  42b9f8:	e3500000 	cmp	r0, #0	; 0x0
  42b9fc:	0a000033 	beq	42bad0 <_ZN3GPSD1Ev+0x158>
  42ba00:	e59400ac 	ldr	r0, [r4, #172]
  42ba04:	e3500000 	cmp	r0, #0	; 0x0
  42ba08:	0a000001 	beq	42ba14 <_ZN3GPSD1Ev+0x9c>
  42ba0c:	e3a01000 	mov	r1, #0	; 0x0
  42ba10:	ebfd825a 	bl	38c380 <_Z10CustomFreePvi>
  42ba14:	e59400a0 	ldr	r0, [r4, #160]
  42ba18:	e3500000 	cmp	r0, #0	; 0x0
  42ba1c:	0a000001 	beq	42ba28 <_ZN3GPSD1Ev+0xb0>
  42ba20:	e3a01000 	mov	r1, #0	; 0x0
  42ba24:	ebfd8255 	bl	38c380 <_Z10CustomFreePvi>
  42ba28:	e5940094 	ldr	r0, [r4, #148]
  42ba2c:	e3500000 	cmp	r0, #0	; 0x0
  42ba30:	0a000001 	beq	42ba3c <_ZN3GPSD1Ev+0xc4>
  42ba34:	e3a01000 	mov	r1, #0	; 0x0
  42ba38:	ebfd8250 	bl	38c380 <_Z10CustomFreePvi>
  42ba3c:	e5940088 	ldr	r0, [r4, #136]
  42ba40:	e3500000 	cmp	r0, #0	; 0x0
  42ba44:	0a000001 	beq	42ba50 <_ZN3GPSD1Ev+0xd8>
  42ba48:	e3a01000 	mov	r1, #0	; 0x0
  42ba4c:	ebfd824b 	bl	38c380 <_Z10CustomFreePvi>
  42ba50:	e594007c 	ldr	r0, [r4, #124]
  42ba54:	e3500000 	cmp	r0, #0	; 0x0
  42ba58:	0a000001 	beq	42ba64 <_ZN3GPSD1Ev+0xec>
  42ba5c:	e3a01000 	mov	r1, #0	; 0x0
  42ba60:	ebfd8246 	bl	38c380 <_Z10CustomFreePvi>
  42ba64:	e5940070 	ldr	r0, [r4, #112]
  42ba68:	e3500000 	cmp	r0, #0	; 0x0
  42ba6c:	0a000001 	beq	42ba78 <_ZN3GPSD1Ev+0x100>
  42ba70:	e3a01000 	mov	r1, #0	; 0x0
  42ba74:	ebfd8241 	bl	38c380 <_Z10CustomFreePvi>
  42ba78:	e5940064 	ldr	r0, [r4, #100]
  42ba7c:	e3500000 	cmp	r0, #0	; 0x0
  42ba80:	0a000001 	beq	42ba8c <_ZN3GPSD1Ev+0x114>
  42ba84:	e3a01000 	mov	r1, #0	; 0x0
  42ba88:	ebfd823c 	bl	38c380 <_Z10CustomFreePvi>
  42ba8c:	e5940058 	ldr	r0, [r4, #88]
  42ba90:	e3500000 	cmp	r0, #0	; 0x0
  42ba94:	0a000001 	beq	42baa0 <_ZN3GPSD1Ev+0x128>
  42ba98:	e3a01000 	mov	r1, #0	; 0x0
  42ba9c:	ebfd8237 	bl	38c380 <_Z10CustomFreePvi>
  42baa0:	e594004c 	ldr	r0, [r4, #76]
  42baa4:	e3500000 	cmp	r0, #0	; 0x0
  42baa8:	0a000001 	beq	42bab4 <_ZN3GPSD1Ev+0x13c>
  42baac:	e3a01000 	mov	r1, #0	; 0x0
  42bab0:	ebfd8232 	bl	38c380 <_Z10CustomFreePvi>
  42bab4:	e1a00004 	mov	r0, r4
  42bab8:	e8bd8070 	pop	{r4, r5, r6, pc}
  42babc:	e1a00005 	mov	r0, r5
  42bac0:	eb0c4d54 	bl	73f018 <_ZN6glitch5video14CVertexStreamsD1Ev>
  42bac4:	e1a00005 	mov	r0, r5
  42bac8:	ebfd82e5 	bl	38c664 <_ZdlPv>
  42bacc:	eaffffb3 	b	42b9a0 <_ZN3GPSD1Ev+0x28>
  42bad0:	e1a00005 	mov	r0, r5
  42bad4:	e5953000 	ldr	r3, [r5]
  42bad8:	e1a0e00f 	mov	lr, pc
  42badc:	e593f008 	ldr	pc, [r3, #8]
  42bae0:	e1a00005 	mov	r0, r5
  42bae4:	e5953000 	ldr	r3, [r5]
  42bae8:	e1a0e00f 	mov	lr, pc
  42baec:	e593f004 	ldr	pc, [r3, #4]
  42baf0:	eaffffc2 	b	42ba00 <_ZN3GPSD1Ev+0x88>
  42baf4:	e1a00005 	mov	r0, r5
  42baf8:	e5953000 	ldr	r3, [r5]
  42bafc:	e1a0e00f 	mov	lr, pc
  42bb00:	e593f008 	ldr	pc, [r3, #8]
  42bb04:	e1a00005 	mov	r0, r5
  42bb08:	e5953000 	ldr	r3, [r5]
  42bb0c:	e1a0e00f 	mov	lr, pc
  42bb10:	e593f004 	ldr	pc, [r3, #4]
  42bb14:	eaffffb1 	b	42b9e0 <_ZN3GPSD1Ev+0x68>
  42bb18:	e1a00005 	mov	r0, r5
  42bb1c:	e5953000 	ldr	r3, [r5]
  42bb20:	e1a0e00f 	mov	lr, pc
  42bb24:	e593f008 	ldr	pc, [r3, #8]
  42bb28:	e1a00005 	mov	r0, r5
  42bb2c:	e5953000 	ldr	r3, [r5]
  42bb30:	e1a0e00f 	mov	lr, pc
  42bb34:	e593f004 	ldr	pc, [r3, #4]
  42bb38:	eaffffa0 	b	42b9c0 <_ZN3GPSD1Ev+0x48>

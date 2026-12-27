/* _ZN3GPSD2Ev
 * GPS::~GPS()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 15765
 * Address: 0x0042b7b4  Size: 0x1c4
 * Instruction mode: ARM
 * Gameplay area: hud
 * Component: unassigned
 * Attribution evidence: symbol scope:GPS; source candidate from embedded path
 * Source file candidate: GPS.cpp
 * Section: .text
 * Alias symbol indices: 15765
 * Status: analysis listing
 */

0042b7b4 <_ZN3GPSD2Ev>:
  42b7b4:	e92d4070 	push	{r4, r5, r6, lr}
  42b7b8:	e59050c4 	ldr	r5, [r0, #196]
  42b7bc:	e1a04000 	mov	r4, r0
  42b7c0:	e3550000 	cmp	r5, #0	; 0x0
  42b7c4:	0a000004 	beq	42b7dc <_ZN3GPSD2Ev+0x28>
  42b7c8:	e1a00005 	mov	r0, r5
  42b7cc:	e3a01001 	mov	r1, #1	; 0x1
  42b7d0:	ebfd6d28 	bl	386c78 <__aeabi_uwrite8+0x648>
  42b7d4:	e3500000 	cmp	r0, #0	; 0x0
  42b7d8:	0a000046 	beq	42b8f8 <_ZN3GPSD2Ev+0x144>
  42b7dc:	e59450c0 	ldr	r5, [r4, #192]
  42b7e0:	e3550000 	cmp	r5, #0	; 0x0
  42b7e4:	0a000004 	beq	42b7fc <_ZN3GPSD2Ev+0x48>
  42b7e8:	e2850004 	add	r0, r5, #4	; 0x4
  42b7ec:	e3a01001 	mov	r1, #1	; 0x1
  42b7f0:	ebfd6d20 	bl	386c78 <__aeabi_uwrite8+0x648>
  42b7f4:	e3500000 	cmp	r0, #0	; 0x0
  42b7f8:	0a000055 	beq	42b954 <_ZN3GPSD2Ev+0x1a0>
  42b7fc:	e59450bc 	ldr	r5, [r4, #188]
  42b800:	e3550000 	cmp	r5, #0	; 0x0
  42b804:	0a000004 	beq	42b81c <_ZN3GPSD2Ev+0x68>
  42b808:	e2850004 	add	r0, r5, #4	; 0x4
  42b80c:	e3a01001 	mov	r1, #1	; 0x1
  42b810:	ebfd6d18 	bl	386c78 <__aeabi_uwrite8+0x648>
  42b814:	e3500000 	cmp	r0, #0	; 0x0
  42b818:	0a000044 	beq	42b930 <_ZN3GPSD2Ev+0x17c>
  42b81c:	e59450b8 	ldr	r5, [r4, #184]
  42b820:	e3550000 	cmp	r5, #0	; 0x0
  42b824:	0a000004 	beq	42b83c <_ZN3GPSD2Ev+0x88>
  42b828:	e2850004 	add	r0, r5, #4	; 0x4
  42b82c:	e3a01001 	mov	r1, #1	; 0x1
  42b830:	ebfd6d10 	bl	386c78 <__aeabi_uwrite8+0x648>
  42b834:	e3500000 	cmp	r0, #0	; 0x0
  42b838:	0a000033 	beq	42b90c <_ZN3GPSD2Ev+0x158>
  42b83c:	e59400ac 	ldr	r0, [r4, #172]
  42b840:	e3500000 	cmp	r0, #0	; 0x0
  42b844:	0a000001 	beq	42b850 <_ZN3GPSD2Ev+0x9c>
  42b848:	e3a01000 	mov	r1, #0	; 0x0
  42b84c:	ebfd82cb 	bl	38c380 <_Z10CustomFreePvi>
  42b850:	e59400a0 	ldr	r0, [r4, #160]
  42b854:	e3500000 	cmp	r0, #0	; 0x0
  42b858:	0a000001 	beq	42b864 <_ZN3GPSD2Ev+0xb0>
  42b85c:	e3a01000 	mov	r1, #0	; 0x0
  42b860:	ebfd82c6 	bl	38c380 <_Z10CustomFreePvi>
  42b864:	e5940094 	ldr	r0, [r4, #148]
  42b868:	e3500000 	cmp	r0, #0	; 0x0
  42b86c:	0a000001 	beq	42b878 <_ZN3GPSD2Ev+0xc4>
  42b870:	e3a01000 	mov	r1, #0	; 0x0
  42b874:	ebfd82c1 	bl	38c380 <_Z10CustomFreePvi>
  42b878:	e5940088 	ldr	r0, [r4, #136]
  42b87c:	e3500000 	cmp	r0, #0	; 0x0
  42b880:	0a000001 	beq	42b88c <_ZN3GPSD2Ev+0xd8>
  42b884:	e3a01000 	mov	r1, #0	; 0x0
  42b888:	ebfd82bc 	bl	38c380 <_Z10CustomFreePvi>
  42b88c:	e594007c 	ldr	r0, [r4, #124]
  42b890:	e3500000 	cmp	r0, #0	; 0x0
  42b894:	0a000001 	beq	42b8a0 <_ZN3GPSD2Ev+0xec>
  42b898:	e3a01000 	mov	r1, #0	; 0x0
  42b89c:	ebfd82b7 	bl	38c380 <_Z10CustomFreePvi>
  42b8a0:	e5940070 	ldr	r0, [r4, #112]
  42b8a4:	e3500000 	cmp	r0, #0	; 0x0
  42b8a8:	0a000001 	beq	42b8b4 <_ZN3GPSD2Ev+0x100>
  42b8ac:	e3a01000 	mov	r1, #0	; 0x0
  42b8b0:	ebfd82b2 	bl	38c380 <_Z10CustomFreePvi>
  42b8b4:	e5940064 	ldr	r0, [r4, #100]
  42b8b8:	e3500000 	cmp	r0, #0	; 0x0
  42b8bc:	0a000001 	beq	42b8c8 <_ZN3GPSD2Ev+0x114>
  42b8c0:	e3a01000 	mov	r1, #0	; 0x0
  42b8c4:	ebfd82ad 	bl	38c380 <_Z10CustomFreePvi>
  42b8c8:	e5940058 	ldr	r0, [r4, #88]
  42b8cc:	e3500000 	cmp	r0, #0	; 0x0
  42b8d0:	0a000001 	beq	42b8dc <_ZN3GPSD2Ev+0x128>
  42b8d4:	e3a01000 	mov	r1, #0	; 0x0
  42b8d8:	ebfd82a8 	bl	38c380 <_Z10CustomFreePvi>
  42b8dc:	e594004c 	ldr	r0, [r4, #76]
  42b8e0:	e3500000 	cmp	r0, #0	; 0x0
  42b8e4:	0a000001 	beq	42b8f0 <_ZN3GPSD2Ev+0x13c>
  42b8e8:	e3a01000 	mov	r1, #0	; 0x0
  42b8ec:	ebfd82a3 	bl	38c380 <_Z10CustomFreePvi>
  42b8f0:	e1a00004 	mov	r0, r4
  42b8f4:	e8bd8070 	pop	{r4, r5, r6, pc}
  42b8f8:	e1a00005 	mov	r0, r5
  42b8fc:	eb0c4dc5 	bl	73f018 <_ZN6glitch5video14CVertexStreamsD1Ev>
  42b900:	e1a00005 	mov	r0, r5
  42b904:	ebfd8356 	bl	38c664 <_ZdlPv>
  42b908:	eaffffb3 	b	42b7dc <_ZN3GPSD2Ev+0x28>
  42b90c:	e1a00005 	mov	r0, r5
  42b910:	e5953000 	ldr	r3, [r5]
  42b914:	e1a0e00f 	mov	lr, pc
  42b918:	e593f008 	ldr	pc, [r3, #8]
  42b91c:	e1a00005 	mov	r0, r5
  42b920:	e5953000 	ldr	r3, [r5]
  42b924:	e1a0e00f 	mov	lr, pc
  42b928:	e593f004 	ldr	pc, [r3, #4]
  42b92c:	eaffffc2 	b	42b83c <_ZN3GPSD2Ev+0x88>
  42b930:	e1a00005 	mov	r0, r5
  42b934:	e5953000 	ldr	r3, [r5]
  42b938:	e1a0e00f 	mov	lr, pc
  42b93c:	e593f008 	ldr	pc, [r3, #8]
  42b940:	e1a00005 	mov	r0, r5
  42b944:	e5953000 	ldr	r3, [r5]
  42b948:	e1a0e00f 	mov	lr, pc
  42b94c:	e593f004 	ldr	pc, [r3, #4]
  42b950:	eaffffb1 	b	42b81c <_ZN3GPSD2Ev+0x68>
  42b954:	e1a00005 	mov	r0, r5
  42b958:	e5953000 	ldr	r3, [r5]
  42b95c:	e1a0e00f 	mov	lr, pc
  42b960:	e593f008 	ldr	pc, [r3, #8]
  42b964:	e1a00005 	mov	r0, r5
  42b968:	e5953000 	ldr	r3, [r5]
  42b96c:	e1a0e00f 	mov	lr, pc
  42b970:	e593f004 	ldr	pc, [r3, #4]
  42b974:	eaffffa0 	b	42b7fc <_ZN3GPSD2Ev+0x48>

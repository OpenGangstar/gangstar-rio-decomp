/* _ZN7Structs7VehicleD2Ev
 * Structs::Vehicle::~Vehicle()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 25038
 * Address: 0x005148ec  Size: 0xd4
 * Instruction mode: ARM
 * Gameplay area: core
 * Component: unassigned
 * Attribution evidence: symbol scope:Structs
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 25038
 * Status: analysis listing
 */

005148ec <_ZN7Structs7VehicleD2Ev>:
  5148ec:	e92d4070 	push	{r4, r5, r6, lr}
  5148f0:	e59f30c4 	ldr	r3, [pc, #196]	; 5149bc <_ZN7Structs7VehicleD2Ev+0xd0>
  5148f4:	e5906124 	ldr	r6, [r0, #292]
  5148f8:	e1a04000 	mov	r4, r0
  5148fc:	e79f5003 	ldr	r5, [pc, r3]
  514900:	e246600c 	sub	r6, r6, #12	; 0xc
  514904:	e1560005 	cmp	r6, r5
  514908:	1a000010 	bne	514950 <_ZN7Structs7VehicleD2Ev+0x64>
  51490c:	e5946104 	ldr	r6, [r4, #260]
  514910:	e246600c 	sub	r6, r6, #12	; 0xc
  514914:	e1560005 	cmp	r6, r5
  514918:	1a00001e 	bne	514998 <_ZN7Structs7VehicleD2Ev+0xac>
  51491c:	e59460d4 	ldr	r6, [r4, #212]
  514920:	e246600c 	sub	r6, r6, #12	; 0xc
  514924:	e1560005 	cmp	r6, r5
  514928:	1a000011 	bne	514974 <_ZN7Structs7VehicleD2Ev+0x88>
  51492c:	e594009c 	ldr	r0, [r4, #156]
  514930:	e3500000 	cmp	r0, #0	; 0x0
  514934:	0a000001 	beq	514940 <_ZN7Structs7VehicleD2Ev+0x54>
  514938:	e3a01000 	mov	r1, #0	; 0x0
  51493c:	ebf9de8f 	bl	38c380 <_Z10CustomFreePvi>
  514940:	e1a00004 	mov	r0, r4
  514944:	ebfdf1c6 	bl	491064 <_ZN7Structs15GameObjectBasicD2Ev>
  514948:	e1a00004 	mov	r0, r4
  51494c:	e8bd8070 	pop	{r4, r5, r6, pc}
  514950:	e2860008 	add	r0, r6, #8	; 0x8
  514954:	e3e01000 	mvn	r1, #0	; 0x0
  514958:	eb1dbd60 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  51495c:	e3500000 	cmp	r0, #0	; 0x0
  514960:	caffffe9 	bgt	51490c <_ZN7Structs7VehicleD2Ev+0x20>
  514964:	e1a00006 	mov	r0, r6
  514968:	e3a01000 	mov	r1, #0	; 0x0
  51496c:	ebf9de83 	bl	38c380 <_Z10CustomFreePvi>
  514970:	eaffffe5 	b	51490c <_ZN7Structs7VehicleD2Ev+0x20>
  514974:	e2860008 	add	r0, r6, #8	; 0x8
  514978:	e3e01000 	mvn	r1, #0	; 0x0
  51497c:	eb1dbd57 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  514980:	e3500000 	cmp	r0, #0	; 0x0
  514984:	caffffe8 	bgt	51492c <_ZN7Structs7VehicleD2Ev+0x40>
  514988:	e1a00006 	mov	r0, r6
  51498c:	e3a01000 	mov	r1, #0	; 0x0
  514990:	ebf9de7a 	bl	38c380 <_Z10CustomFreePvi>
  514994:	eaffffe4 	b	51492c <_ZN7Structs7VehicleD2Ev+0x40>
  514998:	e2860008 	add	r0, r6, #8	; 0x8
  51499c:	e3e01000 	mvn	r1, #0	; 0x0
  5149a0:	eb1dbd4e 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  5149a4:	e3500000 	cmp	r0, #0	; 0x0
  5149a8:	caffffdb 	bgt	51491c <_ZN7Structs7VehicleD2Ev+0x30>
  5149ac:	e1a00006 	mov	r0, r6
  5149b0:	e3a01000 	mov	r1, #0	; 0x0
  5149b4:	ebf9de71 	bl	38c380 <_Z10CustomFreePvi>
  5149b8:	eaffffd7 	b	51491c <_ZN7Structs7VehicleD2Ev+0x30>
  5149bc:	00974d60 	.word	0x00974d60

/* _ZN10HelicopterD1Ev
 * Helicopter::~Helicopter()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 26702
 * Address: 0x004bbd20  Size: 0xcc
 * Instruction mode: ARM
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Helicopter; source candidate from embedded path
 * Source file candidate: Helicopter.cpp
 * Section: .text
 * Alias symbol indices: 26702
 * Status: analysis listing
 */

004bbd20 <_ZN10HelicopterD1Ev>:
  4bbd20:	e59f30b8 	ldr	r3, [pc, #184]	; 4bbde0 <_ZN10HelicopterD1Ev+0xc0>
  4bbd24:	e59f10b8 	ldr	r1, [pc, #184]	; 4bbde4 <_ZN10HelicopterD1Ev+0xc4>
  4bbd28:	e08f3003 	add	r3, pc, r3
  4bbd2c:	e59f20b4 	ldr	r2, [pc, #180]	; 4bbde8 <_ZN10HelicopterD1Ev+0xc8>
  4bbd30:	e92d4070 	push	{r4, r5, r6, lr}
  4bbd34:	e59068c4 	ldr	r6, [r0, #2244]
  4bbd38:	e7935001 	ldr	r5, [r3, r1]
  4bbd3c:	e1a04000 	mov	r4, r0
  4bbd40:	e246600c 	sub	r6, r6, #12	; 0xc
  4bbd44:	e7932002 	ldr	r2, [r3, r2]
  4bbd48:	e1560005 	cmp	r6, r5
  4bbd4c:	e2823f79 	add	r3, r2, #484	; 0x1e4
  4bbd50:	e2822008 	add	r2, r2, #8	; 0x8
  4bbd54:	e880000c 	stm	r0, {r2, r3}
  4bbd58:	1a00000e 	bne	4bbd98 <_ZN10HelicopterD1Ev+0x78>
  4bbd5c:	e59468c0 	ldr	r6, [r4, #2240]
  4bbd60:	e246600c 	sub	r6, r6, #12	; 0xc
  4bbd64:	e1560005 	cmp	r6, r5
  4bbd68:	1a000013 	bne	4bbdbc <_ZN10HelicopterD1Ev+0x9c>
  4bbd6c:	e2840e89 	add	r0, r4, #2192	; 0x890
  4bbd70:	eb1172a0 	bl	9187f8 <_ZN3vox13EmitterHandleD1Ev>
  4bbd74:	e2840e86 	add	r0, r4, #2144	; 0x860
  4bbd78:	e2800008 	add	r0, r0, #8	; 0x8
  4bbd7c:	eb11729d 	bl	9187f8 <_ZN3vox13EmitterHandleD1Ev>
  4bbd80:	e2840d21 	add	r0, r4, #2112	; 0x840
  4bbd84:	eb11729b 	bl	9187f8 <_ZN3vox13EmitterHandleD1Ev>
  4bbd88:	e1a00004 	mov	r0, r4
  4bbd8c:	ebffa319 	bl	4a49f8 <_ZN7VehicleD2Ev>
  4bbd90:	e1a00004 	mov	r0, r4
  4bbd94:	e8bd8070 	pop	{r4, r5, r6, pc}
  4bbd98:	e2860008 	add	r0, r6, #8	; 0x8
  4bbd9c:	e3e01000 	mvn	r1, #0	; 0x0
  4bbda0:	eb1f204e 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  4bbda4:	e3500000 	cmp	r0, #0	; 0x0
  4bbda8:	caffffeb 	bgt	4bbd5c <_ZN10HelicopterD1Ev+0x3c>
  4bbdac:	e1a00006 	mov	r0, r6
  4bbdb0:	e3a01000 	mov	r1, #0	; 0x0
  4bbdb4:	ebfb4171 	bl	38c380 <_Z10CustomFreePvi>
  4bbdb8:	eaffffe7 	b	4bbd5c <_ZN10HelicopterD1Ev+0x3c>
  4bbdbc:	e2860008 	add	r0, r6, #8	; 0x8
  4bbdc0:	e3e01000 	mvn	r1, #0	; 0x0
  4bbdc4:	eb1f2045 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  4bbdc8:	e3500000 	cmp	r0, #0	; 0x0
  4bbdcc:	caffffe6 	bgt	4bbd6c <_ZN10HelicopterD1Ev+0x4c>
  4bbdd0:	e1a00006 	mov	r0, r6
  4bbdd4:	e3a01000 	mov	r1, #0	; 0x0
  4bbdd8:	ebfb4168 	bl	38c380 <_Z10CustomFreePvi>
  4bbddc:	eaffffe2 	b	4bbd6c <_ZN10HelicopterD1Ev+0x4c>
  4bbde0:	009c977c 	.word	0x009c977c
  4bbde4:	000041b8 	.word	0x000041b8
  4bbde8:	00000a80 	.word	0x00000a80

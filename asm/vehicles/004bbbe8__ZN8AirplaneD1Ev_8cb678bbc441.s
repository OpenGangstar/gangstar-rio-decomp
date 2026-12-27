/* _ZN8AirplaneD1Ev
 * Airplane::~Airplane()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 31939
 * Address: 0x004bbbe8  Size: 0xf4
 * Instruction mode: ARM
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Airplane; source candidate from embedded path
 * Source file candidate: Airplane.cpp
 * Section: .text
 * Alias symbol indices: 31939
 * Status: analysis listing
 */

004bbbe8 <_ZN8AirplaneD1Ev>:
  4bbbe8:	e59f30e0 	ldr	r3, [pc, #224]	; 4bbcd0 <_ZN8AirplaneD1Ev+0xe8>
  4bbbec:	e59f10e0 	ldr	r1, [pc, #224]	; 4bbcd4 <_ZN8AirplaneD1Ev+0xec>
  4bbbf0:	e08f3003 	add	r3, pc, r3
  4bbbf4:	e59f20dc 	ldr	r2, [pc, #220]	; 4bbcd8 <_ZN8AirplaneD1Ev+0xf0>
  4bbbf8:	e92d4070 	push	{r4, r5, r6, lr}
  4bbbfc:	e5906968 	ldr	r6, [r0, #2408]
  4bbc00:	e7935001 	ldr	r5, [r3, r1]
  4bbc04:	e1a04000 	mov	r4, r0
  4bbc08:	e246600c 	sub	r6, r6, #12	; 0xc
  4bbc0c:	e7932002 	ldr	r2, [r3, r2]
  4bbc10:	e1560005 	cmp	r6, r5
  4bbc14:	e2823f79 	add	r3, r2, #484	; 0x1e4
  4bbc18:	e2822008 	add	r2, r2, #8	; 0x8
  4bbc1c:	e880000c 	stm	r0, {r2, r3}
  4bbc20:	1a000018 	bne	4bbc88 <_ZN8AirplaneD1Ev+0xa0>
  4bbc24:	e5946964 	ldr	r6, [r4, #2404]
  4bbc28:	e246600c 	sub	r6, r6, #12	; 0xc
  4bbc2c:	e1560005 	cmp	r6, r5
  4bbc30:	1a00001d 	bne	4bbcac <_ZN8AirplaneD1Ev+0xc4>
  4bbc34:	e2840e93 	add	r0, r4, #2352	; 0x930
  4bbc38:	eb1172ee 	bl	9187f8 <_ZN3vox13EmitterHandleD1Ev>
  4bbc3c:	e2840c09 	add	r0, r4, #2304	; 0x900
  4bbc40:	e2800008 	add	r0, r0, #8	; 0x8
  4bbc44:	eb1172eb 	bl	9187f8 <_ZN3vox13EmitterHandleD1Ev>
  4bbc48:	e2840e8e 	add	r0, r4, #2272	; 0x8e0
  4bbc4c:	eb1172e9 	bl	9187f8 <_ZN3vox13EmitterHandleD1Ev>
  4bbc50:	e2840e8b 	add	r0, r4, #2224	; 0x8b0
  4bbc54:	e2800008 	add	r0, r0, #8	; 0x8
  4bbc58:	eb1172e6 	bl	9187f8 <_ZN3vox13EmitterHandleD1Ev>
  4bbc5c:	e2840e89 	add	r0, r4, #2192	; 0x890
  4bbc60:	eb1172e4 	bl	9187f8 <_ZN3vox13EmitterHandleD1Ev>
  4bbc64:	e2840e86 	add	r0, r4, #2144	; 0x860
  4bbc68:	e2800008 	add	r0, r0, #8	; 0x8
  4bbc6c:	eb1172e1 	bl	9187f8 <_ZN3vox13EmitterHandleD1Ev>
  4bbc70:	e2840d21 	add	r0, r4, #2112	; 0x840
  4bbc74:	eb1172df 	bl	9187f8 <_ZN3vox13EmitterHandleD1Ev>
  4bbc78:	e1a00004 	mov	r0, r4
  4bbc7c:	ebffa35d 	bl	4a49f8 <_ZN7VehicleD2Ev>
  4bbc80:	e1a00004 	mov	r0, r4
  4bbc84:	e8bd8070 	pop	{r4, r5, r6, pc}
  4bbc88:	e2860008 	add	r0, r6, #8	; 0x8
  4bbc8c:	e3e01000 	mvn	r1, #0	; 0x0
  4bbc90:	eb1f2092 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  4bbc94:	e3500000 	cmp	r0, #0	; 0x0
  4bbc98:	caffffe1 	bgt	4bbc24 <_ZN8AirplaneD1Ev+0x3c>
  4bbc9c:	e1a00006 	mov	r0, r6
  4bbca0:	e3a01000 	mov	r1, #0	; 0x0
  4bbca4:	ebfb41b5 	bl	38c380 <_Z10CustomFreePvi>
  4bbca8:	eaffffdd 	b	4bbc24 <_ZN8AirplaneD1Ev+0x3c>
  4bbcac:	e2860008 	add	r0, r6, #8	; 0x8
  4bbcb0:	e3e01000 	mvn	r1, #0	; 0x0
  4bbcb4:	eb1f2089 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  4bbcb8:	e3500000 	cmp	r0, #0	; 0x0
  4bbcbc:	caffffdc 	bgt	4bbc34 <_ZN8AirplaneD1Ev+0x4c>
  4bbcc0:	e1a00006 	mov	r0, r6
  4bbcc4:	e3a01000 	mov	r1, #0	; 0x0
  4bbcc8:	ebfb41ac 	bl	38c380 <_Z10CustomFreePvi>
  4bbccc:	eaffffd8 	b	4bbc34 <_ZN8AirplaneD1Ev+0x4c>
  4bbcd0:	009c98b4 	.word	0x009c98b4
  4bbcd4:	000041b8 	.word	0x000041b8
  4bbcd8:	00003c18 	.word	0x00003c18

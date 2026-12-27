/* _ZN8Airplane10NewAndLoadER10DataStreamb
 * Airplane::NewAndLoad(DataStream&, bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 3706
 * Address: 0x004cf878  Size: 0x150
 * Instruction mode: ARM
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Airplane; source candidate from embedded path
 * Source file candidate: Airplane.cpp
 * Section: .text
 * Alias symbol indices: 3706
 * Status: analysis listing
 */

004cf878 <_ZN8Airplane10NewAndLoadER10DataStreamb>:
  4cf878:	e59f3140 	ldr	r3, [pc, #320]	; 4cf9c0 <_ZN8Airplane10NewAndLoadER10DataStreamb+0x148>
  4cf87c:	e92d41f0 	push	{r4, r5, r6, r7, r8, lr}
  4cf880:	e59f713c 	ldr	r7, [pc, #316]	; 4cf9c4 <_ZN8Airplane10NewAndLoadER10DataStreamb+0x14c>
  4cf884:	e08f3003 	add	r3, pc, r3
  4cf888:	e24ddd06 	sub	sp, sp, #384	; 0x180
  4cf88c:	e1a04000 	mov	r4, r0
  4cf890:	e1a08001 	mov	r8, r1
  4cf894:	e7937007 	ldr	r7, [r3, r7]
  4cf898:	e1a01004 	mov	r1, r4
  4cf89c:	e1a0000d 	mov	r0, sp
  4cf8a0:	e3a05000 	mov	r5, #0	; 0x0
  4cf8a4:	e58d500c 	str	r5, [sp, #12]
  4cf8a8:	e287300c 	add	r3, r7, #12	; 0xc
  4cf8ac:	e58d5010 	str	r5, [sp, #16]
  4cf8b0:	e1a0600d 	mov	r6, sp
  4cf8b4:	e58d3178 	str	r3, [sp, #376]
  4cf8b8:	e58d3004 	str	r3, [sp, #4]
  4cf8bc:	e58d3028 	str	r3, [sp, #40]
  4cf8c0:	e58d3030 	str	r3, [sp, #48]
  4cf8c4:	e58d3034 	str	r3, [sp, #52]
  4cf8c8:	e58d30d4 	str	r3, [sp, #212]
  4cf8cc:	e58d3104 	str	r3, [sp, #260]
  4cf8d0:	e58d3124 	str	r3, [sp, #292]
  4cf8d4:	e58d3174 	str	r3, [sp, #372]
  4cf8d8:	e58d5014 	str	r5, [sp, #20]
  4cf8dc:	e58d509c 	str	r5, [sp, #156]
  4cf8e0:	e58d50a0 	str	r5, [sp, #160]
  4cf8e4:	e58d50a4 	str	r5, [sp, #164]
  4cf8e8:	ebfffef0 	bl	4cf4b0 <_ZN7Structs7Vehicle4ReadER10DataStream>
  4cf8ec:	e1a00004 	mov	r0, r4
  4cf8f0:	eb019697 	bl	535354 <_ZN10DataStream11ReadBooleanEv>
  4cf8f4:	e5cd0168 	strb	r0, [sp, #360]
  4cf8f8:	e1a00004 	mov	r0, r4
  4cf8fc:	eb0196b9 	bl	5353e8 <_ZN10DataStream7ReadIntEv>
  4cf900:	e58d016c 	str	r0, [sp, #364]
  4cf904:	e1a00004 	mov	r0, r4
  4cf908:	eb0196b6 	bl	5353e8 <_ZN10DataStream7ReadIntEv>
  4cf90c:	e28d1f5d 	add	r1, sp, #372	; 0x174
  4cf910:	e58d0170 	str	r0, [sp, #368]
  4cf914:	e1a00004 	mov	r0, r4
  4cf918:	eb01974d 	bl	535654 <_ZN10DataStream10ReadStringERSbIcSt11char_traitsIcE13GameAllocatorIcEE>
  4cf91c:	e1a00004 	mov	r0, r4
  4cf920:	e28d1f5e 	add	r1, sp, #376	; 0x178
  4cf924:	eb01974a 	bl	535654 <_ZN10DataStream10ReadStringERSbIcSt11char_traitsIcE13GameAllocatorIcEE>
  4cf928:	e1a00004 	mov	r0, r4
  4cf92c:	eb0196ad 	bl	5353e8 <_ZN10DataStream7ReadIntEv>
  4cf930:	e1a01008 	mov	r1, r8
  4cf934:	e58d017c 	str	r0, [sp, #380]
  4cf938:	e1a0000d 	mov	r0, sp
  4cf93c:	eb000021 	bl	4cf9c8 <_ZN8Airplane10NewAndLoadERKN7Structs8AirplaneEb>
  4cf940:	e59d4178 	ldr	r4, [sp, #376]
  4cf944:	e244400c 	sub	r4, r4, #12	; 0xc
  4cf948:	e1540007 	cmp	r4, r7
  4cf94c:	e1a08000 	mov	r8, r0
  4cf950:	1a000008 	bne	4cf978 <_ZN8Airplane10NewAndLoadER10DataStreamb+0x100>
  4cf954:	e59d4174 	ldr	r4, [sp, #372]
  4cf958:	e244400c 	sub	r4, r4, #12	; 0xc
  4cf95c:	e1540007 	cmp	r4, r7
  4cf960:	1a00000d 	bne	4cf99c <_ZN8Airplane10NewAndLoadER10DataStreamb+0x124>
  4cf964:	e1a0000d 	mov	r0, sp
  4cf968:	eb0113df 	bl	5148ec <_ZN7Structs7VehicleD2Ev>
  4cf96c:	e1a00008 	mov	r0, r8
  4cf970:	e28ddd06 	add	sp, sp, #384	; 0x180
  4cf974:	e8bd81f0 	pop	{r4, r5, r6, r7, r8, pc}
  4cf978:	e2840008 	add	r0, r4, #8	; 0x8
  4cf97c:	e3e01000 	mvn	r1, #0	; 0x0
  4cf980:	eb1ed156 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  4cf984:	e1500005 	cmp	r0, r5
  4cf988:	cafffff1 	bgt	4cf954 <_ZN8Airplane10NewAndLoadER10DataStreamb+0xdc>
  4cf98c:	e1a00004 	mov	r0, r4
  4cf990:	e1a01005 	mov	r1, r5
  4cf994:	ebfaf279 	bl	38c380 <_Z10CustomFreePvi>
  4cf998:	eaffffed 	b	4cf954 <_ZN8Airplane10NewAndLoadER10DataStreamb+0xdc>
  4cf99c:	e2840008 	add	r0, r4, #8	; 0x8
  4cf9a0:	e3e01000 	mvn	r1, #0	; 0x0
  4cf9a4:	eb1ed14d 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  4cf9a8:	e3500000 	cmp	r0, #0	; 0x0
  4cf9ac:	caffffec 	bgt	4cf964 <_ZN8Airplane10NewAndLoadER10DataStreamb+0xec>
  4cf9b0:	e1a00004 	mov	r0, r4
  4cf9b4:	e3a01000 	mov	r1, #0	; 0x0
  4cf9b8:	ebfaf270 	bl	38c380 <_Z10CustomFreePvi>
  4cf9bc:	eaffffe8 	b	4cf964 <_ZN8Airplane10NewAndLoadER10DataStreamb+0xec>
  4cf9c0:	009b5c20 	.word	0x009b5c20
  4cf9c4:	000041b8 	.word	0x000041b8

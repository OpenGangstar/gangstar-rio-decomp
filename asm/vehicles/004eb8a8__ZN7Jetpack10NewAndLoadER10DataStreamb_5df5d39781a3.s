/* _ZN7Jetpack10NewAndLoadER10DataStreamb
 * Jetpack::NewAndLoad(DataStream&, bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 20824
 * Address: 0x004eb8a8  Size: 0x12c
 * Instruction mode: ARM
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Jetpack; source candidate from embedded path
 * Source file candidate: Jetpack.cpp
 * Section: .text
 * Alias symbol indices: 20824
 * Status: analysis listing
 */

004eb8a8 <_ZN7Jetpack10NewAndLoadER10DataStreamb>:
  4eb8a8:	e59f311c 	ldr	r3, [pc, #284]	; 4eb9cc <_ZN7Jetpack10NewAndLoadER10DataStreamb+0x124>
  4eb8ac:	e92d41f0 	push	{r4, r5, r6, r7, r8, lr}
  4eb8b0:	e59f7118 	ldr	r7, [pc, #280]	; 4eb9d0 <_ZN7Jetpack10NewAndLoadER10DataStreamb+0x128>
  4eb8b4:	e08f3003 	add	r3, pc, r3
  4eb8b8:	e24ddf5e 	sub	sp, sp, #376	; 0x178
  4eb8bc:	e1a06000 	mov	r6, r0
  4eb8c0:	e28d5004 	add	r5, sp, #4	; 0x4
  4eb8c4:	e7937007 	ldr	r7, [r3, r7]
  4eb8c8:	e1a08001 	mov	r8, r1
  4eb8cc:	e1a00005 	mov	r0, r5
  4eb8d0:	e1a01006 	mov	r1, r6
  4eb8d4:	e3a04000 	mov	r4, #0	; 0x0
  4eb8d8:	e58d4010 	str	r4, [sp, #16]
  4eb8dc:	e287300c 	add	r3, r7, #12	; 0xc
  4eb8e0:	e58d4014 	str	r4, [sp, #20]
  4eb8e4:	e58d3170 	str	r3, [sp, #368]
  4eb8e8:	e58d3008 	str	r3, [sp, #8]
  4eb8ec:	e58d302c 	str	r3, [sp, #44]
  4eb8f0:	e58d3034 	str	r3, [sp, #52]
  4eb8f4:	e58d3038 	str	r3, [sp, #56]
  4eb8f8:	e58d30d8 	str	r3, [sp, #216]
  4eb8fc:	e58d3108 	str	r3, [sp, #264]
  4eb900:	e58d3128 	str	r3, [sp, #296]
  4eb904:	e58d316c 	str	r3, [sp, #364]
  4eb908:	e58d4018 	str	r4, [sp, #24]
  4eb90c:	e58d40a0 	str	r4, [sp, #160]
  4eb910:	e58d40a4 	str	r4, [sp, #164]
  4eb914:	e58d40a8 	str	r4, [sp, #168]
  4eb918:	ebff8ee4 	bl	4cf4b0 <_ZN7Structs7Vehicle4ReadER10DataStream>
  4eb91c:	e1a00006 	mov	r0, r6
  4eb920:	e2851f5a 	add	r1, r5, #360	; 0x168
  4eb924:	eb01274a 	bl	535654 <_ZN10DataStream10ReadStringERSbIcSt11char_traitsIcE13GameAllocatorIcEE>
  4eb928:	e1a00006 	mov	r0, r6
  4eb92c:	e2851f5b 	add	r1, r5, #364	; 0x16c
  4eb930:	eb012747 	bl	535654 <_ZN10DataStream10ReadStringERSbIcSt11char_traitsIcE13GameAllocatorIcEE>
  4eb934:	e1a00006 	mov	r0, r6
  4eb938:	eb0126aa 	bl	5353e8 <_ZN10DataStream7ReadIntEv>
  4eb93c:	e1a01008 	mov	r1, r8
  4eb940:	e58d0174 	str	r0, [sp, #372]
  4eb944:	e1a00005 	mov	r0, r5
  4eb948:	eb000021 	bl	4eb9d4 <_ZN7Jetpack10NewAndLoadERKN7Structs7JetpackEb>
  4eb94c:	e59d6170 	ldr	r6, [sp, #368]
  4eb950:	e246600c 	sub	r6, r6, #12	; 0xc
  4eb954:	e1560007 	cmp	r6, r7
  4eb958:	e1a08000 	mov	r8, r0
  4eb95c:	1a000008 	bne	4eb984 <_ZN7Jetpack10NewAndLoadER10DataStreamb+0xdc>
  4eb960:	e59d416c 	ldr	r4, [sp, #364]
  4eb964:	e244400c 	sub	r4, r4, #12	; 0xc
  4eb968:	e1540007 	cmp	r4, r7
  4eb96c:	1a00000d 	bne	4eb9a8 <_ZN7Jetpack10NewAndLoadER10DataStreamb+0x100>
  4eb970:	e1a00005 	mov	r0, r5
  4eb974:	eb00a3dc 	bl	5148ec <_ZN7Structs7VehicleD2Ev>
  4eb978:	e1a00008 	mov	r0, r8
  4eb97c:	e28ddf5e 	add	sp, sp, #376	; 0x178
  4eb980:	e8bd81f0 	pop	{r4, r5, r6, r7, r8, pc}
  4eb984:	e2860008 	add	r0, r6, #8	; 0x8
  4eb988:	e3e01000 	mvn	r1, #0	; 0x0
  4eb98c:	eb1e6153 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  4eb990:	e1500004 	cmp	r0, r4
  4eb994:	cafffff1 	bgt	4eb960 <_ZN7Jetpack10NewAndLoadER10DataStreamb+0xb8>
  4eb998:	e1a00006 	mov	r0, r6
  4eb99c:	e1a01004 	mov	r1, r4
  4eb9a0:	ebfa8276 	bl	38c380 <_Z10CustomFreePvi>
  4eb9a4:	eaffffed 	b	4eb960 <_ZN7Jetpack10NewAndLoadER10DataStreamb+0xb8>
  4eb9a8:	e2840008 	add	r0, r4, #8	; 0x8
  4eb9ac:	e3e01000 	mvn	r1, #0	; 0x0
  4eb9b0:	eb1e614a 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  4eb9b4:	e3500000 	cmp	r0, #0	; 0x0
  4eb9b8:	caffffec 	bgt	4eb970 <_ZN7Jetpack10NewAndLoadER10DataStreamb+0xc8>
  4eb9bc:	e1a00004 	mov	r0, r4
  4eb9c0:	e3a01000 	mov	r1, #0	; 0x0
  4eb9c4:	ebfa826d 	bl	38c380 <_Z10CustomFreePvi>
  4eb9c8:	eaffffe8 	b	4eb970 <_ZN7Jetpack10NewAndLoadER10DataStreamb+0xc8>
  4eb9cc:	00999bf0 	.word	0x00999bf0
  4eb9d0:	000041b8 	.word	0x000041b8

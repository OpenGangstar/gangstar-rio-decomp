/* _ZN3Car10NewAndLoadER10DataStreamb
 * Car::NewAndLoad(DataStream&, bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 35752
 * Address: 0x004dd74c  Size: 0x144
 * Instruction mode: ARM
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Car; source candidate from embedded path
 * Source file candidate: Car.cpp
 * Section: .text
 * Alias symbol indices: 35752
 * Status: analysis listing
 */

004dd74c <_ZN3Car10NewAndLoadER10DataStreamb>:
  4dd74c:	e59f3134 	ldr	r3, [pc, #308]	; 4dd888 <_ZN3Car10NewAndLoadER10DataStreamb+0x13c>
  4dd750:	e92d41f0 	push	{r4, r5, r6, r7, r8, lr}
  4dd754:	e59f6130 	ldr	r6, [pc, #304]	; 4dd88c <_ZN3Car10NewAndLoadER10DataStreamb+0x140>
  4dd758:	e08f3003 	add	r3, pc, r3
  4dd75c:	e24ddf5a 	sub	sp, sp, #360	; 0x168
  4dd760:	e1a07001 	mov	r7, r1
  4dd764:	e1a01000 	mov	r1, r0
  4dd768:	e7936006 	ldr	r6, [r3, r6]
  4dd76c:	e1a0000d 	mov	r0, sp
  4dd770:	e3a04000 	mov	r4, #0	; 0x0
  4dd774:	e58d400c 	str	r4, [sp, #12]
  4dd778:	e286300c 	add	r3, r6, #12	; 0xc
  4dd77c:	e58d4010 	str	r4, [sp, #16]
  4dd780:	e58d3124 	str	r3, [sp, #292]
  4dd784:	e1a0500d 	mov	r5, sp
  4dd788:	e58d3004 	str	r3, [sp, #4]
  4dd78c:	e58d3028 	str	r3, [sp, #40]
  4dd790:	e58d3030 	str	r3, [sp, #48]
  4dd794:	e58d3034 	str	r3, [sp, #52]
  4dd798:	e58d30d4 	str	r3, [sp, #212]
  4dd79c:	e58d3104 	str	r3, [sp, #260]
  4dd7a0:	e58d4014 	str	r4, [sp, #20]
  4dd7a4:	e58d409c 	str	r4, [sp, #156]
  4dd7a8:	e58d40a0 	str	r4, [sp, #160]
  4dd7ac:	e58d40a4 	str	r4, [sp, #164]
  4dd7b0:	ebffc73e 	bl	4cf4b0 <_ZN7Structs7Vehicle4ReadER10DataStream>
  4dd7b4:	e1a01007 	mov	r1, r7
  4dd7b8:	e1a0000d 	mov	r0, sp
  4dd7bc:	eb000033 	bl	4dd890 <_ZN3Car10NewAndLoadERKN7Structs7VehicleEb>
  4dd7c0:	e59d7124 	ldr	r7, [sp, #292]
  4dd7c4:	e247700c 	sub	r7, r7, #12	; 0xc
  4dd7c8:	e1570006 	cmp	r7, r6
  4dd7cc:	e1a08000 	mov	r8, r0
  4dd7d0:	1a000011 	bne	4dd81c <_ZN3Car10NewAndLoadER10DataStreamb+0xd0>
  4dd7d4:	e59d4104 	ldr	r4, [sp, #260]
  4dd7d8:	e244400c 	sub	r4, r4, #12	; 0xc
  4dd7dc:	e1540006 	cmp	r4, r6
  4dd7e0:	1a00001f 	bne	4dd864 <_ZN3Car10NewAndLoadER10DataStreamb+0x118>
  4dd7e4:	e59d40d4 	ldr	r4, [sp, #212]
  4dd7e8:	e244400c 	sub	r4, r4, #12	; 0xc
  4dd7ec:	e1540006 	cmp	r4, r6
  4dd7f0:	1a000012 	bne	4dd840 <_ZN3Car10NewAndLoadER10DataStreamb+0xf4>
  4dd7f4:	e59d009c 	ldr	r0, [sp, #156]
  4dd7f8:	e3500000 	cmp	r0, #0	; 0x0
  4dd7fc:	0a000001 	beq	4dd808 <_ZN3Car10NewAndLoadER10DataStreamb+0xbc>
  4dd800:	e3a01000 	mov	r1, #0	; 0x0
  4dd804:	ebfabadd 	bl	38c380 <_Z10CustomFreePvi>
  4dd808:	e1a0000d 	mov	r0, sp
  4dd80c:	ebfece14 	bl	491064 <_ZN7Structs15GameObjectBasicD2Ev>
  4dd810:	e1a00008 	mov	r0, r8
  4dd814:	e28ddf5a 	add	sp, sp, #360	; 0x168
  4dd818:	e8bd81f0 	pop	{r4, r5, r6, r7, r8, pc}
  4dd81c:	e2870008 	add	r0, r7, #8	; 0x8
  4dd820:	e3e01000 	mvn	r1, #0	; 0x0
  4dd824:	eb1e99ad 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  4dd828:	e1500004 	cmp	r0, r4
  4dd82c:	caffffe8 	bgt	4dd7d4 <_ZN3Car10NewAndLoadER10DataStreamb+0x88>
  4dd830:	e1a00007 	mov	r0, r7
  4dd834:	e1a01004 	mov	r1, r4
  4dd838:	ebfabad0 	bl	38c380 <_Z10CustomFreePvi>
  4dd83c:	eaffffe4 	b	4dd7d4 <_ZN3Car10NewAndLoadER10DataStreamb+0x88>
  4dd840:	e2840008 	add	r0, r4, #8	; 0x8
  4dd844:	e3e01000 	mvn	r1, #0	; 0x0
  4dd848:	eb1e99a4 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  4dd84c:	e3500000 	cmp	r0, #0	; 0x0
  4dd850:	caffffe7 	bgt	4dd7f4 <_ZN3Car10NewAndLoadER10DataStreamb+0xa8>
  4dd854:	e1a00004 	mov	r0, r4
  4dd858:	e3a01000 	mov	r1, #0	; 0x0
  4dd85c:	ebfabac7 	bl	38c380 <_Z10CustomFreePvi>
  4dd860:	eaffffe3 	b	4dd7f4 <_ZN3Car10NewAndLoadER10DataStreamb+0xa8>
  4dd864:	e2840008 	add	r0, r4, #8	; 0x8
  4dd868:	e3e01000 	mvn	r1, #0	; 0x0
  4dd86c:	eb1e999b 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  4dd870:	e3500000 	cmp	r0, #0	; 0x0
  4dd874:	caffffda 	bgt	4dd7e4 <_ZN3Car10NewAndLoadER10DataStreamb+0x98>
  4dd878:	e1a00004 	mov	r0, r4
  4dd87c:	e3a01000 	mov	r1, #0	; 0x0
  4dd880:	ebfababe 	bl	38c380 <_Z10CustomFreePvi>
  4dd884:	eaffffd6 	b	4dd7e4 <_ZN3Car10NewAndLoadER10DataStreamb+0x98>
  4dd888:	009a7d4c 	.word	0x009a7d4c
  4dd88c:	000041b8 	.word	0x000041b8

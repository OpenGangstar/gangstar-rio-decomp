/* _ZN13GhettoBlasterD1Ev
 * GhettoBlaster::~GhettoBlaster()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 14222
 * Address: 0x0051a8b0  Size: 0xb4
 * Instruction mode: ARM
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:GhettoBlaster
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 14222
 * Status: analysis listing
 */

0051a8b0 <_ZN13GhettoBlasterD1Ev>:
  51a8b0:	e92d4070 	push	{r4, r5, r6, lr}
  51a8b4:	e59f5098 	ldr	r5, [pc, #152]	; 51a954 <_ZN13GhettoBlasterD1Ev+0xa4>
  51a8b8:	e59f2098 	ldr	r2, [pc, #152]	; 51a958 <_ZN13GhettoBlasterD1Ev+0xa8>
  51a8bc:	e1a04000 	mov	r4, r0
  51a8c0:	e08f5005 	add	r5, pc, r5
  51a8c4:	e59f3090 	ldr	r3, [pc, #144]	; 51a95c <_ZN13GhettoBlasterD1Ev+0xac>
  51a8c8:	e590618c 	ldr	r6, [r0, #396]
  51a8cc:	e7952002 	ldr	r2, [r5, r2]
  51a8d0:	e246600c 	sub	r6, r6, #12	; 0xc
  51a8d4:	e7953003 	ldr	r3, [r5, r3]
  51a8d8:	e1560002 	cmp	r6, r2
  51a8dc:	e2832e16 	add	r2, r3, #352	; 0x160
  51a8e0:	e2833008 	add	r3, r3, #8	; 0x8
  51a8e4:	e5802004 	str	r2, [r0, #4]
  51a8e8:	e5803000 	str	r3, [r0]
  51a8ec:	1a00000f 	bne	51a930 <_ZN13GhettoBlasterD1Ev+0x80>
  51a8f0:	e2840f56 	add	r0, r4, #344	; 0x158
  51a8f4:	eb0ff7bf 	bl	9187f8 <_ZN3vox13EmitterHandleD1Ev>
  51a8f8:	e2840f42 	add	r0, r4, #264	; 0x108
  51a8fc:	eb009062 	bl	53ea8c <_ZN22RadioStationControllerD1Ev>
  51a900:	e59f3058 	ldr	r3, [pc, #88]	; 51a960 <_ZN13GhettoBlasterD1Ev+0xb0>
  51a904:	e2840074 	add	r0, r4, #116	; 0x74
  51a908:	e7953003 	ldr	r3, [r5, r3]
  51a90c:	e2832e16 	add	r2, r3, #352	; 0x160
  51a910:	e2833008 	add	r3, r3, #8	; 0x8
  51a914:	e5842004 	str	r2, [r4, #4]
  51a918:	e5843000 	str	r3, [r4]
  51a91c:	ebfb233d 	bl	3e3618 <_ZN13CollisionMeshD1Ev>
  51a920:	e1a00004 	mov	r0, r4
  51a924:	ebfac00e 	bl	3ca964 <_ZN11LevelObjectD2Ev>
  51a928:	e1a00004 	mov	r0, r4
  51a92c:	e8bd8070 	pop	{r4, r5, r6, pc}
  51a930:	e2860008 	add	r0, r6, #8	; 0x8
  51a934:	e3e01000 	mvn	r1, #0	; 0x0
  51a938:	eb1da568 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  51a93c:	e3500000 	cmp	r0, #0	; 0x0
  51a940:	caffffea 	bgt	51a8f0 <_ZN13GhettoBlasterD1Ev+0x40>
  51a944:	e1a00006 	mov	r0, r6
  51a948:	e3a01000 	mov	r1, #0	; 0x0
  51a94c:	ebf9c68b 	bl	38c380 <_Z10CustomFreePvi>
  51a950:	eaffffe6 	b	51a8f0 <_ZN13GhettoBlasterD1Ev+0x40>
  51a954:	0096abe4 	.word	0x0096abe4
  51a958:	000041b8 	.word	0x000041b8
  51a95c:	00003bd4 	.word	0x00003bd4
  51a960:	00002d7c 	.word	0x00002d7c

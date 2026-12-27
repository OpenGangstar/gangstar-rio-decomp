/* _ZN7Vehicle6repairEb
 * Vehicle::repair(bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 14158
 * Address: 0x006297d8  Size: 0x354
 * Instruction mode: ARM
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Vehicle; source candidate from embedded path
 * Source file candidate: Vehicle.cpp
 * Section: .text
 * Alias symbol indices: 14158
 * Status: analysis listing
 */

006297d8 <_ZN7Vehicle6repairEb>:
  6297d8:	e92d40f0 	push	{r4, r5, r6, r7, lr}
  6297dc:	e59020e0 	ldr	r2, [r0, #224]
  6297e0:	e30e3c78 	movw	r3, #60536	; 0xec78
  6297e4:	e24dd024 	sub	sp, sp, #36	; 0x24
  6297e8:	e3520000 	cmp	r2, #0	; 0x0
  6297ec:	e34f3fff 	movt	r3, #65535	; 0xffff
  6297f0:	e1a04000 	mov	r4, r0
  6297f4:	e1a07001 	mov	r7, r1
  6297f8:	e58036b8 	str	r3, [r0, #1720]
  6297fc:	0a000011 	beq	629848 <_ZN7Vehicle6repairEb+0x70>
  629800:	e59f1314 	ldr	r1, [pc, #788]	; 629b1c <_ZN7Vehicle6repairEb+0x344>
  629804:	e28d5014 	add	r5, sp, #20	; 0x14
  629808:	e5906024 	ldr	r6, [r0, #36]
  62980c:	e28d201c 	add	r2, sp, #28	; 0x1c
  629810:	e08f1001 	add	r1, pc, r1
  629814:	e1a00005 	mov	r0, r5
  629818:	ebf72e0a 	bl	3f5048 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEEC1EPKcRKS2_>
  62981c:	e3002000 	movw	r2, #0	; 0x0
  629820:	e1a01005 	mov	r1, r5
  629824:	e1a00006 	mov	r0, r6
  629828:	e344237f 	movt	r2, #17279	; 0x437f
  62982c:	ebf5ffa2 	bl	3a96bc <_ZN9GS3DStuff8SetAlphaEPN6glitch5scene10ISceneNodeESbIcSt11char_traitsIcE13GameAllocatorIcEEf>
  629830:	e59d5014 	ldr	r5, [sp, #20]
  629834:	e59f32e4 	ldr	r3, [pc, #740]	; 629b20 <_ZN7Vehicle6repairEb+0x348>
  629838:	e245500c 	sub	r5, r5, #12	; 0xc
  62983c:	e79f3003 	ldr	r3, [pc, r3]
  629840:	e1550003 	cmp	r5, r3
  629844:	1a0000ab 	bne	629af8 <_ZN7Vehicle6repairEb+0x320>
  629848:	e5945024 	ldr	r5, [r4, #36]
  62984c:	e3550000 	cmp	r5, #0	; 0x0
  629850:	0a000010 	beq	629898 <_ZN7Vehicle6repairEb+0xc0>
  629854:	e59f12c8 	ldr	r1, [pc, #712]	; 629b24 <_ZN7Vehicle6repairEb+0x34c>
  629858:	e28d6010 	add	r6, sp, #16	; 0x10
  62985c:	e28d2018 	add	r2, sp, #24	; 0x18
  629860:	e1a00006 	mov	r0, r6
  629864:	e08f1001 	add	r1, pc, r1
  629868:	ebf72df6 	bl	3f5048 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEEC1EPKcRKS2_>
  62986c:	e3002000 	movw	r2, #0	; 0x0
  629870:	e1a00005 	mov	r0, r5
  629874:	e1a01006 	mov	r1, r6
  629878:	e344237f 	movt	r2, #17279	; 0x437f
  62987c:	ebf5ff8e 	bl	3a96bc <_ZN9GS3DStuff8SetAlphaEPN6glitch5scene10ISceneNodeESbIcSt11char_traitsIcE13GameAllocatorIcEEf>
  629880:	e59d5010 	ldr	r5, [sp, #16]
  629884:	e59f329c 	ldr	r3, [pc, #668]	; 629b28 <_ZN7Vehicle6repairEb+0x350>
  629888:	e245500c 	sub	r5, r5, #12	; 0xc
  62988c:	e79f3003 	ldr	r3, [pc, r3]
  629890:	e1550003 	cmp	r5, r3
  629894:	1a00008e 	bne	629ad4 <_ZN7Vehicle6repairEb+0x2fc>
  629898:	e5943120 	ldr	r3, [r4, #288]
  62989c:	e3530000 	cmp	r3, #0	; 0x0
  6298a0:	0a000004 	beq	6298b8 <_ZN7Vehicle6repairEb+0xe0>
  6298a4:	e1a00003 	mov	r0, r3
  6298a8:	e3a01000 	mov	r1, #0	; 0x0
  6298ac:	e5933000 	ldr	r3, [r3]
  6298b0:	e1a0e00f 	mov	lr, pc
  6298b4:	e593f054 	ldr	pc, [r3, #84]
  6298b8:	e5943128 	ldr	r3, [r4, #296]
  6298bc:	e3530000 	cmp	r3, #0	; 0x0
  6298c0:	0a000004 	beq	6298d8 <_ZN7Vehicle6repairEb+0x100>
  6298c4:	e1a00003 	mov	r0, r3
  6298c8:	e3a01000 	mov	r1, #0	; 0x0
  6298cc:	e5933000 	ldr	r3, [r3]
  6298d0:	e1a0e00f 	mov	lr, pc
  6298d4:	e593f054 	ldr	pc, [r3, #84]
  6298d8:	e59436b4 	ldr	r3, [r4, #1716]
  6298dc:	e3530000 	cmp	r3, #0	; 0x0
  6298e0:	0a00000d 	beq	62991c <_ZN7Vehicle6repairEb+0x144>
  6298e4:	e3a01000 	mov	r1, #0	; 0x0
  6298e8:	e1a00004 	mov	r0, r4
  6298ec:	ebffee35 	bl	6251c8 <_ZN7Vehicle14enableSkinningEb>
  6298f0:	e1a00004 	mov	r0, r4
  6298f4:	e3a01000 	mov	r1, #0	; 0x0
  6298f8:	ebffeac2 	bl	624408 <_ZN7Vehicle14toggleInteriorEb>
  6298fc:	e5943024 	ldr	r3, [r4, #36]
  629900:	e3530000 	cmp	r3, #0	; 0x0
  629904:	0a000004 	beq	62991c <_ZN7Vehicle6repairEb+0x144>
  629908:	e1a00003 	mov	r0, r3
  62990c:	e2841e6b 	add	r1, r4, #1712	; 0x6b0
  629910:	e5933000 	ldr	r3, [r3]
  629914:	e1a0e00f 	mov	lr, pc
  629918:	e593f084 	ldr	pc, [r3, #132]
  62991c:	e3a03000 	mov	r3, #0	; 0x0
  629920:	e1a00004 	mov	r0, r4
  629924:	e5c43790 	strb	r3, [r4, #1936]
  629928:	e1a01003 	mov	r1, r3
  62992c:	e5c43791 	strb	r3, [r4, #1937]
  629930:	e5c4356d 	strb	r3, [r4, #1389]
  629934:	ebffea23 	bl	6241c8 <_ZN7Vehicle13setFireSwitchEb>
  629938:	e3570000 	cmp	r7, #0	; 0x0
  62993c:	13a0300a 	movne	r3, #10	; 0xa
  629940:	158435dc 	strne	r3, [r4, #1500]
  629944:	0a000001 	beq	629950 <_ZN7Vehicle6repairEb+0x178>
  629948:	e28dd024 	add	sp, sp, #36	; 0x24
  62994c:	e8bd80f0 	pop	{r4, r5, r6, r7, pc}
  629950:	e5943000 	ldr	r3, [r4]
  629954:	e1a00004 	mov	r0, r4
  629958:	e1a0e00f 	mov	lr, pc
  62995c:	e593f090 	ldr	pc, [r3, #144]
  629960:	e59435cc 	ldr	r3, [r4, #1484]
  629964:	e3530000 	cmp	r3, #0	; 0x0
  629968:	e58405dc 	str	r0, [r4, #1500]
  62996c:	0a000008 	beq	629994 <_ZN7Vehicle6repairEb+0x1bc>
  629970:	e1a00003 	mov	r0, r3
  629974:	e3a01000 	mov	r1, #0	; 0x0
  629978:	ebf90e12 	bl	46d1c8 <_ZN16CCarMorphingMesh14setFrontWeightEf>
  62997c:	e59405cc 	ldr	r0, [r4, #1484]
  629980:	e3a01000 	mov	r1, #0	; 0x0
  629984:	ebf90e1f 	bl	46d208 <_ZN16CCarMorphingMesh13setBackWeightEf>
  629988:	e59405cc 	ldr	r0, [r4, #1484]
  62998c:	e3a01000 	mov	r1, #0	; 0x0
  629990:	ebf90e31 	bl	46d25c <_ZN16CCarMorphingMesh12setTopWeightEf>
  629994:	e5d4356c 	ldrb	r3, [r4, #1388]
  629998:	e3a02000 	mov	r2, #0	; 0x0
  62999c:	e5842374 	str	r2, [r4, #884]
  6299a0:	e1530002 	cmp	r3, r2
  6299a4:	e3a03ffa 	mov	r3, #1000	; 0x3e8
  6299a8:	e5843370 	str	r3, [r4, #880]
  6299ac:	0a000019 	beq	629a18 <_ZN7Vehicle6repairEb+0x240>
  6299b0:	e5943568 	ldr	r3, [r4, #1384]
  6299b4:	e58d200c 	str	r2, [sp, #12]
  6299b8:	e1530002 	cmp	r3, r2
  6299bc:	0a00003a 	beq	629aac <_ZN7Vehicle6repairEb+0x2d4>
  6299c0:	e28d6008 	add	r6, sp, #8	; 0x8
  6299c4:	e1a01003 	mov	r1, r3
  6299c8:	e5933000 	ldr	r3, [r3]
  6299cc:	e1a00006 	mov	r0, r6
  6299d0:	e28d500c 	add	r5, sp, #12	; 0xc
  6299d4:	e1a0e00f 	mov	lr, pc
  6299d8:	e593f08c 	ldr	pc, [r3, #140]
  6299dc:	e1a01006 	mov	r1, r6
  6299e0:	e1a00005 	mov	r0, r5
  6299e4:	ebf72c6c 	bl	3f4b9c <_ZN5boost13intrusive_ptrIN6glitch5video9CMaterialEEaSERKS4_>
  6299e8:	e1a00006 	mov	r0, r6
  6299ec:	ebf72c0c 	bl	3f4a24 <_ZN5boost13intrusive_ptrIN6glitch5video9CMaterialEED1Ev>
  6299f0:	e59d300c 	ldr	r3, [sp, #12]
  6299f4:	e3530000 	cmp	r3, #0	; 0x0
  6299f8:	0a000002 	beq	629a08 <_ZN7Vehicle6repairEb+0x230>
  6299fc:	e1a00005 	mov	r0, r5
  629a00:	e5941560 	ldr	r1, [r4, #1376]
  629a04:	ebf5fd77 	bl	3a8fe8 <_ZN9GS3DStuff21ChangeMaterialTextureERN5boost13intrusive_ptrIN6glitch5video9CMaterialEEEPNS3_8ITextureE>
  629a08:	e3a03000 	mov	r3, #0	; 0x0
  629a0c:	e1a00005 	mov	r0, r5
  629a10:	e5c4356c 	strb	r3, [r4, #1388]
  629a14:	ebf72c02 	bl	3f4a24 <_ZN5boost13intrusive_ptrIN6glitch5video9CMaterialEED1Ev>
  629a18:	e1a00004 	mov	r0, r4
  629a1c:	ebfff9e5 	bl	6281b8 <_ZN7Vehicle10showWheelsEv>
  629a20:	e59437d4 	ldr	r3, [r4, #2004]
  629a24:	e3530000 	cmp	r3, #0	; 0x0
  629a28:	da00000a 	ble	629a58 <_ZN7Vehicle6repairEb+0x280>
  629a2c:	e3a03000 	mov	r3, #0	; 0x0
  629a30:	e1a02003 	mov	r2, r3
  629a34:	e1a00003 	mov	r0, r3
  629a38:	e59417e8 	ldr	r1, [r4, #2024]
  629a3c:	e2822001 	add	r2, r2, #1	; 0x1
  629a40:	e0811003 	add	r1, r1, r3
  629a44:	e283302c 	add	r3, r3, #44	; 0x2c
  629a48:	e5810008 	str	r0, [r1, #8]
  629a4c:	e59417d4 	ldr	r1, [r4, #2004]
  629a50:	e1510002 	cmp	r1, r2
  629a54:	cafffff7 	bgt	629a38 <_ZN7Vehicle6repairEb+0x260>
  629a58:	e5943024 	ldr	r3, [r4, #36]
  629a5c:	e3530000 	cmp	r3, #0	; 0x0
  629a60:	0a000004 	beq	629a78 <_ZN7Vehicle6repairEb+0x2a0>
  629a64:	e1a00003 	mov	r0, r3
  629a68:	e3a01001 	mov	r1, #1	; 0x1
  629a6c:	e5933000 	ldr	r3, [r3]
  629a70:	e1a0e00f 	mov	lr, pc
  629a74:	e593f0dc 	ldr	pc, [r3, #220]
  629a78:	e5943150 	ldr	r3, [r4, #336]
  629a7c:	e3530000 	cmp	r3, #0	; 0x0
  629a80:	0a000004 	beq	629a98 <_ZN7Vehicle6repairEb+0x2c0>
  629a84:	e1a00003 	mov	r0, r3
  629a88:	e3a01001 	mov	r1, #1	; 0x1
  629a8c:	e5933000 	ldr	r3, [r3]
  629a90:	e1a0e00f 	mov	lr, pc
  629a94:	e593f0dc 	ldr	pc, [r3, #220]
  629a98:	e1a00004 	mov	r0, r4
  629a9c:	e5943000 	ldr	r3, [r4]
  629aa0:	e1a0e00f 	mov	lr, pc
  629aa4:	e593f144 	ldr	pc, [r3, #324]
  629aa8:	eaffffa6 	b	629948 <_ZN7Vehicle6repairEb+0x170>
  629aac:	e594c0dc 	ldr	ip, [r4, #220]
  629ab0:	e35c0000 	cmp	ip, #0	; 0x0
  629ab4:	028d500c 	addeq	r5, sp, #12	; 0xc
  629ab8:	0affffd2 	beq	629a08 <_ZN7Vehicle6repairEb+0x230>
  629abc:	e28d6004 	add	r6, sp, #4	; 0x4
  629ac0:	e1a02003 	mov	r2, r3
  629ac4:	e1a0100c 	mov	r1, ip
  629ac8:	e1a00006 	mov	r0, r6
  629acc:	e59c3000 	ldr	r3, [ip]
  629ad0:	eaffffbe 	b	6299d0 <_ZN7Vehicle6repairEb+0x1f8>
  629ad4:	e2850008 	add	r0, r5, #8	; 0x8
  629ad8:	e3e01000 	mvn	r1, #0	; 0x0
  629adc:	eb1968ff 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  629ae0:	e3500000 	cmp	r0, #0	; 0x0
  629ae4:	caffff6b 	bgt	629898 <_ZN7Vehicle6repairEb+0xc0>
  629ae8:	e1a00005 	mov	r0, r5
  629aec:	e3a01000 	mov	r1, #0	; 0x0
  629af0:	ebf58a22 	bl	38c380 <_Z10CustomFreePvi>
  629af4:	eaffff67 	b	629898 <_ZN7Vehicle6repairEb+0xc0>
  629af8:	e2850008 	add	r0, r5, #8	; 0x8
  629afc:	e3e01000 	mvn	r1, #0	; 0x0
  629b00:	eb1968f6 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  629b04:	e3500000 	cmp	r0, #0	; 0x0
  629b08:	caffff4e 	bgt	629848 <_ZN7Vehicle6repairEb+0x70>
  629b0c:	e1a00005 	mov	r0, r5
  629b10:	e3a01000 	mov	r1, #0	; 0x0
  629b14:	ebf58a19 	bl	38c380 <_Z10CustomFreePvi>
  629b18:	eaffff4a 	b	629848 <_ZN7Vehicle6repairEb+0x70>
  629b1c:	007419d8 	.word	0x007419d8
  629b20:	0085fe20 	.word	0x0085fe20
  629b24:	0072ba8c 	.word	0x0072ba8c
  629b28:	0085fdd0 	.word	0x0085fdd0

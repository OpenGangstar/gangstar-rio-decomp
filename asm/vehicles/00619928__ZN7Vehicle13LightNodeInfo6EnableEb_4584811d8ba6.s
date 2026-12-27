/* _ZN7Vehicle13LightNodeInfo6EnableEb
 * Vehicle::LightNodeInfo::Enable(bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 8504
 * Address: 0x00619928  Size: 0x160
 * Instruction mode: ARM
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Vehicle; source candidate from embedded path
 * Source file candidate: Vehicle.cpp
 * Section: .text
 * Alias symbol indices: 8504
 * Status: analysis listing
 */

00619928 <_ZN7Vehicle13LightNodeInfo6EnableEb>:
  619928:	e92d41f0 	push	{r4, r5, r6, r7, r8, lr}
  61992c:	e24dd010 	sub	sp, sp, #16	; 0x10
  619930:	e1a06001 	mov	r6, r1
  619934:	e1a04000 	mov	r4, r0
  619938:	ebf72faa 	bl	3e57e8 <_ZN16SceneNodeManager11getInstanceEv>
  61993c:	e3560000 	cmp	r6, #0	; 0x0
  619940:	e1a05000 	mov	r5, r0
  619944:	1a00001a 	bne	6199b4 <_ZN7Vehicle13LightNodeInfo6EnableEb+0x8c>
  619948:	e594300c 	ldr	r3, [r4, #12]
  61994c:	e3530000 	cmp	r3, #0	; 0x0
  619950:	0a000008 	beq	619978 <_ZN7Vehicle13LightNodeInfo6EnableEb+0x50>
  619954:	e1a00003 	mov	r0, r3
  619958:	e5933000 	ldr	r3, [r3]
  61995c:	e1a0e00f 	mov	lr, pc
  619960:	e593f07c 	ldr	pc, [r3, #124]
  619964:	e1a00005 	mov	r0, r5
  619968:	e5941000 	ldr	r1, [r4]
  61996c:	e594200c 	ldr	r2, [r4, #12]
  619970:	ebf733cf 	bl	3e68b4 <_ZN16SceneNodeManager4dropEiPN6glitch5scene10ISceneNodeE>
  619974:	e584600c 	str	r6, [r4, #12]
  619978:	e5943018 	ldr	r3, [r4, #24]
  61997c:	e3530000 	cmp	r3, #0	; 0x0
  619980:	0a000009 	beq	6199ac <_ZN7Vehicle13LightNodeInfo6EnableEb+0x84>
  619984:	e1a00003 	mov	r0, r3
  619988:	e5933000 	ldr	r3, [r3]
  61998c:	e1a0e00f 	mov	lr, pc
  619990:	e593f07c 	ldr	pc, [r3, #124]
  619994:	e1a00005 	mov	r0, r5
  619998:	e5941000 	ldr	r1, [r4]
  61999c:	e5942018 	ldr	r2, [r4, #24]
  6199a0:	ebf733c3 	bl	3e68b4 <_ZN16SceneNodeManager4dropEiPN6glitch5scene10ISceneNodeE>
  6199a4:	e3a03000 	mov	r3, #0	; 0x0
  6199a8:	e5843018 	str	r3, [r4, #24]
  6199ac:	e28dd010 	add	sp, sp, #16	; 0x10
  6199b0:	e8bd81f0 	pop	{r4, r5, r6, r7, r8, pc}
  6199b4:	e594c00c 	ldr	ip, [r4, #12]
  6199b8:	e35c0000 	cmp	ip, #0	; 0x0
  6199bc:	0a00001a 	beq	619a2c <_ZN7Vehicle13LightNodeInfo6EnableEb+0x104>
  6199c0:	e594c018 	ldr	ip, [r4, #24]
  6199c4:	e35c0000 	cmp	ip, #0	; 0x0
  6199c8:	1afffff7 	bne	6199ac <_ZN7Vehicle13LightNodeInfo6EnableEb+0x84>
  6199cc:	e5941000 	ldr	r1, [r4]
  6199d0:	e1a0200c 	mov	r2, ip
  6199d4:	e1a00005 	mov	r0, r5
  6199d8:	e1a0300c 	mov	r3, ip
  6199dc:	e58dc000 	str	ip, [sp]
  6199e0:	e3a0c001 	mov	ip, #1	; 0x1
  6199e4:	e58dc004 	str	ip, [sp, #4]
  6199e8:	ebf73287 	bl	3e640c <_ZN16SceneNodeManager4grabEiP11LevelObjectiPPPvb>
  6199ec:	e594501c 	ldr	r5, [r4, #28]
  6199f0:	e3550000 	cmp	r5, #0	; 0x0
  6199f4:	e5840018 	str	r0, [r4, #24]
  6199f8:	0affffeb 	beq	6199ac <_ZN7Vehicle13LightNodeInfo6EnableEb+0x84>
  6199fc:	e5953000 	ldr	r3, [r5]
  619a00:	e28d400c 	add	r4, sp, #12	; 0xc
  619a04:	e1a01000 	mov	r1, r0
  619a08:	e1a00004 	mov	r0, r4
  619a0c:	e5936070 	ldr	r6, [r3, #112]
  619a10:	eb0056c0 	bl	62f518 <_ZN10VehicleTabD0Ev+0x1148>
  619a14:	e1a00005 	mov	r0, r5
  619a18:	e1a01004 	mov	r1, r4
  619a1c:	e12fff36 	blx	r6
  619a20:	e1a00004 	mov	r0, r4
  619a24:	ebf76ca5 	bl	3f4cc0 <_ZN5boost13intrusive_ptrIN6glitch5scene10ISceneNodeEED1Ev>
  619a28:	eaffffdf 	b	6199ac <_ZN7Vehicle13LightNodeInfo6EnableEb+0x84>
  619a2c:	e5941000 	ldr	r1, [r4]
  619a30:	e1a0200c 	mov	r2, ip
  619a34:	e1a0300c 	mov	r3, ip
  619a38:	e58dc000 	str	ip, [sp]
  619a3c:	e3a0c001 	mov	ip, #1	; 0x1
  619a40:	e58dc004 	str	ip, [sp, #4]
  619a44:	ebf73270 	bl	3e640c <_ZN16SceneNodeManager4grabEiP11LevelObjectiPPPvb>
  619a48:	e5946010 	ldr	r6, [r4, #16]
  619a4c:	e3560000 	cmp	r6, #0	; 0x0
  619a50:	e584000c 	str	r0, [r4, #12]
  619a54:	0affffd9 	beq	6199c0 <_ZN7Vehicle13LightNodeInfo6EnableEb+0x98>
  619a58:	e5963000 	ldr	r3, [r6]
  619a5c:	e28d700c 	add	r7, sp, #12	; 0xc
  619a60:	e1a01000 	mov	r1, r0
  619a64:	e1a00007 	mov	r0, r7
  619a68:	e5938070 	ldr	r8, [r3, #112]
  619a6c:	eb0056a9 	bl	62f518 <_ZN10VehicleTabD0Ev+0x1148>
  619a70:	e1a00006 	mov	r0, r6
  619a74:	e1a01007 	mov	r1, r7
  619a78:	e12fff38 	blx	r8
  619a7c:	e1a00007 	mov	r0, r7
  619a80:	ebf76c8e 	bl	3f4cc0 <_ZN5boost13intrusive_ptrIN6glitch5scene10ISceneNodeEED1Ev>
  619a84:	eaffffcd 	b	6199c0 <_ZN7Vehicle13LightNodeInfo6EnableEb+0x98>

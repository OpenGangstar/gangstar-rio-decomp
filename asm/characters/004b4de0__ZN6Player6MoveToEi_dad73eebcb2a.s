/* _ZN6Player6MoveToEi
 * Player::MoveTo(int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 9469
 * Address: 0x004b4de0  Size: 0x268
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Player; source candidate from embedded path
 * Source file candidate: Player.cpp
 * Section: .text
 * Alias symbol indices: 9469
 * Status: analysis listing
 */

004b4de0 <_ZN6Player6MoveToEi>:
  4b4de0:	e92d45f0 	push	{r4, r5, r6, r7, r8, sl, lr}
  4b4de4:	ed2d8b02 	vstmdb	sp!, {d8}
  4b4de8:	e59f6238 	ldr	r6, [pc, #568]	; 4b5028 <_ZN6Player6MoveToEi+0x248>
  4b4dec:	e59f3238 	ldr	r3, [pc, #568]	; 4b502c <_ZN6Player6MoveToEi+0x24c>
  4b4df0:	e24dd01c 	sub	sp, sp, #28	; 0x1c
  4b4df4:	e08f6006 	add	r6, pc, r6
  4b4df8:	e1a05000 	mov	r5, r0
  4b4dfc:	e1a04001 	mov	r4, r1
  4b4e00:	e7967003 	ldr	r7, [r6, r3]
  4b4e04:	e5978000 	ldr	r8, [r7]
  4b4e08:	e3580000 	cmp	r8, #0	; 0x0
  4b4e0c:	0a00007b 	beq	4b5000 <_ZN6Player6MoveToEi+0x220>
  4b4e10:	e1a00008 	mov	r0, r8
  4b4e14:	e3a01000 	mov	r1, #0	; 0x0
  4b4e18:	ebfe71c9 	bl	451544 <_ZN18WantedLevelManager16forceWantedLevelEi>
  4b4e1c:	e5953884 	ldr	r3, [r5, #2180]
  4b4e20:	e3530000 	cmp	r3, #0	; 0x0
  4b4e24:	0a000003 	beq	4b4e38 <_ZN6Player6MoveToEi+0x58>
  4b4e28:	e5953000 	ldr	r3, [r5]
  4b4e2c:	e1a00005 	mov	r0, r5
  4b4e30:	e1a0e00f 	mov	lr, pc
  4b4e34:	e593f1e0 	ldr	pc, [r3, #480]
  4b4e38:	ebfc0d9c 	bl	3b84b0 <_ZN9GS3DStuff18GetCurrentLocationEv>
  4b4e3c:	e3500002 	cmp	r0, #2	; 0x2
  4b4e40:	0a00000a 	beq	4b4e70 <_ZN6Player6MoveToEi+0x90>
  4b4e44:	ebfc0d99 	bl	3b84b0 <_ZN9GS3DStuff18GetCurrentLocationEv>
  4b4e48:	e59f31e0 	ldr	r3, [pc, #480]	; 4b5030 <_ZN6Player6MoveToEi+0x250>
  4b4e4c:	e1a01000 	mov	r1, r0
  4b4e50:	e7960003 	ldr	r0, [r6, r3]
  4b4e54:	ebfcec67 	bl	3efff8 <_ZNK5World11GetLocationEi>
  4b4e58:	e5d03008 	ldrb	r3, [r0, #8]
  4b4e5c:	e1a07000 	mov	r7, r0
  4b4e60:	e3530000 	cmp	r3, #0	; 0x0
  4b4e64:	1a000047 	bne	4b4f88 <_ZN6Player6MoveToEi+0x1a8>
  4b4e68:	e3a00002 	mov	r0, #2	; 0x2
  4b4e6c:	ebfc0d1e 	bl	3b82ec <_ZN9GS3DStuff14SwitchLocationEi>
  4b4e70:	e59f31bc 	ldr	r3, [pc, #444]	; 4b5034 <_ZN6Player6MoveToEi+0x254>
  4b4e74:	e7966003 	ldr	r6, [r6, r3]
  4b4e78:	e5968000 	ldr	r8, [r6]
  4b4e7c:	e3580000 	cmp	r8, #0	; 0x0
  4b4e80:	0a000051 	beq	4b4fcc <_ZN6Player6MoveToEi+0x1ec>
  4b4e84:	e1a00008 	mov	r0, r8
  4b4e88:	eb023a06 	bl	5436a8 <_ZN12SoundManager9stopRadioEv>
  4b4e8c:	e595000c 	ldr	r0, [r5, #12]
  4b4e90:	e3a01002 	mov	r1, #2	; 0x2
  4b4e94:	eb04a36c 	bl	5ddc4c <_ZN17GameObjectManager13getObjectListEi>
  4b4e98:	e5906008 	ldr	r6, [r0, #8]
  4b4e9c:	e3560000 	cmp	r6, #0	; 0x0
  4b4ea0:	0a000017 	beq	4b4f04 <_ZN6Player6MoveToEi+0x124>
  4b4ea4:	e5963030 	ldr	r3, [r6, #48]
  4b4ea8:	e3530000 	cmp	r3, #0	; 0x0
  4b4eac:	0a000014 	beq	4b4f04 <_ZN6Player6MoveToEi+0x124>
  4b4eb0:	e3a07000 	mov	r7, #0	; 0x0
  4b4eb4:	eebf8a00 	fconsts	s16, #240
  4b4eb8:	e28da00c 	add	sl, sp, #12	; 0xc
  4b4ebc:	e1a0800d 	mov	r8, sp
  4b4ec0:	ea000002 	b	4b4ed0 <_ZN6Player6MoveToEi+0xf0>
  4b4ec4:	e5963030 	ldr	r3, [r6, #48]
  4b4ec8:	e3530000 	cmp	r3, #0	; 0x0
  4b4ecc:	0a000005 	beq	4b4ee8 <_ZN6Player6MoveToEi+0x108>
  4b4ed0:	e5963050 	ldr	r3, [r6, #80]
  4b4ed4:	e1530004 	cmp	r3, r4
  4b4ed8:	0a00000c 	beq	4b4f10 <_ZN6Player6MoveToEi+0x130>
  4b4edc:	e5966014 	ldr	r6, [r6, #20]
  4b4ee0:	e3560000 	cmp	r6, #0	; 0x0
  4b4ee4:	1afffff6 	bne	4b4ec4 <_ZN6Player6MoveToEi+0xe4>
  4b4ee8:	e3570000 	cmp	r7, #0	; 0x0
  4b4eec:	0a000004 	beq	4b4f04 <_ZN6Player6MoveToEi+0x124>
  4b4ef0:	e1a00005 	mov	r0, r5
  4b4ef4:	e1a01007 	mov	r1, r7
  4b4ef8:	e5953000 	ldr	r3, [r5]
  4b4efc:	e1a0e00f 	mov	lr, pc
  4b4f00:	e593f088 	ldr	pc, [r3, #136]
  4b4f04:	e28dd01c 	add	sp, sp, #28	; 0x1c
  4b4f08:	ecbd8b02 	vldmia	sp!, {d8}
  4b4f0c:	e8bd85f0 	pop	{r4, r5, r6, r7, r8, sl, pc}
  4b4f10:	e1a0000a 	mov	r0, sl
  4b4f14:	e1a01005 	mov	r1, r5
  4b4f18:	e5953000 	ldr	r3, [r5]
  4b4f1c:	e1a0e00f 	mov	lr, pc
  4b4f20:	e593f06c 	ldr	pc, [r3, #108]
  4b4f24:	e5963000 	ldr	r3, [r6]
  4b4f28:	e1a01006 	mov	r1, r6
  4b4f2c:	e1a0000d 	mov	r0, sp
  4b4f30:	e1a0e00f 	mov	lr, pc
  4b4f34:	e593f06c 	ldr	pc, [r3, #108]
  4b4f38:	ed9d7a04 	flds	s14, [sp, #16]
  4b4f3c:	eddd7a01 	flds	s15, [sp, #4]
  4b4f40:	ee777a67 	fsubs	s15, s14, s15
  4b4f44:	eddd6a03 	flds	s13, [sp, #12]
  4b4f48:	ed9d7a00 	flds	s14, [sp]
  4b4f4c:	e3570000 	cmp	r7, #0	; 0x0
  4b4f50:	ee677aa7 	fmuls	s15, s15, s15
  4b4f54:	ee367ac7 	fsubs	s14, s13, s14
  4b4f58:	eddd6a05 	flds	s13, [sp, #20]
  4b4f5c:	ee477a07 	fmacs	s15, s14, s14
  4b4f60:	ed9d7a02 	flds	s14, [sp, #8]
  4b4f64:	ee367ac7 	fsubs	s14, s13, s14
  4b4f68:	ee477a07 	fmacs	s15, s14, s14
  4b4f6c:	0a000002 	beq	4b4f7c <_ZN6Player6MoveToEi+0x19c>
  4b4f70:	eeb48ae7 	fcmpes	s16, s15
  4b4f74:	eef1fa10 	fmstat
  4b4f78:	daffffd7 	ble	4b4edc <_ZN6Player6MoveToEi+0xfc>
  4b4f7c:	e1a07006 	mov	r7, r6
  4b4f80:	eeb08a67 	fcpys	s16, s15
  4b4f84:	eaffffd4 	b	4b4edc <_ZN6Player6MoveToEi+0xfc>
  4b4f88:	e59f10a8 	ldr	r1, [pc, #168]	; 4b5038 <_ZN6Player6MoveToEi+0x258>
  4b4f8c:	e2800004 	add	r0, r0, #4	; 0x4
  4b4f90:	e08f1001 	add	r1, pc, r1
  4b4f94:	ebfd0c42 	bl	3f80a4 <_ZNKSbIcSt11char_traitsIcE13GameAllocatorIcEE7compareEPKc>
  4b4f98:	e3500000 	cmp	r0, #0	; 0x0
  4b4f9c:	0affffb1 	beq	4b4e68 <_ZN6Player6MoveToEi+0x88>
  4b4fa0:	e59f3094 	ldr	r3, [pc, #148]	; 4b503c <_ZN6Player6MoveToEi+0x25c>
  4b4fa4:	e3a02000 	mov	r2, #0	; 0x0
  4b4fa8:	e5971004 	ldr	r1, [r7, #4]
  4b4fac:	e7960003 	ldr	r0, [r6, r3]
  4b4fb0:	eb04a1db 	bl	5dd724 <_ZNK17GameObjectManager19GetGameObjectByNameEPKcb>
  4b4fb4:	e5953000 	ldr	r3, [r5]
  4b4fb8:	e1a01000 	mov	r1, r0
  4b4fbc:	e1a00005 	mov	r0, r5
  4b4fc0:	e1a0e00f 	mov	lr, pc
  4b4fc4:	e593f088 	ldr	pc, [r3, #136]
  4b4fc8:	eaffffa6 	b	4b4e68 <_ZN6Player6MoveToEi+0x88>
  4b4fcc:	eb116dc1 	bl	9106d8 <_ZN3vox9VoxEngine12GetVoxEngineEv>
  4b4fd0:	e59f1068 	ldr	r1, [pc, #104]	; 4b5040 <_ZN6Player6MoveToEi+0x260>
  4b4fd4:	e30021df 	movw	r2, #479	; 0x1df
  4b4fd8:	e3a03001 	mov	r3, #1	; 0x1
  4b4fdc:	e08f1001 	add	r1, pc, r1
  4b4fe0:	e1a07000 	mov	r7, r0
  4b4fe4:	e3a00f56 	mov	r0, #344	; 0x158
  4b4fe8:	ebfb5caf 	bl	38c2ac <_Z11CustomAllocjPKcii>
  4b4fec:	e1a01007 	mov	r1, r7
  4b4ff0:	e1a08000 	mov	r8, r0
  4b4ff4:	eb022d85 	bl	540610 <_ZN12SoundManagerC1ERN3vox9VoxEngineE>
  4b4ff8:	e5868000 	str	r8, [r6]
  4b4ffc:	eaffffa0 	b	4b4e84 <_ZN6Player6MoveToEi+0xa4>
  4b5000:	e59f103c 	ldr	r1, [pc, #60]	; 4b5044 <_ZN6Player6MoveToEi+0x264>
  4b5004:	e3a02085 	mov	r2, #133	; 0x85
  4b5008:	e3a03001 	mov	r3, #1	; 0x1
  4b500c:	e3a00080 	mov	r0, #128	; 0x80
  4b5010:	e08f1001 	add	r1, pc, r1
  4b5014:	ebfb5ca4 	bl	38c2ac <_Z11CustomAllocjPKcii>
  4b5018:	e1a08000 	mov	r8, r0
  4b501c:	ebfe6f9b 	bl	450e90 <_ZN18WantedLevelManagerC1Ev>
  4b5020:	e5878000 	str	r8, [r7]
  4b5024:	eaffff79 	b	4b4e10 <_ZN6Player6MoveToEi+0x30>
  4b5028:	009d06b0 	.word	0x009d06b0
  4b502c:	00002c54 	.word	0x00002c54
  4b5030:	000025b4 	.word	0x000025b4
  4b5034:	00001ad4 	.word	0x00001ad4
  4b5038:	008bf554 	.word	0x008bf554
  4b503c:	00003600 	.word	0x00003600
  4b5040:	00874f5c 	.word	0x00874f5c
  4b5044:	00874f54 	.word	0x00874f54

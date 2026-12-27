/* _ZN13CameraManagerC1EfffP11LevelObject
 * CameraManager::CameraManager(float, float, float, LevelObject*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 22928
 * Address: 0x00501a28  Size: 0x2e8
 * Instruction mode: ARM
 * Gameplay area: core
 * Component: unassigned
 * Attribution evidence: symbol scope:CameraManager; source candidate from embedded path
 * Source file candidate: CameraManager.cpp
 * Section: .text
 * Alias symbol indices: 22928
 * Status: analysis listing
 */

00501a28 <_ZN13CameraManagerC1EfffP11LevelObject>:
  501a28:	e92d4ff0 	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
  501a2c:	e59f62c8 	ldr	r6, [pc, #712]	; 501cfc <_ZN13CameraManagerC1EfffP11LevelObject+0x2d4>
  501a30:	e24dd01c 	sub	sp, sp, #28	; 0x1c
  501a34:	e1a04000 	mov	r4, r0
  501a38:	e08f6006 	add	r6, pc, r6
  501a3c:	e3a05000 	mov	r5, #0	; 0x0
  501a40:	e59d8040 	ldr	r8, [sp, #64]
  501a44:	e2807030 	add	r7, r0, #48	; 0x30
  501a48:	e58d3004 	str	r3, [sp, #4]
  501a4c:	e1a09001 	mov	r9, r1
  501a50:	e5c05000 	strb	r5, [r0]
  501a54:	e3a03001 	mov	r3, #1	; 0x1
  501a58:	e5805008 	str	r5, [r0, #8]
  501a5c:	e1a01006 	mov	r1, r6
  501a60:	e1a0b002 	mov	fp, r2
  501a64:	e3a00070 	mov	r0, #112	; 0x70
  501a68:	e3a02058 	mov	r2, #88	; 0x58
  501a6c:	ebfa2a0e 	bl	38c2ac <_Z11CustomAllocjPKcii>
  501a70:	e1a02007 	mov	r2, r7
  501a74:	e1a01008 	mov	r1, r8
  501a78:	e1a0a000 	mov	sl, r0
  501a7c:	eb00107e 	bl	505c7c <_ZN12FollowCameraC1EP9CharacterPN6Camera6LookAtE>
  501a80:	e3a03001 	mov	r3, #1	; 0x1
  501a84:	e1a01006 	mov	r1, r6
  501a88:	e584a00c 	str	sl, [r4, #12]
  501a8c:	e3a02059 	mov	r2, #89	; 0x59
  501a90:	e3a00074 	mov	r0, #116	; 0x74
  501a94:	ebfa2a04 	bl	38c2ac <_Z11CustomAllocjPKcii>
  501a98:	e1a02007 	mov	r2, r7
  501a9c:	e1a01008 	mov	r1, r8
  501aa0:	e1a0a000 	mov	sl, r0
  501aa4:	eb001f5f 	bl	509828 <_ZN13VehicleCameraC1EP11LevelObjectPN6Camera6LookAtE>
  501aa8:	e3a03001 	mov	r3, #1	; 0x1
  501aac:	e1a01006 	mov	r1, r6
  501ab0:	e584a010 	str	sl, [r4, #16]
  501ab4:	e3a0205a 	mov	r2, #90	; 0x5a
  501ab8:	e3a00074 	mov	r0, #116	; 0x74
  501abc:	ebfa29fa 	bl	38c2ac <_Z11CustomAllocjPKcii>
  501ac0:	e1a02007 	mov	r2, r7
  501ac4:	e1a01008 	mov	r1, r8
  501ac8:	e1a0a000 	mov	sl, r0
  501acc:	eb000d54 	bl	505024 <_ZN12FlyingCameraC1EP11LevelObjectPN6Camera6LookAtE>
  501ad0:	e3a03001 	mov	r3, #1	; 0x1
  501ad4:	e1a01006 	mov	r1, r6
  501ad8:	e584a014 	str	sl, [r4, #20]
  501adc:	e3a0205b 	mov	r2, #91	; 0x5b
  501ae0:	e3a00078 	mov	r0, #120	; 0x78
  501ae4:	ebfa29f0 	bl	38c2ac <_Z11CustomAllocjPKcii>
  501ae8:	e1a02007 	mov	r2, r7
  501aec:	e1a01008 	mov	r1, r8
  501af0:	e1a0a000 	mov	sl, r0
  501af4:	eb00194d 	bl	508030 <_ZN16JetpackingCameraC1EP11LevelObjectPN6Camera6LookAtE>
  501af8:	e1a01006 	mov	r1, r6
  501afc:	e3a0205c 	mov	r2, #92	; 0x5c
  501b00:	e3a03001 	mov	r3, #1	; 0x1
  501b04:	e584a018 	str	sl, [r4, #24]
  501b08:	e3a0007c 	mov	r0, #124	; 0x7c
  501b0c:	ebfa29e6 	bl	38c2ac <_Z11CustomAllocjPKcii>
  501b10:	e1a07000 	mov	r7, r0
  501b14:	eb00147a 	bl	506d04 <_ZN9FPSCameraC1Ev>
  501b18:	e1a01006 	mov	r1, r6
  501b1c:	e3a0205d 	mov	r2, #93	; 0x5d
  501b20:	e3a03001 	mov	r3, #1	; 0x1
  501b24:	e5847020 	str	r7, [r4, #32]
  501b28:	e3a00074 	mov	r0, #116	; 0x74
  501b2c:	ebfa29de 	bl	38c2ac <_Z11CustomAllocjPKcii>
  501b30:	e1a07000 	mov	r7, r0
  501b34:	eb000a63 	bl	5044c8 <_ZN11DebugCameraC1Ev>
  501b38:	e1a01006 	mov	r1, r6
  501b3c:	e3a02063 	mov	r2, #99	; 0x63
  501b40:	e3a03001 	mov	r3, #1	; 0x1
  501b44:	e5845028 	str	r5, [r4, #40]
  501b48:	e5847024 	str	r7, [r4, #36]
  501b4c:	e3a00f41 	mov	r0, #260	; 0x104
  501b50:	ebfa29d5 	bl	38c2ac <_Z11CustomAllocjPKcii>
  501b54:	e1a01005 	mov	r1, r5
  501b58:	e1a06000 	mov	r6, r0
  501b5c:	eb0009c4 	bl	504274 <_ZN15CinematicCameraC1Eb>
  501b60:	e59f1198 	ldr	r1, [pc, #408]	; 501d00 <_ZN13CameraManagerC1EfffP11LevelObject+0x2d8>
  501b64:	e3a02012 	mov	r2, #18	; 0x12
  501b68:	e3a03001 	mov	r3, #1	; 0x1
  501b6c:	e584602c 	str	r6, [r4, #44]
  501b70:	e08f1001 	add	r1, pc, r1
  501b74:	e3a00f4a 	mov	r0, #296	; 0x128
  501b78:	ebfa29cb 	bl	38c2ac <_Z11CustomAllocjPKcii>
  501b7c:	e1a01005 	mov	r1, r5
  501b80:	e1a06000 	mov	r6, r0
  501b84:	eb060183 	bl	682198 <_ZN6glitch5scene15CEmptySceneNodeC1Ei>
  501b88:	e59f2174 	ldr	r2, [pc, #372]	; 501d04 <_ZN13CameraManagerC1EfffP11LevelObject+0x2dc>
  501b8c:	eddf7a59 	flds	s15, [pc, #356]
  501b90:	e5846030 	str	r6, [r4, #48]
  501b94:	edc47a2a 	fsts	s15, [r4, #168]
  501b98:	e79f2002 	ldr	r2, [pc, r2]
  501b9c:	edc47a0e 	fsts	s15, [r4, #56]
  501ba0:	edc47a0f 	fsts	s15, [r4, #60]
  501ba4:	edc47a10 	fsts	s15, [r4, #64]
  501ba8:	edc47a11 	fsts	s15, [r4, #68]
  501bac:	edc47a12 	fsts	s15, [r4, #72]
  501bb0:	edc47a13 	fsts	s15, [r4, #76]
  501bb4:	edc47a14 	fsts	s15, [r4, #80]
  501bb8:	edc47a15 	fsts	s15, [r4, #84]
  501bbc:	edc47a16 	fsts	s15, [r4, #88]
  501bc0:	edc47a1b 	fsts	s15, [r4, #108]
  501bc4:	edc47a1c 	fsts	s15, [r4, #112]
  501bc8:	edc47a1d 	fsts	s15, [r4, #116]
  501bcc:	edc47a1e 	fsts	s15, [r4, #120]
  501bd0:	edc47a1f 	fsts	s15, [r4, #124]
  501bd4:	edc47a20 	fsts	s15, [r4, #128]
  501bd8:	edc47a21 	fsts	s15, [r4, #132]
  501bdc:	edc47a22 	fsts	s15, [r4, #136]
  501be0:	edc47a23 	fsts	s15, [r4, #140]
  501be4:	edc47a28 	fsts	s15, [r4, #160]
  501be8:	edc47a29 	fsts	s15, [r4, #164]
  501bec:	e5845094 	str	r5, [r4, #148]
  501bf0:	e5c45034 	strb	r5, [r4, #52]
  501bf4:	e3a03001 	mov	r3, #1	; 0x1
  501bf8:	e5c45035 	strb	r5, [r4, #53]
  501bfc:	e5c43098 	strb	r3, [r4, #152]
  501c00:	e5c43064 	strb	r3, [r4, #100]
  501c04:	e3073abc 	movw	r3, #31420	; 0x7abc
  501c08:	e5c45036 	strb	r5, [r4, #54]
  501c0c:	e3403001 	movt	r3, #1	; 0x1
  501c10:	e5c45037 	strb	r5, [r4, #55]
  501c14:	e5845060 	str	r5, [r4, #96]
  501c18:	e5922000 	ldr	r2, [r2]
  501c1c:	e7923003 	ldr	r3, [r2, r3]
  501c20:	e59f20e0 	ldr	r2, [pc, #224]	; 501d08 <_ZN13CameraManagerC1EfffP11LevelObject+0x2e0>
  501c24:	e5935018 	ldr	r5, [r3, #24]
  501c28:	e79f0002 	ldr	r0, [pc, r2]
  501c2c:	e5953000 	ldr	r3, [r5]
  501c30:	e5936060 	ldr	r6, [r3, #96]
  501c34:	ebfbb16f 	bl	3ee1f8 <_ZN5World13GetObjectRootEv>
  501c38:	e59f20cc 	ldr	r2, [pc, #204]	; 501d0c <_ZN13CameraManagerC1EfffP11LevelObject+0x2e4>
  501c3c:	e1a01005 	mov	r1, r5
  501c40:	e08f2002 	add	r2, pc, r2
  501c44:	e1a03000 	mov	r3, r0
  501c48:	e28d0014 	add	r0, sp, #20	; 0x14
  501c4c:	e12fff36 	blx	r6
  501c50:	e59d3014 	ldr	r3, [sp, #20]
  501c54:	e3530000 	cmp	r3, #0	; 0x0
  501c58:	0a000003 	beq	501c6c <_ZN13CameraManagerC1EfffP11LevelObject+0x244>
  501c5c:	e5932000 	ldr	r2, [r3]
  501c60:	e512000c 	ldr	r0, [r2, #-12]
  501c64:	e0830000 	add	r0, r3, r0
  501c68:	ebfa1e5b 	bl	3895dc <_ZN6glitch21intrusive_ptr_releaseEPKNS_17IReferenceCountedE>
  501c6c:	e59530d8 	ldr	r3, [r5, #216]
  501c70:	e1a01009 	mov	r1, r9
  501c74:	e1a00003 	mov	r0, r3
  501c78:	e5843004 	str	r3, [r4, #4]
  501c7c:	e5933000 	ldr	r3, [r3]
  501c80:	e1a0e00f 	mov	lr, pc
  501c84:	e593f128 	ldr	pc, [r3, #296]
  501c88:	e5943004 	ldr	r3, [r4, #4]
  501c8c:	e1a0100b 	mov	r1, fp
  501c90:	e1a00003 	mov	r0, r3
  501c94:	e5933000 	ldr	r3, [r3]
  501c98:	e1a0e00f 	mov	lr, pc
  501c9c:	e593f12c 	ldr	pc, [r3, #300]
  501ca0:	e5943004 	ldr	r3, [r4, #4]
  501ca4:	e59d1004 	ldr	r1, [sp, #4]
  501ca8:	e1a00003 	mov	r0, r3
  501cac:	e5933000 	ldr	r3, [r3]
  501cb0:	e1a0e00f 	mov	lr, pc
  501cb4:	e593f134 	ldr	pc, [r3, #308]
  501cb8:	e5943004 	ldr	r3, [r4, #4]
  501cbc:	eddf7a0d 	flds	s15, [pc, #52]
  501cc0:	e28d1008 	add	r1, sp, #8	; 0x8
  501cc4:	e1a00003 	mov	r0, r3
  501cc8:	e5933000 	ldr	r3, [r3]
  501ccc:	e593310c 	ldr	r3, [r3, #268]
  501cd0:	edcd7a03 	fsts	s15, [sp, #12]
  501cd4:	edcd7a02 	fsts	s15, [sp, #8]
  501cd8:	eef77a00 	fconsts	s15, #112
  501cdc:	edcd7a04 	fsts	s15, [sp, #16]
  501ce0:	e12fff33 	blx	r3
  501ce4:	e3a03000 	mov	r3, #0	; 0x0
  501ce8:	e1a00004 	mov	r0, r4
  501cec:	e584301c 	str	r3, [r4, #28]
  501cf0:	e28dd01c 	add	sp, sp, #28	; 0x1c
  501cf4:	e8bd8ff0 	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
  501cf8:	00000000 	.word	0x00000000
  501cfc:	008424f4 	.word	0x008424f4
  501d00:	00842408 	.word	0x00842408
  501d04:	009880ec 	.word	0x009880ec
  501d08:	00985e30 	.word	0x00985e30
  501d0c:	0084235c 	.word	0x0084235c

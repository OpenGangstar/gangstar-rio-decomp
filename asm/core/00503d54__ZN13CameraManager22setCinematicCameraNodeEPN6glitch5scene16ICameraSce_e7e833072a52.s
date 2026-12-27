/* _ZN13CameraManager22setCinematicCameraNodeEPN6glitch5scene16ICameraSceneNodeE
 * CameraManager::setCinematicCameraNode(glitch::scene::ICameraSceneNode*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 17934
 * Address: 0x00503d54  Size: 0xa8
 * Instruction mode: ARM
 * Gameplay area: core
 * Component: unassigned
 * Attribution evidence: symbol scope:CameraManager; source candidate from embedded path
 * Source file candidate: CameraManager.cpp
 * Section: .text
 * Alias symbol indices: 17934
 * Status: analysis listing
 */

00503d54 <_ZN13CameraManager22setCinematicCameraNodeEPN6glitch5scene16ICameraSceneNodeE>:
  503d54:	e92d4070 	push	{r4, r5, r6, lr}
  503d58:	e2514000 	subs	r4, r1, #0	; 0x0
  503d5c:	e24dd008 	sub	sp, sp, #8	; 0x8
  503d60:	e1a05000 	mov	r5, r0
  503d64:	0a000007 	beq	503d88 <_ZN13CameraManager22setCinematicCameraNodeEPN6glitch5scene16ICameraSceneNodeE+0x34>
  503d68:	e1a00004 	mov	r0, r4
  503d6c:	e3a01000 	mov	r1, #0	; 0x0
  503d70:	eb0653e2 	bl	698d00 <_ZN6glitch5scene10ISceneNode22updateAbsolutePositionEb>
  503d74:	e595002c 	ldr	r0, [r5, #44]
  503d78:	e1a01004 	mov	r1, r4
  503d7c:	eb000161 	bl	504308 <_ZN15CinematicCamera13setCameraNodeEPN6glitch5scene16ICameraSceneNodeE>
  503d80:	e28dd008 	add	sp, sp, #8	; 0x8
  503d84:	e8bd8070 	pop	{r4, r5, r6, pc}
  503d88:	e59f1068 	ldr	r1, [pc, #104]	; 503df8 <_ZN13CameraManager22setCinematicCameraNodeEPN6glitch5scene16ICameraSceneNodeE+0xa4>
  503d8c:	e3072abc 	movw	r2, #31420	; 0x7abc
  503d90:	e3402001 	movt	r2, #1	; 0x1
  503d94:	e5903004 	ldr	r3, [r0, #4]
  503d98:	e79f1001 	ldr	r1, [pc, r1]
  503d9c:	e3530000 	cmp	r3, #0	; 0x0
  503da0:	e5911000 	ldr	r1, [r1]
  503da4:	e7912002 	ldr	r2, [r1, r2]
  503da8:	e5926018 	ldr	r6, [r2, #24]
  503dac:	e58d3004 	str	r3, [sp, #4]
  503db0:	0a000005 	beq	503dcc <_ZN13CameraManager22setCinematicCameraNodeEPN6glitch5scene16ICameraSceneNodeE+0x78>
  503db4:	e5932000 	ldr	r2, [r3]
  503db8:	e3a01001 	mov	r1, #1	; 0x1
  503dbc:	e512000c 	ldr	r0, [r2, #-12]
  503dc0:	e2800004 	add	r0, r0, #4	; 0x4
  503dc4:	e0830000 	add	r0, r3, r0
  503dc8:	ebfa0b9c 	bl	386c40 <__aeabi_uwrite8+0x610>
  503dcc:	e1a00006 	mov	r0, r6
  503dd0:	e28d1004 	add	r1, sp, #4	; 0x4
  503dd4:	eb05a506 	bl	66d1f4 <_ZN6glitch5scene13CSceneManager15setActiveCameraERKN5boost13intrusive_ptrINS0_16ICameraSceneNodeEEE>
  503dd8:	e59d3004 	ldr	r3, [sp, #4]
  503ddc:	e3530000 	cmp	r3, #0	; 0x0
  503de0:	0affffe3 	beq	503d74 <_ZN13CameraManager22setCinematicCameraNodeEPN6glitch5scene16ICameraSceneNodeE+0x20>
  503de4:	e5932000 	ldr	r2, [r3]
  503de8:	e512000c 	ldr	r0, [r2, #-12]
  503dec:	e0830000 	add	r0, r3, r0
  503df0:	ebfa15f9 	bl	3895dc <_ZN6glitch21intrusive_ptr_releaseEPKNS_17IReferenceCountedE>
  503df4:	eaffffde 	b	503d74 <_ZN13CameraManager22setCinematicCameraNodeEPN6glitch5scene16ICameraSceneNodeE+0x20>
  503df8:	00985eec 	.word	0x00985eec

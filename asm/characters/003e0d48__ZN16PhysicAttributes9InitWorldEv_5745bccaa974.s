/* _ZN16PhysicAttributes9InitWorldEv
 * PhysicAttributes::InitWorld()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 31221
 * Address: 0x003e0d48  Size: 0x174
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:PhysicAttributes; source candidate from embedded path
 * Source file candidate: PhysicAttributes.cpp
 * Section: .text
 * Alias symbol indices: 31221
 * Status: analysis listing
 */

003e0d48 <_ZN16PhysicAttributes9InitWorldEv>:
  3e0d48:	e59f114c 	ldr	r1, [pc, #332]	; 3e0e9c <_ZN16PhysicAttributes9InitWorldEv+0x154>
  3e0d4c:	e3090260 	movw	r0, #37472	; 0x9260
  3e0d50:	e92d47f0 	push	{r4, r5, r6, r7, r8, r9, sl, lr}
  3e0d54:	ed2d8b02 	vstmdb	sp!, {d8}
  3e0d58:	e3a03001 	mov	r3, #1	; 0x1
  3e0d5c:	ed9f8a4d 	flds	s16, [pc, #308]
  3e0d60:	e24dd048 	sub	sp, sp, #72	; 0x48
  3e0d64:	e08f1001 	add	r1, pc, r1
  3e0d68:	e30125fa 	movw	r2, #5626	; 0x15fa
  3e0d6c:	e3400001 	movt	r0, #1	; 0x1
  3e0d70:	ed8d8a10 	fsts	s16, [sp, #64]
  3e0d74:	ed8d8a11 	fsts	s16, [sp, #68]
  3e0d78:	ebfead4b 	bl	38c2ac <_Z11CustomAllocjPKcii>
  3e0d7c:	e59f411c 	ldr	r4, [pc, #284]	; 3e0ea0 <_ZN16PhysicAttributes9InitWorldEv+0x158>
  3e0d80:	e3a02001 	mov	r2, #1	; 0x1
  3e0d84:	e28d1040 	add	r1, sp, #64	; 0x40
  3e0d88:	e08f4004 	add	r4, pc, r4
  3e0d8c:	e3a09001 	mov	r9, #1	; 0x1
  3e0d90:	e3a0a000 	mov	sl, #0	; 0x0
  3e0d94:	e3a07f5b 	mov	r7, #364	; 0x16c
  3e0d98:	e1a0600a 	mov	r6, sl
  3e0d9c:	e1a05000 	mov	r5, r0
  3e0da0:	eb162b5a 	bl	96bb10 <_ZN7b2WorldC1ERK6b2Vec2b>
  3e0da4:	e59f30f8 	ldr	r3, [pc, #248]	; 3e0ea4 <_ZN16PhysicAttributes9InitWorldEv+0x15c>
  3e0da8:	e3092254 	movw	r2, #37460	; 0x9254
  3e0dac:	e3402001 	movt	r2, #1	; 0x1
  3e0db0:	e59f10f0 	ldr	r1, [pc, #240]	; 3e0ea8 <_ZN16PhysicAttributes9InitWorldEv+0x160>
  3e0db4:	e7948003 	ldr	r8, [r4, r3]
  3e0db8:	e3093255 	movw	r3, #37461	; 0x9255
  3e0dbc:	e3403001 	movt	r3, #1	; 0x1
  3e0dc0:	e7941001 	ldr	r1, [r4, r1]
  3e0dc4:	e5885000 	str	r5, [r8]
  3e0dc8:	e7c59002 	strb	r9, [r5, r2]
  3e0dcc:	e5982000 	ldr	r2, [r8]
  3e0dd0:	e7c2a003 	strb	sl, [r2, r3]
  3e0dd4:	e5980000 	ldr	r0, [r8]
  3e0dd8:	eb162bb0 	bl	96bca0 <_ZN7b2World18SetContactListenerEP17b2ContactListener>
  3e0ddc:	e59f30c8 	ldr	r3, [pc, #200]	; 3e0eac <_ZN16PhysicAttributes9InitWorldEv+0x164>
  3e0de0:	e5980000 	ldr	r0, [r8]
  3e0de4:	e7941003 	ldr	r1, [r4, r3]
  3e0de8:	eb162ba8 	bl	96bc90 <_ZN7b2World16SetContactFilterEP15b2ContactFilter>
  3e0dec:	e59f30bc 	ldr	r3, [pc, #188]	; 3e0eb0 <_ZN16PhysicAttributes9InitWorldEv+0x168>
  3e0df0:	e5980000 	ldr	r0, [r8]
  3e0df4:	e7941003 	ldr	r1, [r4, r3]
  3e0df8:	eb162ba0 	bl	96bc80 <_ZN7b2World22SetDestructionListenerEP21b2DestructionListener>
  3e0dfc:	eef77a00 	fconsts	s15, #112
  3e0e00:	e28d1004 	add	r1, sp, #4	; 0x4
  3e0e04:	e5980000 	ldr	r0, [r8]
  3e0e08:	e5cd902c 	strb	r9, [sp, #44]
  3e0e0c:	ed8d8a0f 	fsts	s16, [sp, #60]
  3e0e10:	e58da030 	str	sl, [sp, #48]
  3e0e14:	ed8d8a02 	fsts	s16, [sp, #8]
  3e0e18:	ed8d8a03 	fsts	s16, [sp, #12]
  3e0e1c:	ed8d8a04 	fsts	s16, [sp, #16]
  3e0e20:	ed8d8a05 	fsts	s16, [sp, #20]
  3e0e24:	ed8d8a06 	fsts	s16, [sp, #24]
  3e0e28:	ed8d8a07 	fsts	s16, [sp, #28]
  3e0e2c:	ed8d8a08 	fsts	s16, [sp, #32]
  3e0e30:	ed8d8a09 	fsts	s16, [sp, #36]
  3e0e34:	e5cd9028 	strb	r9, [sp, #40]
  3e0e38:	e5cd9029 	strb	r9, [sp, #41]
  3e0e3c:	ed8d8a0e 	fsts	s16, [sp, #56]
  3e0e40:	e5cda02a 	strb	sl, [sp, #42]
  3e0e44:	edcd7a0d 	fsts	s15, [sp, #52]
  3e0e48:	e5cda02b 	strb	sl, [sp, #43]
  3e0e4c:	e58da004 	str	sl, [sp, #4]
  3e0e50:	eb162ba9 	bl	96bcfc <_ZN7b2World10CreateBodyEPK9b2BodyDef>
  3e0e54:	e59f2058 	ldr	r2, [pc, #88]	; 3e0eb4 <_ZN16PhysicAttributes9InitWorldEv+0x16c>
  3e0e58:	e7942002 	ldr	r2, [r4, r2]
  3e0e5c:	e1a03000 	mov	r3, r0
  3e0e60:	e5980000 	ldr	r0, [r8]
  3e0e64:	e1a01003 	mov	r1, r3
  3e0e68:	e5823000 	str	r3, [r2]
  3e0e6c:	eb162b97 	bl	96bcd0 <_ZN7b2World21SetNonStaticBodyStartEP6b2Body>
  3e0e70:	e59f3040 	ldr	r3, [pc, #64]	; 3e0eb8 <_ZN16PhysicAttributes9InitWorldEv+0x170>
  3e0e74:	e7944003 	ldr	r4, [r4, r3]
  3e0e78:	e0204697 	mla	r0, r7, r6, r4
  3e0e7c:	e2866001 	add	r6, r6, #1	; 0x1
  3e0e80:	ebffbd0c 	bl	3d02b8 <_ZN16DestructibleInfo4InitEv>
  3e0e84:	e356000a 	cmp	r6, #10	; 0xa
  3e0e88:	1afffffa 	bne	3e0e78 <_ZN16PhysicAttributes9InitWorldEv+0x130>
  3e0e8c:	e28dd048 	add	sp, sp, #72	; 0x48
  3e0e90:	ecbd8b02 	vldmia	sp!, {d8}
  3e0e94:	e8bd87f0 	pop	{r4, r5, r6, r7, r8, r9, sl, pc}
  3e0e98:	00000000 	.word	0x00000000
  3e0e9c:	0094cdbc 	.word	0x0094cdbc
  3e0ea0:	00aa471c 	.word	0x00aa471c
  3e0ea4:	0000192c 	.word	0x0000192c
  3e0ea8:	000006f8 	.word	0x000006f8
  3e0eac:	00004808 	.word	0x00004808
  3e0eb0:	000016d4 	.word	0x000016d4
  3e0eb4:	0000266c 	.word	0x0000266c
  3e0eb8:	00001134 	.word	0x00001134

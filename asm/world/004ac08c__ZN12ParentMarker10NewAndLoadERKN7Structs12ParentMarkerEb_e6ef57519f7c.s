/* _ZN12ParentMarker10NewAndLoadERKN7Structs12ParentMarkerEb
 * ParentMarker::NewAndLoad(Structs::ParentMarker const&, bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 28885
 * Address: 0x004ac08c  Size: 0xc0
 * Instruction mode: ARM
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:ParentMarker; source candidate from embedded path
 * Source file candidate: ParentMarker.cpp
 * Section: .text
 * Alias symbol indices: 28885
 * Status: analysis listing
 */

004ac08c <_ZN12ParentMarker10NewAndLoadERKN7Structs12ParentMarkerEb>:
  4ac08c:	e92d47f0 	push	{r4, r5, r6, r7, r8, r9, sl, lr}
  4ac090:	e1a08000 	mov	r8, r0
  4ac094:	e1a00001 	mov	r0, r1
  4ac098:	e59f4098 	ldr	r4, [pc, #152]	; 4ac138 <_ZN12ParentMarker10NewAndLoadERKN7Structs12ParentMarkerEb+0xac>
  4ac09c:	ebffff8b 	bl	4abed0 <_ZN12ParentMarker3NewEb>
  4ac0a0:	e59f2094 	ldr	r2, [pc, #148]	; 4ac13c <_ZN12ParentMarker10NewAndLoadERKN7Structs12ParentMarkerEb+0xb0>
  4ac0a4:	e08f4004 	add	r4, pc, r4
  4ac0a8:	e794a002 	ldr	sl, [r4, r2]
  4ac0ac:	e59a9000 	ldr	r9, [sl]
  4ac0b0:	e2199001 	ands	r9, r9, #1	; 0x1
  4ac0b4:	e5903000 	ldr	r3, [r0]
  4ac0b8:	e1a05000 	mov	r5, r0
  4ac0bc:	e5937104 	ldr	r7, [r3, #260]
  4ac0c0:	0a00000a 	beq	4ac0f0 <_ZN12ParentMarker10NewAndLoadERKN7Structs12ParentMarkerEb+0x64>
  4ac0c4:	e59f6074 	ldr	r6, [pc, #116]	; 4ac140 <_ZN12ParentMarker10NewAndLoadERKN7Structs12ParentMarkerEb+0xb4>
  4ac0c8:	e7942006 	ldr	r2, [r4, r6]
  4ac0cc:	e1a01008 	mov	r1, r8
  4ac0d0:	e1a00005 	mov	r0, r5
  4ac0d4:	e12fff37 	blx	r7
  4ac0d8:	e1a00005 	mov	r0, r5
  4ac0dc:	e5953000 	ldr	r3, [r5]
  4ac0e0:	e1a0e00f 	mov	lr, pc
  4ac0e4:	e593f03c 	ldr	pc, [r3, #60]
  4ac0e8:	e1a00005 	mov	r0, r5
  4ac0ec:	e8bd87f0 	pop	{r4, r5, r6, r7, r8, r9, sl, pc}
  4ac0f0:	e1a0000a 	mov	r0, sl
  4ac0f4:	ebfb136f 	bl	370eb8 <_ZN3glf11GlobalsBaseD1Ev-0x690>
  4ac0f8:	e3500000 	cmp	r0, #0	; 0x0
  4ac0fc:	0afffff0 	beq	4ac0c4 <_ZN12ParentMarker10NewAndLoadERKN7Structs12ParentMarkerEb+0x38>
  4ac100:	e59f6038 	ldr	r6, [pc, #56]	; 4ac140 <_ZN12ParentMarker10NewAndLoadERKN7Structs12ParentMarkerEb+0xb4>
  4ac104:	e1a01009 	mov	r1, r9
  4ac108:	e7949006 	ldr	r9, [r4, r6]
  4ac10c:	e1a00009 	mov	r0, r9
  4ac110:	ebff01b7 	bl	46c7f4 <_ZN13CLightFactoryC1Eb>
  4ac114:	e1a0000a 	mov	r0, sl
  4ac118:	ebfb1414 	bl	371170 <_ZN3glf11GlobalsBaseD1Ev-0x3d8>
  4ac11c:	e59f3020 	ldr	r3, [pc, #32]	; 4ac144 <_ZN12ParentMarker10NewAndLoadERKN7Structs12ParentMarkerEb+0xb8>
  4ac120:	e1a00009 	mov	r0, r9
  4ac124:	e7941003 	ldr	r1, [r4, r3]
  4ac128:	e59f3018 	ldr	r3, [pc, #24]	; 4ac148 <_ZN12ParentMarker10NewAndLoadERKN7Structs12ParentMarkerEb+0xbc>
  4ac12c:	e7942003 	ldr	r2, [r4, r3]
  4ac130:	ebfb123a 	bl	370a20 <_ZN3glf11GlobalsBaseD1Ev-0xb28>
  4ac134:	eaffffe3 	b	4ac0c8 <_ZN12ParentMarker10NewAndLoadERKN7Structs12ParentMarkerEb+0x3c>
  4ac138:	009d9400 	.word	0x009d9400
  4ac13c:	00000f54 	.word	0x00000f54
  4ac140:	00004470 	.word	0x00004470
  4ac144:	000045e4 	.word	0x000045e4
  4ac148:	00001838 	.word	0x00001838

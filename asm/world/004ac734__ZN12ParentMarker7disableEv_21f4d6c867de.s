/* _ZN12ParentMarker7disableEv
 * ParentMarker::disable()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 12821
 * Address: 0x004ac734  Size: 0x84
 * Instruction mode: ARM
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:ParentMarker; source candidate from embedded path
 * Source file candidate: ParentMarker.cpp
 * Section: .text
 * Alias symbol indices: 12821
 * Status: analysis listing
 */

004ac734 <_ZN12ParentMarker7disableEv>:
  4ac734:	e92d41f0 	push	{r4, r5, r6, r7, r8, lr}
  4ac738:	e1a05000 	mov	r5, r0
  4ac73c:	ebfc7e78 	bl	3cc124 <_ZN11LevelObject7disableEv>
  4ac740:	e59f7068 	ldr	r7, [pc, #104]	; 4ac7b0 <_ZN12ParentMarker7disableEv+0x7c>
  4ac744:	e5953098 	ldr	r3, [r5, #152]
  4ac748:	e08f7007 	add	r7, pc, r7
  4ac74c:	e3530000 	cmp	r3, #0	; 0x0
  4ac750:	da000014 	ble	4ac7a8 <_ZN12ParentMarker7disableEv+0x74>
  4ac754:	e59f8058 	ldr	r8, [pc, #88]	; 4ac7b4 <_ZN12ParentMarker7disableEv+0x80>
  4ac758:	e3a04000 	mov	r4, #0	; 0x0
  4ac75c:	e7976008 	ldr	r6, [r7, r8]
  4ac760:	e5953094 	ldr	r3, [r5, #148]
  4ac764:	e1a00006 	mov	r0, r6
  4ac768:	e3a02000 	mov	r2, #0	; 0x0
  4ac76c:	e7931284 	ldr	r1, [r3, r4, lsl #5]
  4ac770:	e2844001 	add	r4, r4, #1	; 0x1
  4ac774:	eb04ca2e 	bl	5df034 <_ZN17GameObjectManager7disableEP11LevelObjectb>
  4ac778:	e5953098 	ldr	r3, [r5, #152]
  4ac77c:	e1530004 	cmp	r3, r4
  4ac780:	cafffff6 	bgt	4ac760 <_ZN12ParentMarker7disableEv+0x2c>
  4ac784:	e7974008 	ldr	r4, [r7, r8]
  4ac788:	e1a01005 	mov	r1, r5
  4ac78c:	e1a00004 	mov	r0, r4
  4ac790:	eb04c39d 	bl	5dd60c <_ZN17GameObjectManager6RemoveEP11LevelObject>
  4ac794:	e1a00004 	mov	r0, r4
  4ac798:	e1a01005 	mov	r1, r5
  4ac79c:	e3a02003 	mov	r2, #3	; 0x3
  4ac7a0:	e8bd41f0 	pop	{r4, r5, r6, r7, r8, lr}
  4ac7a4:	ea04c52b 	b	5ddc58 <_ZN17GameObjectManager3AddEP11LevelObjecti>
  4ac7a8:	e59f8004 	ldr	r8, [pc, #4]	; 4ac7b4 <_ZN12ParentMarker7disableEv+0x80>
  4ac7ac:	eafffff4 	b	4ac784 <_ZN12ParentMarker7disableEv+0x50>
  4ac7b0:	009d8d5c 	.word	0x009d8d5c
  4ac7b4:	00003600 	.word	0x00003600

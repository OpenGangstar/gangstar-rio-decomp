/* _ZN21RandomEncounterMarker10NewAndLoadERKN7Structs6MarkerEb
 * RandomEncounterMarker::NewAndLoad(Structs::Marker const&, bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 26224
 * Address: 0x004c86d4  Size: 0xb8
 * Instruction mode: ARM
 * Gameplay area: missions
 * Component: unassigned
 * Attribution evidence: symbol scope:RandomEncounterMarker
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 26224
 * Status: analysis listing
 */

004c86d4 <_ZN21RandomEncounterMarker10NewAndLoadERKN7Structs6MarkerEb>:
  4c86d4:	e92d47f0 	push	{r4, r5, r6, r7, r8, r9, sl, lr}
  4c86d8:	e1a07000 	mov	r7, r0
  4c86dc:	e1a00001 	mov	r0, r1
  4c86e0:	e59f4090 	ldr	r4, [pc, #144]	; 4c8778 <_ZN21RandomEncounterMarker10NewAndLoadERKN7Structs6MarkerEb+0xa4>
  4c86e4:	ebffffc3 	bl	4c85f8 <_ZN21RandomEncounterMarker3NewEb>
  4c86e8:	e59f308c 	ldr	r3, [pc, #140]	; 4c877c <_ZN21RandomEncounterMarker10NewAndLoadERKN7Structs6MarkerEb+0xa8>
  4c86ec:	e08f4004 	add	r4, pc, r4
  4c86f0:	e7948003 	ldr	r8, [r4, r3]
  4c86f4:	e598a000 	ldr	sl, [r8]
  4c86f8:	e21aa001 	ands	sl, sl, #1	; 0x1
  4c86fc:	e1a05000 	mov	r5, r0
  4c8700:	0a00000a 	beq	4c8730 <_ZN21RandomEncounterMarker10NewAndLoadERKN7Structs6MarkerEb+0x5c>
  4c8704:	e59f6074 	ldr	r6, [pc, #116]	; 4c8780 <_ZN21RandomEncounterMarker10NewAndLoadERKN7Structs6MarkerEb+0xac>
  4c8708:	e7942006 	ldr	r2, [r4, r6]
  4c870c:	e1a01007 	mov	r1, r7
  4c8710:	e1a00005 	mov	r0, r5
  4c8714:	eb00006e 	bl	4c88d4 <_ZN14Transformation4LoadERKN7Structs6MarkerEPN6glitch7collada15CColladaFactoryE>
  4c8718:	e1a00005 	mov	r0, r5
  4c871c:	e5953000 	ldr	r3, [r5]
  4c8720:	e1a0e00f 	mov	lr, pc
  4c8724:	e593f03c 	ldr	pc, [r3, #60]
  4c8728:	e1a00005 	mov	r0, r5
  4c872c:	e8bd87f0 	pop	{r4, r5, r6, r7, r8, r9, sl, pc}
  4c8730:	e1a00008 	mov	r0, r8
  4c8734:	ebfaa1df 	bl	370eb8 <_ZN3glf11GlobalsBaseD1Ev-0x690>
  4c8738:	e3500000 	cmp	r0, #0	; 0x0
  4c873c:	0afffff0 	beq	4c8704 <_ZN21RandomEncounterMarker10NewAndLoadERKN7Structs6MarkerEb+0x30>
  4c8740:	e59f6038 	ldr	r6, [pc, #56]	; 4c8780 <_ZN21RandomEncounterMarker10NewAndLoadERKN7Structs6MarkerEb+0xac>
  4c8744:	e1a0100a 	mov	r1, sl
  4c8748:	e794a006 	ldr	sl, [r4, r6]
  4c874c:	e1a0000a 	mov	r0, sl
  4c8750:	ebfe9027 	bl	46c7f4 <_ZN13CLightFactoryC1Eb>
  4c8754:	e1a00008 	mov	r0, r8
  4c8758:	ebfaa284 	bl	371170 <_ZN3glf11GlobalsBaseD1Ev-0x3d8>
  4c875c:	e59f3020 	ldr	r3, [pc, #32]	; 4c8784 <_ZN21RandomEncounterMarker10NewAndLoadERKN7Structs6MarkerEb+0xb0>
  4c8760:	e1a0000a 	mov	r0, sl
  4c8764:	e7941003 	ldr	r1, [r4, r3]
  4c8768:	e59f3018 	ldr	r3, [pc, #24]	; 4c8788 <_ZN21RandomEncounterMarker10NewAndLoadERKN7Structs6MarkerEb+0xb4>
  4c876c:	e7942003 	ldr	r2, [r4, r3]
  4c8770:	ebfaa0aa 	bl	370a20 <_ZN3glf11GlobalsBaseD1Ev-0xb28>
  4c8774:	eaffffe3 	b	4c8708 <_ZN21RandomEncounterMarker10NewAndLoadERKN7Structs6MarkerEb+0x34>
  4c8778:	009bcdb8 	.word	0x009bcdb8
  4c877c:	00000f54 	.word	0x00000f54
  4c8780:	00004470 	.word	0x00004470
  4c8784:	000045e4 	.word	0x000045e4
  4c8788:	00001838 	.word	0x00001838

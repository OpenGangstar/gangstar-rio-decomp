/* _ZN16JumpParentMarker10NewAndLoadERKN7Structs16JumpParentMarkerEb
 * JumpParentMarker::NewAndLoad(Structs::JumpParentMarker const&, bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 18797
 * Address: 0x004ad154  Size: 0xc0
 * Instruction mode: ARM
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:JumpParentMarker
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 18797
 * Status: analysis listing
 */

004ad154 <_ZN16JumpParentMarker10NewAndLoadERKN7Structs16JumpParentMarkerEb>:
  4ad154:	e92d47f0 	push	{r4, r5, r6, r7, r8, r9, sl, lr}
  4ad158:	e1a08000 	mov	r8, r0
  4ad15c:	e1a00001 	mov	r0, r1
  4ad160:	e59f4098 	ldr	r4, [pc, #152]	; 4ad200 <_ZN16JumpParentMarker10NewAndLoadERKN7Structs16JumpParentMarkerEb+0xac>
  4ad164:	ebffff79 	bl	4acf50 <_ZN16JumpParentMarker3NewEb>
  4ad168:	e59f2094 	ldr	r2, [pc, #148]	; 4ad204 <_ZN16JumpParentMarker10NewAndLoadERKN7Structs16JumpParentMarkerEb+0xb0>
  4ad16c:	e08f4004 	add	r4, pc, r4
  4ad170:	e794a002 	ldr	sl, [r4, r2]
  4ad174:	e59a9000 	ldr	r9, [sl]
  4ad178:	e2199001 	ands	r9, r9, #1	; 0x1
  4ad17c:	e5903000 	ldr	r3, [r0]
  4ad180:	e1a05000 	mov	r5, r0
  4ad184:	e5937108 	ldr	r7, [r3, #264]
  4ad188:	0a00000a 	beq	4ad1b8 <_ZN16JumpParentMarker10NewAndLoadERKN7Structs16JumpParentMarkerEb+0x64>
  4ad18c:	e59f6074 	ldr	r6, [pc, #116]	; 4ad208 <_ZN16JumpParentMarker10NewAndLoadERKN7Structs16JumpParentMarkerEb+0xb4>
  4ad190:	e7942006 	ldr	r2, [r4, r6]
  4ad194:	e1a01008 	mov	r1, r8
  4ad198:	e1a00005 	mov	r0, r5
  4ad19c:	e12fff37 	blx	r7
  4ad1a0:	e1a00005 	mov	r0, r5
  4ad1a4:	e5953000 	ldr	r3, [r5]
  4ad1a8:	e1a0e00f 	mov	lr, pc
  4ad1ac:	e593f03c 	ldr	pc, [r3, #60]
  4ad1b0:	e1a00005 	mov	r0, r5
  4ad1b4:	e8bd87f0 	pop	{r4, r5, r6, r7, r8, r9, sl, pc}
  4ad1b8:	e1a0000a 	mov	r0, sl
  4ad1bc:	ebfb0f3d 	bl	370eb8 <_ZN3glf11GlobalsBaseD1Ev-0x690>
  4ad1c0:	e3500000 	cmp	r0, #0	; 0x0
  4ad1c4:	0afffff0 	beq	4ad18c <_ZN16JumpParentMarker10NewAndLoadERKN7Structs16JumpParentMarkerEb+0x38>
  4ad1c8:	e59f6038 	ldr	r6, [pc, #56]	; 4ad208 <_ZN16JumpParentMarker10NewAndLoadERKN7Structs16JumpParentMarkerEb+0xb4>
  4ad1cc:	e1a01009 	mov	r1, r9
  4ad1d0:	e7949006 	ldr	r9, [r4, r6]
  4ad1d4:	e1a00009 	mov	r0, r9
  4ad1d8:	ebfefd85 	bl	46c7f4 <_ZN13CLightFactoryC1Eb>
  4ad1dc:	e1a0000a 	mov	r0, sl
  4ad1e0:	ebfb0fe2 	bl	371170 <_ZN3glf11GlobalsBaseD1Ev-0x3d8>
  4ad1e4:	e59f3020 	ldr	r3, [pc, #32]	; 4ad20c <_ZN16JumpParentMarker10NewAndLoadERKN7Structs16JumpParentMarkerEb+0xb8>
  4ad1e8:	e1a00009 	mov	r0, r9
  4ad1ec:	e7941003 	ldr	r1, [r4, r3]
  4ad1f0:	e59f3018 	ldr	r3, [pc, #24]	; 4ad210 <_ZN16JumpParentMarker10NewAndLoadERKN7Structs16JumpParentMarkerEb+0xbc>
  4ad1f4:	e7942003 	ldr	r2, [r4, r3]
  4ad1f8:	ebfb0e08 	bl	370a20 <_ZN3glf11GlobalsBaseD1Ev-0xb28>
  4ad1fc:	eaffffe3 	b	4ad190 <_ZN16JumpParentMarker10NewAndLoadERKN7Structs16JumpParentMarkerEb+0x3c>
  4ad200:	009d8338 	.word	0x009d8338
  4ad204:	00000f54 	.word	0x00000f54
  4ad208:	00004470 	.word	0x00004470
  4ad20c:	000045e4 	.word	0x000045e4
  4ad210:	00001838 	.word	0x00001838

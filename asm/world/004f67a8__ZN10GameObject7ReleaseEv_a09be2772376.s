/* _ZN10GameObject7ReleaseEv
 * GameObject::Release()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 27894
 * Address: 0x004f67a8  Size: 0x6c
 * Instruction mode: ARM
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:GameObject; source candidate from embedded path
 * Source file candidate: GameObject.cpp
 * Section: .text
 * Alias symbol indices: 27894
 * Status: analysis listing
 */

004f67a8 <_ZN10GameObject7ReleaseEv>:
  4f67a8:	e92d4010 	push	{r4, lr}
  4f67ac:	e1a01000 	mov	r1, r0
  4f67b0:	e1a04000 	mov	r4, r0
  4f67b4:	e590000c 	ldr	r0, [r0, #12]
  4f67b8:	eb038c56 	bl	5d9918 <_ZN17GameObjectManager14removeFromGridEP11LevelObject>
  4f67bc:	e59f3048 	ldr	r3, [pc, #72]	; 4f680c <_ZN10GameObject7ReleaseEv+0x64>
  4f67c0:	e79f3003 	ldr	r3, [pc, r3]
  4f67c4:	e5930000 	ldr	r0, [r3]
  4f67c8:	e3500000 	cmp	r0, #0	; 0x0
  4f67cc:	0a000002 	beq	4f67dc <_ZN10GameObject7ReleaseEv+0x34>
  4f67d0:	e5903b98 	ldr	r3, [r0, #2968]
  4f67d4:	e1540003 	cmp	r4, r3
  4f67d8:	0a000008 	beq	4f6800 <_ZN10GameObject7ReleaseEv+0x58>
  4f67dc:	e59f302c 	ldr	r3, [pc, #44]	; 4f6810 <_ZN10GameObject7ReleaseEv+0x68>
  4f67e0:	e28410b0 	add	r1, r4, #176	; 0xb0
  4f67e4:	e3a02001 	mov	r2, #1	; 0x1
  4f67e8:	e79f3003 	ldr	r3, [pc, r3]
  4f67ec:	e5930000 	ldr	r0, [r3]
  4f67f0:	ebfb6402 	bl	3cf800 <_Z11DestroyBodyP7b2WorldRP6b2Bodyb>
  4f67f4:	e1a00004 	mov	r0, r4
  4f67f8:	e8bd4010 	pop	{r4, lr}
  4f67fc:	eafb50c1 	b	3cab08 <_ZN11LevelObject7ReleaseEv>
  4f6800:	e3a01000 	mov	r1, #0	; 0x0
  4f6804:	ebfefa1b 	bl	4b5078 <_ZN6Player20setClosestGameObjectEP10GameObject>
  4f6808:	eafffff3 	b	4f67dc <_ZN10GameObject7ReleaseEv+0x34>
  4f680c:	0099242c 	.word	0x0099242c
  4f6810:	009905e8 	.word	0x009905e8

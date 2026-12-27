/* _ZNK7Vehicle9getTrailsEv
 * Vehicle::getTrails() const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 21558
 * Address: 0x006217dc  Size: 0x68
 * Instruction mode: ARM
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Vehicle; source candidate from embedded path
 * Source file candidate: Vehicle.cpp
 * Section: .text
 * Alias symbol indices: 21558
 * Status: analysis listing
 */

006217dc <_ZNK7Vehicle9getTrailsEv>:
  6217dc:	e92d4010 	push	{r4, lr}
  6217e0:	e1a04000 	mov	r4, r0
  6217e4:	e59002dc 	ldr	r0, [r0, #732]
  6217e8:	e3a03002 	mov	r3, #2	; 0x2
  6217ec:	e59f104c 	ldr	r1, [pc, #76]	; 621840 <_ZNK7Vehicle9getTrailsEv+0x64>
  6217f0:	e3002d26 	movw	r2, #3366	; 0xd26
  6217f4:	e1a00310 	lsl	r0, r0, r3
  6217f8:	e08f1001 	add	r1, pc, r1
  6217fc:	ebf5aaaa 	bl	38c2ac <_Z11CustomAllocjPKcii>
  621800:	e59432dc 	ldr	r3, [r4, #732]
  621804:	e3530000 	cmp	r3, #0	; 0x0
  621808:	d8bd8010 	pople	{r4, pc}
  62180c:	e3a03000 	mov	r3, #0	; 0x0
  621810:	e1a01000 	mov	r1, r0
  621814:	e1a02003 	mov	r2, r3
  621818:	e594c2e0 	ldr	ip, [r4, #736]
  62181c:	e2822001 	add	r2, r2, #1	; 0x1
  621820:	e08cc003 	add	ip, ip, r3
  621824:	e2833050 	add	r3, r3, #80	; 0x50
  621828:	e59cc044 	ldr	ip, [ip, #68]
  62182c:	e481c004 	str	ip, [r1], #4
  621830:	e594c2dc 	ldr	ip, [r4, #732]
  621834:	e15c0002 	cmp	ip, r2
  621838:	cafffff6 	bgt	621818 <_ZNK7Vehicle9getTrailsEv+0x3c>
  62183c:	e8bd8010 	pop	{r4, pc}
  621840:	00733a50 	.word	0x00733a50

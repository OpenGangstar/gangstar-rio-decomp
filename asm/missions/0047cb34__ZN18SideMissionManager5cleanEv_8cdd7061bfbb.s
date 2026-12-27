/* _ZN18SideMissionManager5cleanEv
 * SideMissionManager::clean()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 16538
 * Address: 0x0047cb34  Size: 0xc0
 * Instruction mode: ARM
 * Gameplay area: missions
 * Component: unassigned
 * Attribution evidence: symbol scope:SideMissionManager; source candidate from embedded path
 * Source file candidate: SideMissionManager.cpp
 * Section: .text
 * Alias symbol indices: 16538
 * Status: analysis listing
 */

0047cb34 <_ZN18SideMissionManager5cleanEv>:
  47cb34:	e92d41f0 	push	{r4, r5, r6, r7, r8, lr}
  47cb38:	e59f40a0 	ldr	r4, [pc, #160]	; 47cbe0 <_ZN18SideMissionManager5cleanEv+0xac>
  47cb3c:	e59f60a0 	ldr	r6, [pc, #160]	; 47cbe4 <_ZN18SideMissionManager5cleanEv+0xb0>
  47cb40:	e08f4004 	add	r4, pc, r4
  47cb44:	e7943006 	ldr	r3, [r4, r6]
  47cb48:	e5935000 	ldr	r5, [r3]
  47cb4c:	e3550000 	cmp	r5, #0	; 0x0
  47cb50:	0a000003 	beq	47cb64 <_ZN18SideMissionManager5cleanEv+0x30>
  47cb54:	e1a00005 	mov	r0, r5
  47cb58:	ebfff893 	bl	47adac <_ZN20AmbulanceSideMissionD1Ev>
  47cb5c:	e1a00005 	mov	r0, r5
  47cb60:	ebfc3ebf 	bl	38c664 <_ZdlPv>
  47cb64:	e59f707c 	ldr	r7, [pc, #124]	; 47cbe8 <_ZN18SideMissionManager5cleanEv+0xb4>
  47cb68:	e3a01000 	mov	r1, #0	; 0x0
  47cb6c:	e7942006 	ldr	r2, [r4, r6]
  47cb70:	e7943007 	ldr	r3, [r4, r7]
  47cb74:	e5821000 	str	r1, [r2]
  47cb78:	e5935000 	ldr	r5, [r3]
  47cb7c:	e1550001 	cmp	r5, r1
  47cb80:	0a000003 	beq	47cb94 <_ZN18SideMissionManager5cleanEv+0x60>
  47cb84:	e1a00005 	mov	r0, r5
  47cb88:	ebfff9fa 	bl	47b378 <_ZN19DeliverySideMissionD1Ev>
  47cb8c:	e1a00005 	mov	r0, r5
  47cb90:	ebfc3eb3 	bl	38c664 <_ZdlPv>
  47cb94:	e59f6050 	ldr	r6, [pc, #80]	; 47cbec <_ZN18SideMissionManager5cleanEv+0xb8>
  47cb98:	e3a01000 	mov	r1, #0	; 0x0
  47cb9c:	e7942007 	ldr	r2, [r4, r7]
  47cba0:	e7943006 	ldr	r3, [r4, r6]
  47cba4:	e5821000 	str	r1, [r2]
  47cba8:	e5935000 	ldr	r5, [r3]
  47cbac:	e1550001 	cmp	r5, r1
  47cbb0:	0a000003 	beq	47cbc4 <_ZN18SideMissionManager5cleanEv+0x90>
  47cbb4:	e1a00005 	mov	r0, r5
  47cbb8:	eb0001e6 	bl	47d358 <_ZN15TaxiSideMissionD1Ev>
  47cbbc:	e1a00005 	mov	r0, r5
  47cbc0:	ebfc3ea7 	bl	38c664 <_ZdlPv>
  47cbc4:	e59f2024 	ldr	r2, [pc, #36]	; 47cbf0 <_ZN18SideMissionManager5cleanEv+0xbc>
  47cbc8:	e3a03000 	mov	r3, #0	; 0x0
  47cbcc:	e7941006 	ldr	r1, [r4, r6]
  47cbd0:	e7942002 	ldr	r2, [r4, r2]
  47cbd4:	e5813000 	str	r3, [r1]
  47cbd8:	e5823000 	str	r3, [r2]
  47cbdc:	e8bd81f0 	pop	{r4, r5, r6, r7, r8, pc}
  47cbe0:	00a08964 	.word	0x00a08964
  47cbe4:	00003be8 	.word	0x00003be8
  47cbe8:	00003274 	.word	0x00003274
  47cbec:	000007a4 	.word	0x000007a4
  47cbf0:	00002638 	.word	0x00002638

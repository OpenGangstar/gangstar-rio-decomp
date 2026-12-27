/* _ZN18SideMissionManager4initEv
 * SideMissionManager::init()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 18313
 * Address: 0x0047ca6c  Size: 0xc8
 * Instruction mode: ARM
 * Gameplay area: missions
 * Component: unassigned
 * Attribution evidence: symbol scope:SideMissionManager; source candidate from embedded path
 * Source file candidate: SideMissionManager.cpp
 * Section: .text
 * Alias symbol indices: 18313
 * Status: analysis listing
 */

0047ca6c <_ZN18SideMissionManager4initEv>:
  47ca6c:	e92d4070 	push	{r4, r5, r6, lr}
  47ca70:	e59f50a0 	ldr	r5, [pc, #160]	; 47cb18 <_ZN18SideMissionManager4initEv+0xac>
  47ca74:	e3a0201b 	mov	r2, #27	; 0x1b
  47ca78:	e3a03001 	mov	r3, #1	; 0x1
  47ca7c:	e08f5005 	add	r5, pc, r5
  47ca80:	e3a00038 	mov	r0, #56	; 0x38
  47ca84:	e1a01005 	mov	r1, r5
  47ca88:	e59f408c 	ldr	r4, [pc, #140]	; 47cb1c <_ZN18SideMissionManager4initEv+0xb0>
  47ca8c:	ebfc3e06 	bl	38c2ac <_Z11CustomAllocjPKcii>
  47ca90:	e08f4004 	add	r4, pc, r4
  47ca94:	e1a06000 	mov	r6, r0
  47ca98:	ebfff883 	bl	47acac <_ZN20AmbulanceSideMissionC1Ev>
  47ca9c:	e59f007c 	ldr	r0, [pc, #124]	; 47cb20 <_ZN18SideMissionManager4initEv+0xb4>
  47caa0:	e1a01005 	mov	r1, r5
  47caa4:	e3a0201c 	mov	r2, #28	; 0x1c
  47caa8:	e3a03001 	mov	r3, #1	; 0x1
  47caac:	e794c000 	ldr	ip, [r4, r0]
  47cab0:	e3a00038 	mov	r0, #56	; 0x38
  47cab4:	e58c6000 	str	r6, [ip]
  47cab8:	ebfc3dfb 	bl	38c2ac <_Z11CustomAllocjPKcii>
  47cabc:	e1a06000 	mov	r6, r0
  47cac0:	ebfff9ea 	bl	47b270 <_ZN19DeliverySideMissionC1Ev>
  47cac4:	e59fc058 	ldr	ip, [pc, #88]	; 47cb24 <_ZN18SideMissionManager4initEv+0xb8>
  47cac8:	e1a01005 	mov	r1, r5
  47cacc:	e3a0201d 	mov	r2, #29	; 0x1d
  47cad0:	e3a03001 	mov	r3, #1	; 0x1
  47cad4:	e3a0002c 	mov	r0, #44	; 0x2c
  47cad8:	e794c00c 	ldr	ip, [r4, ip]
  47cadc:	e58c6000 	str	r6, [ip]
  47cae0:	ebfc3df1 	bl	38c2ac <_Z11CustomAllocjPKcii>
  47cae4:	e1a05000 	mov	r5, r0
  47cae8:	eb0001e9 	bl	47d294 <_ZN15TaxiSideMissionC1Ev>
  47caec:	e59f2034 	ldr	r2, [pc, #52]	; 47cb28 <_ZN18SideMissionManager4initEv+0xbc>
  47caf0:	e3a03000 	mov	r3, #0	; 0x0
  47caf4:	e7940002 	ldr	r0, [r4, r2]
  47caf8:	e59f202c 	ldr	r2, [pc, #44]	; 47cb2c <_ZN18SideMissionManager4initEv+0xc0>
  47cafc:	e5805000 	str	r5, [r0]
  47cb00:	e7941002 	ldr	r1, [r4, r2]
  47cb04:	e59f2024 	ldr	r2, [pc, #36]	; 47cb30 <_ZN18SideMissionManager4initEv+0xc4>
  47cb08:	e5813000 	str	r3, [r1]
  47cb0c:	e7942002 	ldr	r2, [r4, r2]
  47cb10:	e5823000 	str	r3, [r2]
  47cb14:	e8bd8070 	pop	{r4, r5, r6, pc}
  47cb18:	008bbdb8 	.word	0x008bbdb8
  47cb1c:	00a08a14 	.word	0x00a08a14
  47cb20:	00003be8 	.word	0x00003be8
  47cb24:	00003274 	.word	0x00003274
  47cb28:	000007a4 	.word	0x000007a4
  47cb2c:	00002638 	.word	0x00002638
  47cb30:	0000318c 	.word	0x0000318c

/* _ZN9SpawnZoneD2Ev
 * SpawnZone::~SpawnZone()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 11677
 * Address: 0x004c2a14  Size: 0xc4
 * Instruction mode: ARM
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:SpawnZone
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 11677
 * Status: analysis listing
 */

004c2a14 <_ZN9SpawnZoneD2Ev>:
  4c2a14:	e92d4070 	push	{r4, r5, r6, lr}
  4c2a18:	e59f50a8 	ldr	r5, [pc, #168]	; 4c2ac8 <_ZN9SpawnZoneD2Ev+0xb4>
  4c2a1c:	e59f30a8 	ldr	r3, [pc, #168]	; 4c2acc <_ZN9SpawnZoneD2Ev+0xb8>
  4c2a20:	e1a04000 	mov	r4, r0
  4c2a24:	e08f5005 	add	r5, pc, r5
  4c2a28:	e59000c0 	ldr	r0, [r0, #192]
  4c2a2c:	e7953003 	ldr	r3, [r5, r3]
  4c2a30:	e3500000 	cmp	r0, #0	; 0x0
  4c2a34:	e2832e12 	add	r2, r3, #288	; 0x120
  4c2a38:	e2833008 	add	r3, r3, #8	; 0x8
  4c2a3c:	e5842004 	str	r2, [r4, #4]
  4c2a40:	e5843000 	str	r3, [r4]
  4c2a44:	0a000001 	beq	4c2a50 <_ZN9SpawnZoneD2Ev+0x3c>
  4c2a48:	e3a01000 	mov	r1, #0	; 0x0
  4c2a4c:	ebfb264b 	bl	38c380 <_Z10CustomFreePvi>
  4c2a50:	e59f3078 	ldr	r3, [pc, #120]	; 4c2ad0 <_ZN9SpawnZoneD2Ev+0xbc>
  4c2a54:	e59460bc 	ldr	r6, [r4, #188]
  4c2a58:	e7953003 	ldr	r3, [r5, r3]
  4c2a5c:	e246600c 	sub	r6, r6, #12	; 0xc
  4c2a60:	e1560003 	cmp	r6, r3
  4c2a64:	1a00000e 	bne	4c2aa4 <_ZN9SpawnZoneD2Ev+0x90>
  4c2a68:	e59400b0 	ldr	r0, [r4, #176]
  4c2a6c:	e3500000 	cmp	r0, #0	; 0x0
  4c2a70:	0a000001 	beq	4c2a7c <_ZN9SpawnZoneD2Ev+0x68>
  4c2a74:	e3a01000 	mov	r1, #0	; 0x0
  4c2a78:	ebfb2640 	bl	38c380 <_Z10CustomFreePvi>
  4c2a7c:	e59f3050 	ldr	r3, [pc, #80]	; 4c2ad4 <_ZN9SpawnZoneD2Ev+0xc0>
  4c2a80:	e1a00004 	mov	r0, r4
  4c2a84:	e7953003 	ldr	r3, [r5, r3]
  4c2a88:	e2832f47 	add	r2, r3, #284	; 0x11c
  4c2a8c:	e2833008 	add	r3, r3, #8	; 0x8
  4c2a90:	e5842004 	str	r2, [r4, #4]
  4c2a94:	e5843000 	str	r3, [r4]
  4c2a98:	ebfc1fb1 	bl	3ca964 <_ZN11LevelObjectD2Ev>
  4c2a9c:	e1a00004 	mov	r0, r4
  4c2aa0:	e8bd8070 	pop	{r4, r5, r6, pc}
  4c2aa4:	e2860008 	add	r0, r6, #8	; 0x8
  4c2aa8:	e3e01000 	mvn	r1, #0	; 0x0
  4c2aac:	eb1f050b 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  4c2ab0:	e3500000 	cmp	r0, #0	; 0x0
  4c2ab4:	caffffeb 	bgt	4c2a68 <_ZN9SpawnZoneD2Ev+0x54>
  4c2ab8:	e1a00006 	mov	r0, r6
  4c2abc:	e3a01000 	mov	r1, #0	; 0x0
  4c2ac0:	ebfb262e 	bl	38c380 <_Z10CustomFreePvi>
  4c2ac4:	eaffffe7 	b	4c2a68 <_ZN9SpawnZoneD2Ev+0x54>
  4c2ac8:	009c2a80 	.word	0x009c2a80
  4c2acc:	000049c4 	.word	0x000049c4
  4c2ad0:	000041b8 	.word	0x000041b8
  4c2ad4:	00003054 	.word	0x00003054

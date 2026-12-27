/* _ZN9SpawnZoneD1Ev
 * SpawnZone::~SpawnZone()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 19537
 * Address: 0x004c2ad8  Size: 0xc4
 * Instruction mode: ARM
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:SpawnZone
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 19537
 * Status: analysis listing
 */

004c2ad8 <_ZN9SpawnZoneD1Ev>:
  4c2ad8:	e92d4070 	push	{r4, r5, r6, lr}
  4c2adc:	e59f50a8 	ldr	r5, [pc, #168]	; 4c2b8c <_ZN9SpawnZoneD1Ev+0xb4>
  4c2ae0:	e59f30a8 	ldr	r3, [pc, #168]	; 4c2b90 <_ZN9SpawnZoneD1Ev+0xb8>
  4c2ae4:	e1a04000 	mov	r4, r0
  4c2ae8:	e08f5005 	add	r5, pc, r5
  4c2aec:	e59000c0 	ldr	r0, [r0, #192]
  4c2af0:	e7953003 	ldr	r3, [r5, r3]
  4c2af4:	e3500000 	cmp	r0, #0	; 0x0
  4c2af8:	e2832e12 	add	r2, r3, #288	; 0x120
  4c2afc:	e2833008 	add	r3, r3, #8	; 0x8
  4c2b00:	e5842004 	str	r2, [r4, #4]
  4c2b04:	e5843000 	str	r3, [r4]
  4c2b08:	0a000001 	beq	4c2b14 <_ZN9SpawnZoneD1Ev+0x3c>
  4c2b0c:	e3a01000 	mov	r1, #0	; 0x0
  4c2b10:	ebfb261a 	bl	38c380 <_Z10CustomFreePvi>
  4c2b14:	e59f3078 	ldr	r3, [pc, #120]	; 4c2b94 <_ZN9SpawnZoneD1Ev+0xbc>
  4c2b18:	e59460bc 	ldr	r6, [r4, #188]
  4c2b1c:	e7953003 	ldr	r3, [r5, r3]
  4c2b20:	e246600c 	sub	r6, r6, #12	; 0xc
  4c2b24:	e1560003 	cmp	r6, r3
  4c2b28:	1a00000e 	bne	4c2b68 <_ZN9SpawnZoneD1Ev+0x90>
  4c2b2c:	e59400b0 	ldr	r0, [r4, #176]
  4c2b30:	e3500000 	cmp	r0, #0	; 0x0
  4c2b34:	0a000001 	beq	4c2b40 <_ZN9SpawnZoneD1Ev+0x68>
  4c2b38:	e3a01000 	mov	r1, #0	; 0x0
  4c2b3c:	ebfb260f 	bl	38c380 <_Z10CustomFreePvi>
  4c2b40:	e59f3050 	ldr	r3, [pc, #80]	; 4c2b98 <_ZN9SpawnZoneD1Ev+0xc0>
  4c2b44:	e1a00004 	mov	r0, r4
  4c2b48:	e7953003 	ldr	r3, [r5, r3]
  4c2b4c:	e2832f47 	add	r2, r3, #284	; 0x11c
  4c2b50:	e2833008 	add	r3, r3, #8	; 0x8
  4c2b54:	e5842004 	str	r2, [r4, #4]
  4c2b58:	e5843000 	str	r3, [r4]
  4c2b5c:	ebfc1f80 	bl	3ca964 <_ZN11LevelObjectD2Ev>
  4c2b60:	e1a00004 	mov	r0, r4
  4c2b64:	e8bd8070 	pop	{r4, r5, r6, pc}
  4c2b68:	e2860008 	add	r0, r6, #8	; 0x8
  4c2b6c:	e3e01000 	mvn	r1, #0	; 0x0
  4c2b70:	eb1f04da 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  4c2b74:	e3500000 	cmp	r0, #0	; 0x0
  4c2b78:	caffffeb 	bgt	4c2b2c <_ZN9SpawnZoneD1Ev+0x54>
  4c2b7c:	e1a00006 	mov	r0, r6
  4c2b80:	e3a01000 	mov	r1, #0	; 0x0
  4c2b84:	ebfb25fd 	bl	38c380 <_Z10CustomFreePvi>
  4c2b88:	eaffffe7 	b	4c2b2c <_ZN9SpawnZoneD1Ev+0x54>
  4c2b8c:	009c29bc 	.word	0x009c29bc
  4c2b90:	000049c4 	.word	0x000049c4
  4c2b94:	000041b8 	.word	0x000041b8
  4c2b98:	00003054 	.word	0x00003054

/* _ZNK10SpawnPoint17getGameObjectTypeEv
 * SpawnPoint::getGameObjectType() const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 14035
 * Address: 0x004c1b04  Size: 0x98
 * Instruction mode: ARM
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:SpawnPoint; source candidate from embedded path
 * Source file candidate: SpawnPoint.cpp
 * Section: .text
 * Alias symbol indices: 14035
 * Status: analysis listing
 */

004c1b04 <_ZNK10SpawnPoint17getGameObjectTypeEv>:
  4c1b04:	e92d0030 	push	{r4, r5}
  4c1b08:	e5903050 	ldr	r3, [r0, #80]
  4c1b0c:	e1a02303 	lsl	r2, r3, #6
  4c1b10:	e0423183 	sub	r3, r2, r3, lsl #3
  4c1b14:	e59f2078 	ldr	r2, [pc, #120]	; 4c1b94 <_ZNK10SpawnPoint17getGameObjectTypeEv+0x90>
  4c1b18:	e79f2002 	ldr	r2, [pc, r2]
  4c1b1c:	e0823003 	add	r3, r2, r3
  4c1b20:	e59340b8 	ldr	r4, [r3, #184]
  4c1b24:	e593c0b4 	ldr	ip, [r3, #180]
  4c1b28:	e06c4004 	rsb	r4, ip, r4
  4c1b2c:	e1b04144 	asrs	r4, r4, #2
  4c1b30:	03a0002b 	moveq	r0, #43	; 0x2b
  4c1b34:	0a000014 	beq	4c1b8c <_ZNK10SpawnPoint17getGameObjectTypeEv+0x88>
  4c1b38:	e59c2000 	ldr	r2, [ip]
  4c1b3c:	e3a03000 	mov	r3, #0	; 0x0
  4c1b40:	e59f0050 	ldr	r0, [pc, #80]	; 4c1b98 <_ZNK10SpawnPoint17getGameObjectTypeEv+0x94>
  4c1b44:	e79f0000 	ldr	r0, [pc, r0]
  4c1b48:	e1a01302 	lsl	r1, r2, #6
  4c1b4c:	e5905010 	ldr	r5, [r0, #16]
  4c1b50:	e0412182 	sub	r2, r1, r2, lsl #3
  4c1b54:	e0852002 	add	r2, r5, r2
  4c1b58:	e5920010 	ldr	r0, [r2, #16]
  4c1b5c:	ea000007 	b	4c1b80 <_ZNK10SpawnPoint17getGameObjectTypeEv+0x7c>
  4c1b60:	e79c2103 	ldr	r2, [ip, r3, lsl #2]
  4c1b64:	e1a01302 	lsl	r1, r2, #6
  4c1b68:	e0412182 	sub	r2, r1, r2, lsl #3
  4c1b6c:	e0852002 	add	r2, r5, r2
  4c1b70:	e5922010 	ldr	r2, [r2, #16]
  4c1b74:	e1500002 	cmp	r0, r2
  4c1b78:	1350002b 	cmpne	r0, #43	; 0x2b
  4c1b7c:	01a00002 	moveq	r0, r2
  4c1b80:	e2833001 	add	r3, r3, #1	; 0x1
  4c1b84:	e1530004 	cmp	r3, r4
  4c1b88:	1afffff4 	bne	4c1b60 <_ZNK10SpawnPoint17getGameObjectTypeEv+0x5c>
  4c1b8c:	e8bd0030 	pop	{r4, r5}
  4c1b90:	e12fff1e 	bx	lr
  4c1b94:	009c6380 	.word	0x009c6380
  4c1b98:	009c6f60 	.word	0x009c6f60

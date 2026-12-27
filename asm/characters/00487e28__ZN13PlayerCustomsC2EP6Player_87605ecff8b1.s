/* _ZN13PlayerCustomsC2EP6Player
 * PlayerCustoms::PlayerCustoms(Player*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 7660
 * Address: 0x00487e28  Size: 0x12c
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:PlayerCustoms
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 7660
 * Status: analysis listing
 */

00487e28 <_ZN13PlayerCustomsC2EP6Player>:
  487e28:	e92d4070 	push	{r4, r5, r6, lr}
  487e2c:	e1a04000 	mov	r4, r0
  487e30:	e3a05000 	mov	r5, #0	; 0x0
  487e34:	e3a00010 	mov	r0, #16	; 0x10
  487e38:	e5845000 	str	r5, [r4]
  487e3c:	e1a06001 	mov	r6, r1
  487e40:	e5845004 	str	r5, [r4, #4]
  487e44:	e5845008 	str	r5, [r4, #8]
  487e48:	e584500c 	str	r5, [r4, #12]
  487e4c:	ebfc1145 	bl	38c368 <_Z11CustomAllocj>
  487e50:	e1500005 	cmp	r0, r5
  487e54:	e2803010 	add	r3, r0, #16	; 0x10
  487e58:	e5840004 	str	r0, [r4, #4]
  487e5c:	e5840008 	str	r0, [r4, #8]
  487e60:	e584300c 	str	r3, [r4, #12]
  487e64:	0a00002b 	beq	487f18 <_ZN13PlayerCustomsC2EP6Player+0xf0>
  487e68:	e4805004 	str	r5, [r0], #4
  487e6c:	e1500005 	cmp	r0, r5
  487e70:	0a00002f 	beq	487f34 <_ZN13PlayerCustomsC2EP6Player+0x10c>
  487e74:	e3a03000 	mov	r3, #0	; 0x0
  487e78:	e4803004 	str	r3, [r0], #4
  487e7c:	e1500003 	cmp	r0, r3
  487e80:	0a000029 	beq	487f2c <_ZN13PlayerCustomsC2EP6Player+0x104>
  487e84:	e3a03000 	mov	r3, #0	; 0x0
  487e88:	e4803004 	str	r3, [r0], #4
  487e8c:	e1500003 	cmp	r0, r3
  487e90:	0a000001 	beq	487e9c <_ZN13PlayerCustomsC2EP6Player+0x74>
  487e94:	e3a03000 	mov	r3, #0	; 0x0
  487e98:	e5803000 	str	r3, [r0]
  487e9c:	e594200c 	ldr	r2, [r4, #12]
  487ea0:	e3073aec 	movw	r3, #31468	; 0x7aec
  487ea4:	e3403001 	movt	r3, #1	; 0x1
  487ea8:	e3560000 	cmp	r6, #0	; 0x0
  487eac:	e5842008 	str	r2, [r4, #8]
  487eb0:	e59f2094 	ldr	r2, [pc, #148]	; 487f4c <_ZN13PlayerCustomsC2EP6Player+0x124>
  487eb4:	e79f2002 	ldr	r2, [pc, r2]
  487eb8:	e5922000 	ldr	r2, [r2]
  487ebc:	e7923003 	ldr	r3, [r2, r3]
  487ec0:	e5843030 	str	r3, [r4, #48]
  487ec4:	0a00001c 	beq	487f3c <_ZN13PlayerCustomsC2EP6Player+0x114>
  487ec8:	e5942004 	ldr	r2, [r4, #4]
  487ecc:	e3a03000 	mov	r3, #0	; 0x0
  487ed0:	e5846034 	str	r6, [r4, #52]
  487ed4:	e1a00004 	mov	r0, r4
  487ed8:	e5843010 	str	r3, [r4, #16]
  487edc:	e5843020 	str	r3, [r4, #32]
  487ee0:	e5843014 	str	r3, [r4, #20]
  487ee4:	e5843024 	str	r3, [r4, #36]
  487ee8:	e5843018 	str	r3, [r4, #24]
  487eec:	e5843028 	str	r3, [r4, #40]
  487ef0:	e584301c 	str	r3, [r4, #28]
  487ef4:	e584302c 	str	r3, [r4, #44]
  487ef8:	e5823000 	str	r3, [r2]
  487efc:	e5942004 	ldr	r2, [r4, #4]
  487f00:	e5823004 	str	r3, [r2, #4]
  487f04:	e5942004 	ldr	r2, [r4, #4]
  487f08:	e5823008 	str	r3, [r2, #8]
  487f0c:	e5942004 	ldr	r2, [r4, #4]
  487f10:	e582300c 	str	r3, [r2, #12]
  487f14:	e8bd8070 	pop	{r4, r5, r6, pc}
  487f18:	e3a00004 	mov	r0, #4	; 0x4
  487f1c:	e3a03000 	mov	r3, #0	; 0x0
  487f20:	e4803004 	str	r3, [r0], #4
  487f24:	e1500003 	cmp	r0, r3
  487f28:	1affffd5 	bne	487e84 <_ZN13PlayerCustomsC2EP6Player+0x5c>
  487f2c:	e3a00004 	mov	r0, #4	; 0x4
  487f30:	eaffffd7 	b	487e94 <_ZN13PlayerCustomsC2EP6Player+0x6c>
  487f34:	e3a00004 	mov	r0, #4	; 0x4
  487f38:	eaffffd1 	b	487e84 <_ZN13PlayerCustomsC2EP6Player+0x5c>
  487f3c:	e59f300c 	ldr	r3, [pc, #12]	; 487f50 <_ZN13PlayerCustomsC2EP6Player+0x128>
  487f40:	e79f3003 	ldr	r3, [pc, r3]
  487f44:	e5936000 	ldr	r6, [r3]
  487f48:	eaffffde 	b	487ec8 <_ZN13PlayerCustomsC2EP6Player+0xa0>
  487f4c:	00a01dd0 	.word	0x00a01dd0
  487f50:	00a00cac 	.word	0x00a00cac

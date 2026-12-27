/* _ZN9Character16aiSetDestinationEP11LevelObject
 * Character::aiSetDestination(LevelObject*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 19567
 * Address: 0x00575a50  Size: 0x144
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Character; source candidate from embedded path
 * Source file candidate: Character.cpp
 * Section: .text
 * Alias symbol indices: 19567
 * Status: analysis listing
 */

00575a50 <_ZN9Character16aiSetDestinationEP11LevelObject>:
  575a50:	e92d47f0 	push	{r4, r5, r6, r7, r8, r9, sl, lr}
  575a54:	e1a04001 	mov	r4, r1
  575a58:	e3a01000 	mov	r1, #0	; 0x0
  575a5c:	e1a05000 	mov	r5, r0
  575a60:	eb0078c9 	bl	593d8c <_ZN9Character14hasDestinationEb>
  575a64:	e3540000 	cmp	r4, #0	; 0x0
  575a68:	0a000010 	beq	575ab0 <_ZN9Character16aiSetDestinationEP11LevelObject+0x60>
  575a6c:	e594304c 	ldr	r3, [r4, #76]
  575a70:	e5d32020 	ldrb	r2, [r3, #32]
  575a74:	e3520000 	cmp	r2, #0	; 0x0
  575a78:	1a000010 	bne	575ac0 <_ZN9Character16aiSetDestinationEP11LevelObject+0x70>
  575a7c:	e1c381d8 	ldrd	r8, [r3, #24]
  575a80:	e3a06002 	mov	r6, #2	; 0x2
  575a84:	e3a07000 	mov	r7, #0	; 0x0
  575a88:	e0080006 	and	r0, r8, r6
  575a8c:	e0091007 	and	r1, r9, r7
  575a90:	e190c001 	orrs	ip, r0, r1
  575a94:	1a000009 	bne	575ac0 <_ZN9Character16aiSetDestinationEP11LevelObject+0x70>
  575a98:	e1a00005 	mov	r0, r5
  575a9c:	ebffaab5 	bl	560578 <_ZNK9Character9isDrivingEv>
  575aa0:	e3500000 	cmp	r0, #0	; 0x0
  575aa4:	13a03f7d 	movne	r3, #500	; 0x1f4
  575aa8:	03a0300f 	moveq	r3, #15	; 0xf
  575aac:	e5853868 	str	r3, [r5, #2152]
  575ab0:	e5854838 	str	r4, [r5, #2104]
  575ab4:	e1a00005 	mov	r0, r5
  575ab8:	e8bd47f0 	pop	{r4, r5, r6, r7, r8, r9, sl, lr}
  575abc:	ea000034 	b	575b94 <_ZN9Character31setDestinationFromAIDestinationEv>
  575ac0:	e5941024 	ldr	r1, [r4, #36]
  575ac4:	e3510000 	cmp	r1, #0	; 0x0
  575ac8:	0afffff8 	beq	575ab0 <_ZN9Character16aiSetDestinationEP11LevelObject+0x60>
  575acc:	e1c381d8 	ldrd	r8, [r3, #24]
  575ad0:	e3a06002 	mov	r6, #2	; 0x2
  575ad4:	e3a07000 	mov	r7, #0	; 0x0
  575ad8:	e0080006 	and	r0, r8, r6
  575adc:	e0091007 	and	r1, r9, r7
  575ae0:	e1903001 	orrs	r3, r0, r1
  575ae4:	0a000019 	beq	575b50 <_ZN9Character16aiSetDestinationEP11LevelObject+0x100>
  575ae8:	e5943884 	ldr	r3, [r4, #2180]
  575aec:	e3530000 	cmp	r3, #0	; 0x0
  575af0:	0a000007 	beq	575b14 <_ZN9Character16aiSetDestinationEP11LevelObject+0xc4>
  575af4:	e30038b8 	movw	r3, #2232	; 0x8b8
  575af8:	e3a00c01 	mov	r0, #256	; 0x100
  575afc:	e3a01000 	mov	r1, #0	; 0x0
  575b00:	e18460d3 	ldrd	r6, [r4, r3]
  575b04:	e0062000 	and	r2, r6, r0
  575b08:	e0073001 	and	r3, r7, r1
  575b0c:	e3520c01 	cmp	r2, #256	; 0x100
  575b10:	0a000002 	beq	575b20 <_ZN9Character16aiSetDestinationEP11LevelObject+0xd0>
  575b14:	e3a03055 	mov	r3, #85	; 0x55
  575b18:	e5853868 	str	r3, [r5, #2152]
  575b1c:	eaffffe3 	b	575ab0 <_ZN9Character16aiSetDestinationEP11LevelObject+0x60>
  575b20:	e3530000 	cmp	r3, #0	; 0x0
  575b24:	1afffffa 	bne	575b14 <_ZN9Character16aiSetDestinationEP11LevelObject+0xc4>
  575b28:	e5943000 	ldr	r3, [r4]
  575b2c:	e1a00004 	mov	r0, r4
  575b30:	e1a0e00f 	mov	lr, pc
  575b34:	e593f140 	ldr	pc, [r3, #320]
  575b38:	e59f3050 	ldr	r3, [pc, #80]	; 575b90 <_ZN9Character16aiSetDestinationEP11LevelObject+0x140>
  575b3c:	e79f3003 	ldr	r3, [pc, r3]
  575b40:	e5933000 	ldr	r3, [r3]
  575b44:	e5853868 	str	r3, [r5, #2152]
  575b48:	e1a04000 	mov	r4, r0
  575b4c:	eaffffd7 	b	575ab0 <_ZN9Character16aiSetDestinationEP11LevelObject+0x60>
  575b50:	e3520000 	cmp	r2, #0	; 0x0
  575b54:	0affffcf 	beq	575a98 <_ZN9Character16aiSetDestinationEP11LevelObject+0x48>
  575b58:	e5953838 	ldr	r3, [r5, #2104]
  575b5c:	e1530004 	cmp	r3, r4
  575b60:	0a000003 	beq	575b74 <_ZN9Character16aiSetDestinationEP11LevelObject+0x124>
  575b64:	e595383c 	ldr	r3, [r5, #2108]
  575b68:	e1530004 	cmp	r3, r4
  575b6c:	13e03000 	mvnne	r3, #0	; 0x0
  575b70:	15853704 	strne	r3, [r5, #1796]
  575b74:	e284ce7f 	add	ip, r4, #2032	; 0x7f0
  575b78:	e28cc004 	add	ip, ip, #4	; 0x4
  575b7c:	eddc7a00 	flds	s15, [ip]
  575b80:	eefd7ae7 	ftosizs	s15, s15
  575b84:	ee173a90 	fmrs	r3, s15
  575b88:	e5853868 	str	r3, [r5, #2152]
  575b8c:	eaffffc7 	b	575ab0 <_ZN9Character16aiSetDestinationEP11LevelObject+0x60>
  575b90:	00910fac 	.word	0x00910fac

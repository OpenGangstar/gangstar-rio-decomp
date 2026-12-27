/* _ZN9GS3DStuff9FindAMeshEPN6glitch5scene10ISceneNodeE
 * GS3DStuff::FindAMesh(glitch::scene::ISceneNode*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 13035
 * Address: 0x003a9b10  Size: 0x1a4
 * Instruction mode: ARM
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:GS3DStuff; source candidate from embedded path
 * Source file candidate: GS3DStuff.cpp
 * Section: .text
 * Alias symbol indices: 13035
 * Status: analysis listing
 */

003a9b10 <_ZN9GS3DStuff9FindAMeshEPN6glitch5scene10ISceneNodeE>:
  3a9b10:	e92d47f0 	push	{r4, r5, r6, r7, r8, r9, sl, lr}
  3a9b14:	e1a05000 	mov	r5, r0
  3a9b18:	e24dd008 	sub	sp, sp, #8	; 0x8
  3a9b1c:	e3a01000 	mov	r1, #0	; 0x0
  3a9b20:	eb0bbc76 	bl	698d00 <_ZN6glitch5scene10ISceneNode22updateAbsolutePositionEb>
  3a9b24:	e5953000 	ldr	r3, [r5]
  3a9b28:	e1a00005 	mov	r0, r5
  3a9b2c:	e1a0e00f 	mov	lr, pc
  3a9b30:	e593f0c4 	ldr	pc, [r3, #196]
  3a9b34:	e3062164 	movw	r2, #24932	; 0x6164
  3a9b38:	e3063164 	movw	r3, #24932	; 0x6164
  3a9b3c:	e3472365 	movt	r2, #29541	; 0x7365
  3a9b40:	e3463d65 	movt	r3, #28005	; 0x6d65
  3a9b44:	e1500003 	cmp	r0, r3
  3a9b48:	11500002 	cmpne	r0, r2
  3a9b4c:	1a000020 	bne	3a9bd4 <_ZN9GS3DStuff9FindAMeshEPN6glitch5scene10ISceneNodeE+0xc4>
  3a9b50:	e5953000 	ldr	r3, [r5]
  3a9b54:	e1a00005 	mov	r0, r5
  3a9b58:	e1a0e00f 	mov	lr, pc
  3a9b5c:	e593f068 	ldr	pc, [r3, #104]
  3a9b60:	e59f1134 	ldr	r1, [pc, #308]	; 3a9c9c <_ZN9GS3DStuff9FindAMeshEPN6glitch5scene10ISceneNodeE+0x18c>
  3a9b64:	e08f1001 	add	r1, pc, r1
  3a9b68:	ebff1de3 	bl	3712fc <_ZN3glf11GlobalsBaseD1Ev-0x24c>
  3a9b6c:	e3500000 	cmp	r0, #0	; 0x0
  3a9b70:	0a000022 	beq	3a9c00 <_ZN9GS3DStuff9FindAMeshEPN6glitch5scene10ISceneNodeE+0xf0>
  3a9b74:	e1a08005 	mov	r8, r5
  3a9b78:	e59fa120 	ldr	sl, [pc, #288]	; 3a9ca0 <_ZN9GS3DStuff9FindAMeshEPN6glitch5scene10ISceneNodeE+0x190>
  3a9b7c:	e1a0600d 	mov	r6, sp
  3a9b80:	e5b840dc 	ldr	r4, [r8, #220]!
  3a9b84:	e08fa00a 	add	sl, pc, sl
  3a9b88:	e1580004 	cmp	r8, r4
  3a9b8c:	e2440004 	sub	r0, r4, #4	; 0x4
  3a9b90:	0a000014 	beq	3a9be8 <_ZN9GS3DStuff9FindAMeshEPN6glitch5scene10ISceneNodeE+0xd8>
  3a9b94:	e3540000 	cmp	r4, #0	; 0x0
  3a9b98:	01a00004 	moveq	r0, r4
  3a9b9c:	ebffffdb 	bl	3a9b10 <_ZN9GS3DStuff9FindAMeshEPN6glitch5scene10ISceneNodeE>
  3a9ba0:	e1a01005 	mov	r1, r5
  3a9ba4:	e1a0200a 	mov	r2, sl
  3a9ba8:	e2507000 	subs	r7, r0, #0	; 0x0
  3a9bac:	e1a0000d 	mov	r0, sp
  3a9bb0:	0a000005 	beq	3a9bcc <_ZN9GS3DStuff9FindAMeshEPN6glitch5scene10ISceneNodeE+0xbc>
  3a9bb4:	eb0bbb81 	bl	6989c0 <_ZN6glitch5scene10ISceneNode19getSceneNodeFromUIDEPKc>
  3a9bb8:	e59d9000 	ldr	r9, [sp]
  3a9bbc:	e1a0000d 	mov	r0, sp
  3a9bc0:	eb012c3e 	bl	3f4cc0 <_ZN5boost13intrusive_ptrIN6glitch5scene10ISceneNodeEED1Ev>
  3a9bc4:	e1570009 	cmp	r7, r9
  3a9bc8:	1a00000a 	bne	3a9bf8 <_ZN9GS3DStuff9FindAMeshEPN6glitch5scene10ISceneNodeE+0xe8>
  3a9bcc:	e5944000 	ldr	r4, [r4]
  3a9bd0:	eaffffec 	b	3a9b88 <_ZN9GS3DStuff9FindAMeshEPN6glitch5scene10ISceneNodeE+0x78>
  3a9bd4:	e3063164 	movw	r3, #24932	; 0x6164
  3a9bd8:	e3443d65 	movt	r3, #19813	; 0x4d65
  3a9bdc:	e1500003 	cmp	r0, r3
  3a9be0:	1affffe3 	bne	3a9b74 <_ZN9GS3DStuff9FindAMeshEPN6glitch5scene10ISceneNodeE+0x64>
  3a9be4:	eaffffd9 	b	3a9b50 <_ZN9GS3DStuff9FindAMeshEPN6glitch5scene10ISceneNodeE+0x40>
  3a9be8:	e3a05000 	mov	r5, #0	; 0x0
  3a9bec:	e1a00005 	mov	r0, r5
  3a9bf0:	e28dd008 	add	sp, sp, #8	; 0x8
  3a9bf4:	e8bd87f0 	pop	{r4, r5, r6, r7, r8, r9, sl, pc}
  3a9bf8:	e1a05007 	mov	r5, r7
  3a9bfc:	eafffffa 	b	3a9bec <_ZN9GS3DStuff9FindAMeshEPN6glitch5scene10ISceneNodeE+0xdc>
  3a9c00:	e5953000 	ldr	r3, [r5]
  3a9c04:	e1a00005 	mov	r0, r5
  3a9c08:	e1a0e00f 	mov	lr, pc
  3a9c0c:	e593f068 	ldr	pc, [r3, #104]
  3a9c10:	e59f108c 	ldr	r1, [pc, #140]	; 3a9ca4 <_ZN9GS3DStuff9FindAMeshEPN6glitch5scene10ISceneNodeE+0x194>
  3a9c14:	e08f1001 	add	r1, pc, r1
  3a9c18:	ebff1db7 	bl	3712fc <_ZN3glf11GlobalsBaseD1Ev-0x24c>
  3a9c1c:	e3500000 	cmp	r0, #0	; 0x0
  3a9c20:	1affffd3 	bne	3a9b74 <_ZN9GS3DStuff9FindAMeshEPN6glitch5scene10ISceneNodeE+0x64>
  3a9c24:	e5953000 	ldr	r3, [r5]
  3a9c28:	e1a00005 	mov	r0, r5
  3a9c2c:	e1a0e00f 	mov	lr, pc
  3a9c30:	e593f068 	ldr	pc, [r3, #104]
  3a9c34:	e59f106c 	ldr	r1, [pc, #108]	; 3a9ca8 <_ZN9GS3DStuff9FindAMeshEPN6glitch5scene10ISceneNodeE+0x198>
  3a9c38:	e08f1001 	add	r1, pc, r1
  3a9c3c:	ebff1dae 	bl	3712fc <_ZN3glf11GlobalsBaseD1Ev-0x24c>
  3a9c40:	e3500000 	cmp	r0, #0	; 0x0
  3a9c44:	1affffca 	bne	3a9b74 <_ZN9GS3DStuff9FindAMeshEPN6glitch5scene10ISceneNodeE+0x64>
  3a9c48:	e5953000 	ldr	r3, [r5]
  3a9c4c:	e1a00005 	mov	r0, r5
  3a9c50:	e1a0e00f 	mov	lr, pc
  3a9c54:	e593f068 	ldr	pc, [r3, #104]
  3a9c58:	e59f104c 	ldr	r1, [pc, #76]	; 3a9cac <_ZN9GS3DStuff9FindAMeshEPN6glitch5scene10ISceneNodeE+0x19c>
  3a9c5c:	e08f1001 	add	r1, pc, r1
  3a9c60:	ebff1da5 	bl	3712fc <_ZN3glf11GlobalsBaseD1Ev-0x24c>
  3a9c64:	e3500000 	cmp	r0, #0	; 0x0
  3a9c68:	1affffc1 	bne	3a9b74 <_ZN9GS3DStuff9FindAMeshEPN6glitch5scene10ISceneNodeE+0x64>
  3a9c6c:	e59f203c 	ldr	r2, [pc, #60]	; 3a9cb0 <_ZN9GS3DStuff9FindAMeshEPN6glitch5scene10ISceneNodeE+0x1a0>
  3a9c70:	e28d4004 	add	r4, sp, #4	; 0x4
  3a9c74:	e1a00004 	mov	r0, r4
  3a9c78:	e1a01005 	mov	r1, r5
  3a9c7c:	e08f2002 	add	r2, pc, r2
  3a9c80:	eb0bbb4e 	bl	6989c0 <_ZN6glitch5scene10ISceneNode19getSceneNodeFromUIDEPKc>
  3a9c84:	e59d6004 	ldr	r6, [sp, #4]
  3a9c88:	e1a00004 	mov	r0, r4
  3a9c8c:	eb012c0b 	bl	3f4cc0 <_ZN5boost13intrusive_ptrIN6glitch5scene10ISceneNodeEED1Ev>
  3a9c90:	e3560000 	cmp	r6, #0	; 0x0
  3a9c94:	0affffd4 	beq	3a9bec <_ZN9GS3DStuff9FindAMeshEPN6glitch5scene10ISceneNodeE+0xdc>
  3a9c98:	eaffffb5 	b	3a9b74 <_ZN9GS3DStuff9FindAMeshEPN6glitch5scene10ISceneNodeE+0x64>
  3a9c9c:	00982eb8 	.word	0x00982eb8
  3a9ca0:	00982ea8 	.word	0x00982ea8
  3a9ca4:	009911b4 	.word	0x009911b4
  3a9ca8:	009bce78 	.word	0x009bce78
  3a9cac:	00982dc8 	.word	0x00982dc8
  3a9cb0:	00982db0 	.word	0x00982db0

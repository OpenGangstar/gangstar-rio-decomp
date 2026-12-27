/* _ZN16PhysicAttributes10CleanWorldEv
 * PhysicAttributes::CleanWorld()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 13769
 * Address: 0x003e0ebc  Size: 0xe8
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:PhysicAttributes; source candidate from embedded path
 * Source file candidate: PhysicAttributes.cpp
 * Section: .text
 * Alias symbol indices: 13769
 * Status: analysis listing
 */

003e0ebc <_ZN16PhysicAttributes10CleanWorldEv>:
  3e0ebc:	e92d41f0 	push	{r4, r5, r6, r7, r8, lr}
  3e0ec0:	e59f50c8 	ldr	r5, [pc, #200]	; 3e0f90 <_ZN16PhysicAttributes10CleanWorldEv+0xd4>
  3e0ec4:	e59f60c8 	ldr	r6, [pc, #200]	; 3e0f94 <_ZN16PhysicAttributes10CleanWorldEv+0xd8>
  3e0ec8:	e08f5005 	add	r5, pc, r5
  3e0ecc:	e7953006 	ldr	r3, [r5, r6]
  3e0ed0:	e5937000 	ldr	r7, [r3]
  3e0ed4:	e3570000 	cmp	r7, #0	; 0x0
  3e0ed8:	0a00001d 	beq	3e0f54 <_ZN16PhysicAttributes10CleanWorldEv+0x98>
  3e0edc:	e59f30b4 	ldr	r3, [pc, #180]	; 3e0f98 <_ZN16PhysicAttributes10CleanWorldEv+0xdc>
  3e0ee0:	e7953003 	ldr	r3, [r5, r3]
  3e0ee4:	e5933000 	ldr	r3, [r3]
  3e0ee8:	e3530000 	cmp	r3, #0	; 0x0
  3e0eec:	0a000011 	beq	3e0f38 <_ZN16PhysicAttributes10CleanWorldEv+0x7c>
  3e0ef0:	e3093228 	movw	r3, #37416	; 0x9228
  3e0ef4:	e3403001 	movt	r3, #1	; 0x1
  3e0ef8:	e7971003 	ldr	r1, [r7, r3]
  3e0efc:	e3510000 	cmp	r1, #0	; 0x0
  3e0f00:	1a000002 	bne	3e0f10 <_ZN16PhysicAttributes10CleanWorldEv+0x54>
  3e0f04:	ea00000b 	b	3e0f38 <_ZN16PhysicAttributes10CleanWorldEv+0x7c>
  3e0f08:	e7953006 	ldr	r3, [r5, r6]
  3e0f0c:	e5937000 	ldr	r7, [r3]
  3e0f10:	e5914074 	ldr	r4, [r1, #116]
  3e0f14:	e1a00007 	mov	r0, r7
  3e0f18:	eb162b9c 	bl	96bd90 <_ZN7b2World11DestroyBodyEP6b2Body>
  3e0f1c:	e3540000 	cmp	r4, #0	; 0x0
  3e0f20:	e1a01004 	mov	r1, r4
  3e0f24:	1afffff7 	bne	3e0f08 <_ZN16PhysicAttributes10CleanWorldEv+0x4c>
  3e0f28:	e7953006 	ldr	r3, [r5, r6]
  3e0f2c:	e5937000 	ldr	r7, [r3]
  3e0f30:	e3570000 	cmp	r7, #0	; 0x0
  3e0f34:	0a000006 	beq	3e0f54 <_ZN16PhysicAttributes10CleanWorldEv+0x98>
  3e0f38:	e1a00007 	mov	r0, r7
  3e0f3c:	eb162b44 	bl	96bc54 <_ZN7b2WorldD1Ev>
  3e0f40:	e1a00007 	mov	r0, r7
  3e0f44:	ebfeadc6 	bl	38c664 <_ZdlPv>
  3e0f48:	e7953006 	ldr	r3, [r5, r6]
  3e0f4c:	e3a02000 	mov	r2, #0	; 0x0
  3e0f50:	e5832000 	str	r2, [r3]
  3e0f54:	e59f3040 	ldr	r3, [pc, #64]	; 3e0f9c <_ZN16PhysicAttributes10CleanWorldEv+0xe0>
  3e0f58:	e3a01000 	mov	r1, #0	; 0x0
  3e0f5c:	e3a02064 	mov	r2, #100	; 0x64
  3e0f60:	e1a04001 	mov	r4, r1
  3e0f64:	e3a06f5b 	mov	r6, #364	; 0x16c
  3e0f68:	e7950003 	ldr	r0, [r5, r3]
  3e0f6c:	ebfe3eff 	bl	370b70 <_ZN3glf11GlobalsBaseD1Ev-0x9d8>
  3e0f70:	e59f3028 	ldr	r3, [pc, #40]	; 3e0fa0 <_ZN16PhysicAttributes10CleanWorldEv+0xe4>
  3e0f74:	e7955003 	ldr	r5, [r5, r3]
  3e0f78:	e0205496 	mla	r0, r6, r4, r5
  3e0f7c:	e2844001 	add	r4, r4, #1	; 0x1
  3e0f80:	ebffbcd2 	bl	3d02d0 <_ZN16DestructibleInfo6DeinitEv>
  3e0f84:	e354000a 	cmp	r4, #10	; 0xa
  3e0f88:	1afffffa 	bne	3e0f78 <_ZN16PhysicAttributes10CleanWorldEv+0xbc>
  3e0f8c:	e8bd81f0 	pop	{r4, r5, r6, r7, r8, pc}
  3e0f90:	00aa45dc 	.word	0x00aa45dc
  3e0f94:	0000192c 	.word	0x0000192c
  3e0f98:	0000266c 	.word	0x0000266c
  3e0f9c:	00002e80 	.word	0x00002e80
  3e0fa0:	00001134 	.word	0x00001134

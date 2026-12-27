/* _ZN6CameraD1Ev
 * Camera::~Camera()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 11438
 * Address: 0x00500f68  Size: 0x88
 * Instruction mode: ARM
 * Gameplay area: core
 * Component: unassigned
 * Attribution evidence: symbol scope:Camera; source candidate from embedded path
 * Source file candidate: Camera.cpp
 * Section: .text
 * Alias symbol indices: 11438
 * Status: analysis listing
 */

00500f68 <_ZN6CameraD1Ev>:
  500f68:	e92d4070 	push	{r4, r5, r6, lr}
  500f6c:	e59f4070 	ldr	r4, [pc, #112]	; 500fe4 <_ZN6CameraD1Ev+0x7c>
  500f70:	e59f3070 	ldr	r3, [pc, #112]	; 500fe8 <_ZN6CameraD1Ev+0x80>
  500f74:	e1a05000 	mov	r5, r0
  500f78:	e08f4004 	add	r4, pc, r4
  500f7c:	e590103c 	ldr	r1, [r0, #60]
  500f80:	e7943003 	ldr	r3, [r4, r3]
  500f84:	e3510000 	cmp	r1, #0	; 0x0
  500f88:	e2833008 	add	r3, r3, #8	; 0x8
  500f8c:	e5803000 	str	r3, [r0]
  500f90:	0a000003 	beq	500fa4 <_ZN6CameraD1Ev+0x3c>
  500f94:	e59f3050 	ldr	r3, [pc, #80]	; 500fec <_ZN6CameraD1Ev+0x84>
  500f98:	e7943003 	ldr	r3, [r4, r3]
  500f9c:	e5930000 	ldr	r0, [r3]
  500fa0:	eb11ac2c 	bl	96c058 <_ZN7b2World12DestroyJointEP7b2Joint>
  500fa4:	e5951038 	ldr	r1, [r5, #56]
  500fa8:	e3510000 	cmp	r1, #0	; 0x0
  500fac:	0a000003 	beq	500fc0 <_ZN6CameraD1Ev+0x58>
  500fb0:	e59f3034 	ldr	r3, [pc, #52]	; 500fec <_ZN6CameraD1Ev+0x84>
  500fb4:	e7943003 	ldr	r3, [r4, r3]
  500fb8:	e5930000 	ldr	r0, [r3]
  500fbc:	eb11ab73 	bl	96bd90 <_ZN7b2World11DestroyBodyEP6b2Body>
  500fc0:	e5954044 	ldr	r4, [r5, #68]
  500fc4:	e3540000 	cmp	r4, #0	; 0x0
  500fc8:	0a000003 	beq	500fdc <_ZN6CameraD1Ev+0x74>
  500fcc:	e1a00004 	mov	r0, r4
  500fd0:	ebfb57a1 	bl	3d6e5c <_ZN16PhysicAttributesD1Ev>
  500fd4:	e1a00004 	mov	r0, r4
  500fd8:	ebfa2da1 	bl	38c664 <_ZdlPv>
  500fdc:	e1a00005 	mov	r0, r5
  500fe0:	e8bd8070 	pop	{r4, r5, r6, pc}
  500fe4:	0098452c 	.word	0x0098452c
  500fe8:	00004a4c 	.word	0x00004a4c
  500fec:	0000192c 	.word	0x0000192c

/* _ZN6CameraD2Ev
 * Camera::~Camera()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 9761
 * Address: 0x00500ee0  Size: 0x88
 * Instruction mode: ARM
 * Gameplay area: core
 * Component: unassigned
 * Attribution evidence: symbol scope:Camera; source candidate from embedded path
 * Source file candidate: Camera.cpp
 * Section: .text
 * Alias symbol indices: 9761
 * Status: analysis listing
 */

00500ee0 <_ZN6CameraD2Ev>:
  500ee0:	e92d4070 	push	{r4, r5, r6, lr}
  500ee4:	e59f4070 	ldr	r4, [pc, #112]	; 500f5c <_ZN6CameraD2Ev+0x7c>
  500ee8:	e59f3070 	ldr	r3, [pc, #112]	; 500f60 <_ZN6CameraD2Ev+0x80>
  500eec:	e1a05000 	mov	r5, r0
  500ef0:	e08f4004 	add	r4, pc, r4
  500ef4:	e590103c 	ldr	r1, [r0, #60]
  500ef8:	e7943003 	ldr	r3, [r4, r3]
  500efc:	e3510000 	cmp	r1, #0	; 0x0
  500f00:	e2833008 	add	r3, r3, #8	; 0x8
  500f04:	e5803000 	str	r3, [r0]
  500f08:	0a000003 	beq	500f1c <_ZN6CameraD2Ev+0x3c>
  500f0c:	e59f3050 	ldr	r3, [pc, #80]	; 500f64 <_ZN6CameraD2Ev+0x84>
  500f10:	e7943003 	ldr	r3, [r4, r3]
  500f14:	e5930000 	ldr	r0, [r3]
  500f18:	eb11ac4e 	bl	96c058 <_ZN7b2World12DestroyJointEP7b2Joint>
  500f1c:	e5951038 	ldr	r1, [r5, #56]
  500f20:	e3510000 	cmp	r1, #0	; 0x0
  500f24:	0a000003 	beq	500f38 <_ZN6CameraD2Ev+0x58>
  500f28:	e59f3034 	ldr	r3, [pc, #52]	; 500f64 <_ZN6CameraD2Ev+0x84>
  500f2c:	e7943003 	ldr	r3, [r4, r3]
  500f30:	e5930000 	ldr	r0, [r3]
  500f34:	eb11ab95 	bl	96bd90 <_ZN7b2World11DestroyBodyEP6b2Body>
  500f38:	e5954044 	ldr	r4, [r5, #68]
  500f3c:	e3540000 	cmp	r4, #0	; 0x0
  500f40:	0a000003 	beq	500f54 <_ZN6CameraD2Ev+0x74>
  500f44:	e1a00004 	mov	r0, r4
  500f48:	ebfb57c3 	bl	3d6e5c <_ZN16PhysicAttributesD1Ev>
  500f4c:	e1a00004 	mov	r0, r4
  500f50:	ebfa2dc3 	bl	38c664 <_ZdlPv>
  500f54:	e1a00005 	mov	r0, r5
  500f58:	e8bd8070 	pop	{r4, r5, r6, pc}
  500f5c:	009845b4 	.word	0x009845b4
  500f60:	00004a4c 	.word	0x00004a4c
  500f64:	0000192c 	.word	0x0000192c

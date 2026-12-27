/* _ZN6CameraC2EPNS_6LookAtE
 * Camera::Camera(Camera::LookAt*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 21482
 * Address: 0x00500d80  Size: 0xb0
 * Instruction mode: ARM
 * Gameplay area: core
 * Component: unassigned
 * Attribution evidence: symbol scope:Camera; source candidate from embedded path
 * Source file candidate: Camera.cpp
 * Section: .text
 * Alias symbol indices: 21482
 * Status: analysis listing
 */

00500d80 <_ZN6CameraC2EPNS_6LookAtE>:
  500d80:	e59fc09c 	ldr	ip, [pc, #156]	; 500e24 <_ZN6CameraC2EPNS_6LookAtE+0xa4>
  500d84:	eddf7a25 	flds	s15, [pc, #148]
  500d88:	e59f3098 	ldr	r3, [pc, #152]	; 500e28 <_ZN6CameraC2EPNS_6LookAtE+0xa8>
  500d8c:	e3a0201d 	mov	r2, #29	; 0x1d
  500d90:	e08fc00c 	add	ip, pc, ip
  500d94:	e92d4070 	push	{r4, r5, r6, lr}
  500d98:	edc07a0c 	fsts	s15, [r0, #48]
  500d9c:	e1a04000 	mov	r4, r0
  500da0:	edc07a02 	fsts	s15, [r0, #8]
  500da4:	e5801040 	str	r1, [r0, #64]
  500da8:	e3a05000 	mov	r5, #0	; 0x0
  500dac:	e79c3003 	ldr	r3, [ip, r3]
  500db0:	edc07a03 	fsts	s15, [r0, #12]
  500db4:	e59f1070 	ldr	r1, [pc, #112]	; 500e2c <_ZN6CameraC2EPNS_6LookAtE+0xac>
  500db8:	edc07a04 	fsts	s15, [r0, #16]
  500dbc:	edc07a05 	fsts	s15, [r0, #20]
  500dc0:	edc07a06 	fsts	s15, [r0, #24]
  500dc4:	edc07a07 	fsts	s15, [r0, #28]
  500dc8:	edc07a09 	fsts	s15, [r0, #36]
  500dcc:	edc07a0b 	fsts	s15, [r0, #44]
  500dd0:	e5805004 	str	r5, [r0, #4]
  500dd4:	e5c05020 	strb	r5, [r0, #32]
  500dd8:	e08f1001 	add	r1, pc, r1
  500ddc:	e5c05028 	strb	r5, [r0, #40]
  500de0:	e2833008 	add	r3, r3, #8	; 0x8
  500de4:	e5c05034 	strb	r5, [r0, #52]
  500de8:	e5803000 	str	r3, [r0]
  500dec:	e3a03001 	mov	r3, #1	; 0x1
  500df0:	e5845038 	str	r5, [r4, #56]
  500df4:	e3a000a0 	mov	r0, #160	; 0xa0
  500df8:	e584503c 	str	r5, [r4, #60]
  500dfc:	ebfa2d2a 	bl	38c2ac <_Z11CustomAllocjPKcii>
  500e00:	e1a02005 	mov	r2, r5
  500e04:	e3a01001 	mov	r1, #1	; 0x1
  500e08:	e1a03005 	mov	r3, r5
  500e0c:	e1a06000 	mov	r6, r0
  500e10:	ebfb574b 	bl	3d6b44 <_ZN16PhysicAttributesC1EiP6b2Bodyb>
  500e14:	e5846044 	str	r6, [r4, #68]
  500e18:	e1a00004 	mov	r0, r4
  500e1c:	e8bd8070 	pop	{r4, r5, r6, pc}
  500e20:	00000000 	.word	0x00000000
  500e24:	00984714 	.word	0x00984714
  500e28:	00004a4c 	.word	0x00004a4c
  500e2c:	00843110 	.word	0x00843110

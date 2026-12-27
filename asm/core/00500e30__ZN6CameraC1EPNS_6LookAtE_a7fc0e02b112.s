/* _ZN6CameraC1EPNS_6LookAtE
 * Camera::Camera(Camera::LookAt*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 1597
 * Address: 0x00500e30  Size: 0xb0
 * Instruction mode: ARM
 * Gameplay area: core
 * Component: unassigned
 * Attribution evidence: symbol scope:Camera; source candidate from embedded path
 * Source file candidate: Camera.cpp
 * Section: .text
 * Alias symbol indices: 1597
 * Status: analysis listing
 */

00500e30 <_ZN6CameraC1EPNS_6LookAtE>:
  500e30:	e59fc09c 	ldr	ip, [pc, #156]	; 500ed4 <_ZN6CameraC1EPNS_6LookAtE+0xa4>
  500e34:	eddf7a25 	flds	s15, [pc, #148]
  500e38:	e59f3098 	ldr	r3, [pc, #152]	; 500ed8 <_ZN6CameraC1EPNS_6LookAtE+0xa8>
  500e3c:	e3a0201d 	mov	r2, #29	; 0x1d
  500e40:	e08fc00c 	add	ip, pc, ip
  500e44:	e92d4070 	push	{r4, r5, r6, lr}
  500e48:	edc07a0c 	fsts	s15, [r0, #48]
  500e4c:	e1a04000 	mov	r4, r0
  500e50:	edc07a02 	fsts	s15, [r0, #8]
  500e54:	e5801040 	str	r1, [r0, #64]
  500e58:	e3a05000 	mov	r5, #0	; 0x0
  500e5c:	e79c3003 	ldr	r3, [ip, r3]
  500e60:	edc07a03 	fsts	s15, [r0, #12]
  500e64:	e59f1070 	ldr	r1, [pc, #112]	; 500edc <_ZN6CameraC1EPNS_6LookAtE+0xac>
  500e68:	edc07a04 	fsts	s15, [r0, #16]
  500e6c:	edc07a05 	fsts	s15, [r0, #20]
  500e70:	edc07a06 	fsts	s15, [r0, #24]
  500e74:	edc07a07 	fsts	s15, [r0, #28]
  500e78:	edc07a09 	fsts	s15, [r0, #36]
  500e7c:	edc07a0b 	fsts	s15, [r0, #44]
  500e80:	e5805004 	str	r5, [r0, #4]
  500e84:	e5c05020 	strb	r5, [r0, #32]
  500e88:	e08f1001 	add	r1, pc, r1
  500e8c:	e5c05028 	strb	r5, [r0, #40]
  500e90:	e2833008 	add	r3, r3, #8	; 0x8
  500e94:	e5c05034 	strb	r5, [r0, #52]
  500e98:	e5803000 	str	r3, [r0]
  500e9c:	e3a03001 	mov	r3, #1	; 0x1
  500ea0:	e5845038 	str	r5, [r4, #56]
  500ea4:	e3a000a0 	mov	r0, #160	; 0xa0
  500ea8:	e584503c 	str	r5, [r4, #60]
  500eac:	ebfa2cfe 	bl	38c2ac <_Z11CustomAllocjPKcii>
  500eb0:	e1a02005 	mov	r2, r5
  500eb4:	e3a01001 	mov	r1, #1	; 0x1
  500eb8:	e1a03005 	mov	r3, r5
  500ebc:	e1a06000 	mov	r6, r0
  500ec0:	ebfb571f 	bl	3d6b44 <_ZN16PhysicAttributesC1EiP6b2Bodyb>
  500ec4:	e5846044 	str	r6, [r4, #68]
  500ec8:	e1a00004 	mov	r0, r4
  500ecc:	e8bd8070 	pop	{r4, r5, r6, pc}
  500ed0:	00000000 	.word	0x00000000
  500ed4:	00984664 	.word	0x00984664
  500ed8:	00004a4c 	.word	0x00004a4c
  500edc:	00843060 	.word	0x00843060

/* _ZN12FlyingCameraC2EP11LevelObjectPN6Camera6LookAtE
 * FlyingCamera::FlyingCamera(LevelObject*, Camera::LookAt*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 34299
 * Address: 0x00504f78  Size: 0xac
 * Instruction mode: ARM
 * Gameplay area: core
 * Component: unassigned
 * Attribution evidence: symbol scope:FlyingCamera
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 34299
 * Status: analysis listing
 */

00504f78 <_ZN12FlyingCameraC2EP11LevelObjectPN6Camera6LookAtE>:
  504f78:	e92d4070 	push	{r4, r5, r6, lr}
  504f7c:	e1a05001 	mov	r5, r1
  504f80:	e1a01002 	mov	r1, r2
  504f84:	e1a04000 	mov	r4, r0
  504f88:	ebffef7c 	bl	500d80 <_ZN6CameraC2EPNS_6LookAtE>
  504f8c:	e59f3080 	ldr	r3, [pc, #128]	; 505014 <_ZN12FlyingCameraC2EP11LevelObjectPN6Camera6LookAtE+0x9c>
  504f90:	e59f0080 	ldr	r0, [pc, #128]	; 505018 <_ZN12FlyingCameraC2EP11LevelObjectPN6Camera6LookAtE+0xa0>
  504f94:	e3a0c000 	mov	ip, #0	; 0x0
  504f98:	e08f3003 	add	r3, pc, r3
  504f9c:	e5c4c06c 	strb	ip, [r4, #108]
  504fa0:	e5c4c06d 	strb	ip, [r4, #109]
  504fa4:	e1a0200c 	mov	r2, ip
  504fa8:	e59fc06c 	ldr	ip, [pc, #108]	; 50501c <_ZN12FlyingCameraC2EP11LevelObjectPN6Camera6LookAtE+0xa4>
  504fac:	eddf7a16 	flds	s15, [pc, #88]
  504fb0:	e7930000 	ldr	r0, [r3, r0]
  504fb4:	edc47a19 	fsts	s15, [r4, #100]
  504fb8:	edc47a13 	fsts	s15, [r4, #76]
  504fbc:	edc47a14 	fsts	s15, [r4, #80]
  504fc0:	edc47a15 	fsts	s15, [r4, #84]
  504fc4:	edc47a17 	fsts	s15, [r4, #92]
  504fc8:	edc47a18 	fsts	s15, [r4, #96]
  504fcc:	e793c00c 	ldr	ip, [r3, ip]
  504fd0:	e2800008 	add	r0, r0, #8	; 0x8
  504fd4:	eddf7a0d 	flds	s15, [pc, #52]
  504fd8:	e5840000 	str	r0, [r4]
  504fdc:	e3a00e7d 	mov	r0, #2000	; 0x7d0
  504fe0:	e5840070 	str	r0, [r4, #112]
  504fe4:	edcc7a00 	fsts	s15, [ip]
  504fe8:	eef97a04 	fconsts	s15, #148
  504fec:	e59fc02c 	ldr	ip, [pc, #44]	; 505020 <_ZN12FlyingCameraC2EP11LevelObjectPN6Camera6LookAtE+0xa8>
  504ff0:	e1a00004 	mov	r0, r4
  504ff4:	e1a01005 	mov	r1, r5
  504ff8:	e793300c 	ldr	r3, [r3, ip]
  504ffc:	edc37a00 	fsts	s15, [r3]
  505000:	eb000053 	bl	505154 <_ZN12FlyingCamera4initEP11LevelObjecti>
  505004:	e1a00004 	mov	r0, r4
  505008:	e8bd8070 	pop	{r4, r5, r6, pc}
  50500c:	00000000 	.word	0x00000000
  505010:	42340000 	.word	0x42340000
  505014:	0098050c 	.word	0x0098050c
  505018:	00004918 	.word	0x00004918
  50501c:	00002660 	.word	0x00002660
  505020:	00000fc0 	.word	0x00000fc0

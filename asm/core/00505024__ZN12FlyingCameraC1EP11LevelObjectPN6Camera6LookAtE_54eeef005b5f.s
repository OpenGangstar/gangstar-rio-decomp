/* _ZN12FlyingCameraC1EP11LevelObjectPN6Camera6LookAtE
 * FlyingCamera::FlyingCamera(LevelObject*, Camera::LookAt*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 7840
 * Address: 0x00505024  Size: 0xac
 * Instruction mode: ARM
 * Gameplay area: core
 * Component: unassigned
 * Attribution evidence: symbol scope:FlyingCamera
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 7840
 * Status: analysis listing
 */

00505024 <_ZN12FlyingCameraC1EP11LevelObjectPN6Camera6LookAtE>:
  505024:	e92d4070 	push	{r4, r5, r6, lr}
  505028:	e1a05001 	mov	r5, r1
  50502c:	e1a01002 	mov	r1, r2
  505030:	e1a04000 	mov	r4, r0
  505034:	ebffef51 	bl	500d80 <_ZN6CameraC2EPNS_6LookAtE>
  505038:	e59f3080 	ldr	r3, [pc, #128]	; 5050c0 <_ZN12FlyingCameraC1EP11LevelObjectPN6Camera6LookAtE+0x9c>
  50503c:	e59f0080 	ldr	r0, [pc, #128]	; 5050c4 <_ZN12FlyingCameraC1EP11LevelObjectPN6Camera6LookAtE+0xa0>
  505040:	e3a0c000 	mov	ip, #0	; 0x0
  505044:	e08f3003 	add	r3, pc, r3
  505048:	e5c4c06c 	strb	ip, [r4, #108]
  50504c:	e5c4c06d 	strb	ip, [r4, #109]
  505050:	e1a0200c 	mov	r2, ip
  505054:	e59fc06c 	ldr	ip, [pc, #108]	; 5050c8 <_ZN12FlyingCameraC1EP11LevelObjectPN6Camera6LookAtE+0xa4>
  505058:	eddf7a16 	flds	s15, [pc, #88]
  50505c:	e7930000 	ldr	r0, [r3, r0]
  505060:	edc47a19 	fsts	s15, [r4, #100]
  505064:	edc47a13 	fsts	s15, [r4, #76]
  505068:	edc47a14 	fsts	s15, [r4, #80]
  50506c:	edc47a15 	fsts	s15, [r4, #84]
  505070:	edc47a17 	fsts	s15, [r4, #92]
  505074:	edc47a18 	fsts	s15, [r4, #96]
  505078:	e793c00c 	ldr	ip, [r3, ip]
  50507c:	e2800008 	add	r0, r0, #8	; 0x8
  505080:	eddf7a0d 	flds	s15, [pc, #52]
  505084:	e5840000 	str	r0, [r4]
  505088:	e3a00e7d 	mov	r0, #2000	; 0x7d0
  50508c:	e5840070 	str	r0, [r4, #112]
  505090:	edcc7a00 	fsts	s15, [ip]
  505094:	eef97a04 	fconsts	s15, #148
  505098:	e59fc02c 	ldr	ip, [pc, #44]	; 5050cc <_ZN12FlyingCameraC1EP11LevelObjectPN6Camera6LookAtE+0xa8>
  50509c:	e1a00004 	mov	r0, r4
  5050a0:	e1a01005 	mov	r1, r5
  5050a4:	e793300c 	ldr	r3, [r3, ip]
  5050a8:	edc37a00 	fsts	s15, [r3]
  5050ac:	eb000028 	bl	505154 <_ZN12FlyingCamera4initEP11LevelObjecti>
  5050b0:	e1a00004 	mov	r0, r4
  5050b4:	e8bd8070 	pop	{r4, r5, r6, pc}
  5050b8:	00000000 	.word	0x00000000
  5050bc:	42340000 	.word	0x42340000
  5050c0:	00980460 	.word	0x00980460
  5050c4:	00004918 	.word	0x00004918
  5050c8:	00002660 	.word	0x00002660
  5050cc:	00000fc0 	.word	0x00000fc0

/* _ZN13VehicleCameraC2EP11LevelObjectPN6Camera6LookAtE
 * VehicleCamera::VehicleCamera(LevelObject*, Camera::LookAt*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 32119
 * Address: 0x0050977c  Size: 0xac
 * Instruction mode: ARM
 * Gameplay area: core
 * Component: unassigned
 * Attribution evidence: symbol scope:VehicleCamera
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 32119
 * Status: analysis listing
 */

0050977c <_ZN13VehicleCameraC2EP11LevelObjectPN6Camera6LookAtE>:
  50977c:	e92d4070 	push	{r4, r5, r6, lr}
  509780:	e1a05001 	mov	r5, r1
  509784:	e1a01002 	mov	r1, r2
  509788:	e1a04000 	mov	r4, r0
  50978c:	ebffdd7b 	bl	500d80 <_ZN6CameraC2EPNS_6LookAtE>
  509790:	e59f3080 	ldr	r3, [pc, #128]	; 509818 <_ZN13VehicleCameraC2EP11LevelObjectPN6Camera6LookAtE+0x9c>
  509794:	e59f0080 	ldr	r0, [pc, #128]	; 50981c <_ZN13VehicleCameraC2EP11LevelObjectPN6Camera6LookAtE+0xa0>
  509798:	e3a0c000 	mov	ip, #0	; 0x0
  50979c:	e08f3003 	add	r3, pc, r3
  5097a0:	e5c4c06c 	strb	ip, [r4, #108]
  5097a4:	e5c4c06d 	strb	ip, [r4, #109]
  5097a8:	e1a0200c 	mov	r2, ip
  5097ac:	e59fc06c 	ldr	ip, [pc, #108]	; 509820 <_ZN13VehicleCameraC2EP11LevelObjectPN6Camera6LookAtE+0xa4>
  5097b0:	eddf7a16 	flds	s15, [pc, #88]
  5097b4:	e7930000 	ldr	r0, [r3, r0]
  5097b8:	edc47a19 	fsts	s15, [r4, #100]
  5097bc:	edc47a13 	fsts	s15, [r4, #76]
  5097c0:	edc47a14 	fsts	s15, [r4, #80]
  5097c4:	edc47a15 	fsts	s15, [r4, #84]
  5097c8:	edc47a17 	fsts	s15, [r4, #92]
  5097cc:	edc47a18 	fsts	s15, [r4, #96]
  5097d0:	e793c00c 	ldr	ip, [r3, ip]
  5097d4:	e2800008 	add	r0, r0, #8	; 0x8
  5097d8:	eddf7a0d 	flds	s15, [pc, #52]
  5097dc:	e5840000 	str	r0, [r4]
  5097e0:	e3a00e7d 	mov	r0, #2000	; 0x7d0
  5097e4:	e5840070 	str	r0, [r4, #112]
  5097e8:	edcc7a00 	fsts	s15, [ip]
  5097ec:	eef97a04 	fconsts	s15, #148
  5097f0:	e59fc02c 	ldr	ip, [pc, #44]	; 509824 <_ZN13VehicleCameraC2EP11LevelObjectPN6Camera6LookAtE+0xa8>
  5097f4:	e1a00004 	mov	r0, r4
  5097f8:	e1a01005 	mov	r1, r5
  5097fc:	e793300c 	ldr	r3, [r3, ip]
  509800:	edc37a00 	fsts	s15, [r3]
  509804:	eb0000b6 	bl	509ae4 <_ZN13VehicleCamera4initEP11LevelObjecti>
  509808:	e1a00004 	mov	r0, r4
  50980c:	e8bd8070 	pop	{r4, r5, r6, pc}
  509810:	00000000 	.word	0x00000000
  509814:	42340000 	.word	0x42340000
  509818:	0097bd08 	.word	0x0097bd08
  50981c:	00002084 	.word	0x00002084
  509820:	00002660 	.word	0x00002660
  509824:	00000fc0 	.word	0x00000fc0

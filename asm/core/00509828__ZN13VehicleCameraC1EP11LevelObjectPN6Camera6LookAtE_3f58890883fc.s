/* _ZN13VehicleCameraC1EP11LevelObjectPN6Camera6LookAtE
 * VehicleCamera::VehicleCamera(LevelObject*, Camera::LookAt*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 3306
 * Address: 0x00509828  Size: 0xac
 * Instruction mode: ARM
 * Gameplay area: core
 * Component: unassigned
 * Attribution evidence: symbol scope:VehicleCamera
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 3306
 * Status: analysis listing
 */

00509828 <_ZN13VehicleCameraC1EP11LevelObjectPN6Camera6LookAtE>:
  509828:	e92d4070 	push	{r4, r5, r6, lr}
  50982c:	e1a05001 	mov	r5, r1
  509830:	e1a01002 	mov	r1, r2
  509834:	e1a04000 	mov	r4, r0
  509838:	ebffdd50 	bl	500d80 <_ZN6CameraC2EPNS_6LookAtE>
  50983c:	e59f3080 	ldr	r3, [pc, #128]	; 5098c4 <_ZN13VehicleCameraC1EP11LevelObjectPN6Camera6LookAtE+0x9c>
  509840:	e59f0080 	ldr	r0, [pc, #128]	; 5098c8 <_ZN13VehicleCameraC1EP11LevelObjectPN6Camera6LookAtE+0xa0>
  509844:	e3a0c000 	mov	ip, #0	; 0x0
  509848:	e08f3003 	add	r3, pc, r3
  50984c:	e5c4c06c 	strb	ip, [r4, #108]
  509850:	e5c4c06d 	strb	ip, [r4, #109]
  509854:	e1a0200c 	mov	r2, ip
  509858:	e59fc06c 	ldr	ip, [pc, #108]	; 5098cc <_ZN13VehicleCameraC1EP11LevelObjectPN6Camera6LookAtE+0xa4>
  50985c:	eddf7a16 	flds	s15, [pc, #88]
  509860:	e7930000 	ldr	r0, [r3, r0]
  509864:	edc47a19 	fsts	s15, [r4, #100]
  509868:	edc47a13 	fsts	s15, [r4, #76]
  50986c:	edc47a14 	fsts	s15, [r4, #80]
  509870:	edc47a15 	fsts	s15, [r4, #84]
  509874:	edc47a17 	fsts	s15, [r4, #92]
  509878:	edc47a18 	fsts	s15, [r4, #96]
  50987c:	e793c00c 	ldr	ip, [r3, ip]
  509880:	e2800008 	add	r0, r0, #8	; 0x8
  509884:	eddf7a0d 	flds	s15, [pc, #52]
  509888:	e5840000 	str	r0, [r4]
  50988c:	e3a00e7d 	mov	r0, #2000	; 0x7d0
  509890:	e5840070 	str	r0, [r4, #112]
  509894:	edcc7a00 	fsts	s15, [ip]
  509898:	eef97a04 	fconsts	s15, #148
  50989c:	e59fc02c 	ldr	ip, [pc, #44]	; 5098d0 <_ZN13VehicleCameraC1EP11LevelObjectPN6Camera6LookAtE+0xa8>
  5098a0:	e1a00004 	mov	r0, r4
  5098a4:	e1a01005 	mov	r1, r5
  5098a8:	e793300c 	ldr	r3, [r3, ip]
  5098ac:	edc37a00 	fsts	s15, [r3]
  5098b0:	eb00008b 	bl	509ae4 <_ZN13VehicleCamera4initEP11LevelObjecti>
  5098b4:	e1a00004 	mov	r0, r4
  5098b8:	e8bd8070 	pop	{r4, r5, r6, pc}
  5098bc:	00000000 	.word	0x00000000
  5098c0:	42340000 	.word	0x42340000
  5098c4:	0097bc5c 	.word	0x0097bc5c
  5098c8:	00002084 	.word	0x00002084
  5098cc:	00002660 	.word	0x00002660
  5098d0:	00000fc0 	.word	0x00000fc0

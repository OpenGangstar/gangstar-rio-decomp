/* _ZN25MissionConditionDriveWellC2EP7VehiclePii
 * MissionConditionDriveWell::MissionConditionDriveWell(Vehicle*, int*, int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 33040
 * Address: 0x0047dbd0  Size: 0xf4
 * Instruction mode: ARM
 * Gameplay area: missions
 * Component: unassigned
 * Attribution evidence: symbol scope:MissionConditionDriveWell
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 33040
 * Status: analysis listing
 */

0047dbd0 <_ZN25MissionConditionDriveWellC2EP7VehiclePii>:
  47dbd0:	e92d41f0 	push	{r4, r5, r6, r7, r8, lr}
  47dbd4:	e59f50d4 	ldr	r5, [pc, #212]	; 47dcb0 <_ZN25MissionConditionDriveWellC2EP7VehiclePii+0xe0>
  47dbd8:	e59fc0d4 	ldr	ip, [pc, #212]	; 47dcb4 <_ZN25MissionConditionDriveWellC2EP7VehiclePii+0xe4>
  47dbdc:	e1a04000 	mov	r4, r0
  47dbe0:	e08f5005 	add	r5, pc, r5
  47dbe4:	e5801004 	str	r1, [r0, #4]
  47dbe8:	e1a07003 	mov	r7, r3
  47dbec:	e1a00001 	mov	r0, r1
  47dbf0:	e795c00c 	ldr	ip, [r5, ip]
  47dbf4:	e1a06002 	mov	r6, r2
  47dbf8:	e28cc008 	add	ip, ip, #8	; 0x8
  47dbfc:	e584c000 	str	ip, [r4]
  47dc00:	e5913000 	ldr	r3, [r1]
  47dc04:	e1a0e00f 	mov	lr, pc
  47dc08:	e593f094 	ldr	pc, [r3, #148]
  47dc0c:	e59f30a4 	ldr	r3, [pc, #164]	; 47dcb8 <_ZN25MissionConditionDriveWellC2EP7VehiclePii+0xe8>
  47dc10:	e5846010 	str	r6, [r4, #16]
  47dc14:	e584700c 	str	r7, [r4, #12]
  47dc18:	e7956003 	ldr	r6, [r5, r3]
  47dc1c:	e5840008 	str	r0, [r4, #8]
  47dc20:	e5967000 	ldr	r7, [r6]
  47dc24:	e3570000 	cmp	r7, #0	; 0x0
  47dc28:	0a000014 	beq	47dc80 <_ZN25MissionConditionDriveWellC2EP7VehiclePii+0xb0>
  47dc2c:	e5973004 	ldr	r3, [r7, #4]
  47dc30:	e5843014 	str	r3, [r4, #20]
  47dc34:	e59f3080 	ldr	r3, [pc, #128]	; 47dcbc <_ZN25MissionConditionDriveWellC2EP7VehiclePii+0xec>
  47dc38:	e7950003 	ldr	r0, [r5, r3]
  47dc3c:	ebff89a6 	bl	4602dc <_ZN18AchievementManager30getDestroyedDestructiblesCountEv>
  47dc40:	eddf7a18 	flds	s15, [pc, #96]
  47dc44:	edc47a0b 	fsts	s15, [r4, #44]
  47dc48:	edc47a08 	fsts	s15, [r4, #32]
  47dc4c:	edc47a09 	fsts	s15, [r4, #36]
  47dc50:	edc47a0a 	fsts	s15, [r4, #40]
  47dc54:	eddf7a14 	flds	s15, [pc, #80]
  47dc58:	edc47a0c 	fsts	s15, [r4, #48]
  47dc5c:	edc47a07 	fsts	s15, [r4, #28]
  47dc60:	e5840018 	str	r0, [r4, #24]
  47dc64:	ebfc33a3 	bl	38aaf8 <_ZN11CHudManager11getInstanceEv>
  47dc68:	e3a01001 	mov	r1, #1	; 0x1
  47dc6c:	ebfe9996 	bl	4242cc <_ZN11CHudManager12showSpyGaugeEb>
  47dc70:	ebfc33a0 	bl	38aaf8 <_ZN11CHudManager11getInstanceEv>
  47dc74:	ebfe999d 	bl	4242f0 <_ZN11CHudManager24useDriveWellBGInSpyGaugeEv>
  47dc78:	e1a00004 	mov	r0, r4
  47dc7c:	e8bd81f0 	pop	{r4, r5, r6, r7, r8, pc}
  47dc80:	e59f1038 	ldr	r1, [pc, #56]	; 47dcc0 <_ZN25MissionConditionDriveWellC2EP7VehiclePii+0xf0>
  47dc84:	e3a02085 	mov	r2, #133	; 0x85
  47dc88:	e3a03001 	mov	r3, #1	; 0x1
  47dc8c:	e3a00080 	mov	r0, #128	; 0x80
  47dc90:	e08f1001 	add	r1, pc, r1
  47dc94:	ebfc3984 	bl	38c2ac <_Z11CustomAllocjPKcii>
  47dc98:	e1a07000 	mov	r7, r0
  47dc9c:	ebff4c7b 	bl	450e90 <_ZN18WantedLevelManagerC1Ev>
  47dca0:	e5867000 	str	r7, [r6]
  47dca4:	eaffffe0 	b	47dc2c <_ZN25MissionConditionDriveWellC2EP7VehiclePii+0x5c>
  47dca8:	00000000 	.word	0x00000000
  47dcac:	447a0000 	.word	0x447a0000
  47dcb0:	00a078c4 	.word	0x00a078c4
  47dcb4:	00001f60 	.word	0x00001f60
  47dcb8:	00002c54 	.word	0x00002c54
  47dcbc:	00001670 	.word	0x00001670
  47dcc0:	008ac2d4 	.word	0x008ac2d4

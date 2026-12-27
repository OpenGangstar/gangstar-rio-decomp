/* _ZN25MissionConditionDriveWellC1EP7VehiclePii
 * MissionConditionDriveWell::MissionConditionDriveWell(Vehicle*, int*, int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 23823
 * Address: 0x0047dcc4  Size: 0xf4
 * Instruction mode: ARM
 * Gameplay area: missions
 * Component: unassigned
 * Attribution evidence: symbol scope:MissionConditionDriveWell
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 23823
 * Status: analysis listing
 */

0047dcc4 <_ZN25MissionConditionDriveWellC1EP7VehiclePii>:
  47dcc4:	e92d41f0 	push	{r4, r5, r6, r7, r8, lr}
  47dcc8:	e59f50d4 	ldr	r5, [pc, #212]	; 47dda4 <_ZN25MissionConditionDriveWellC1EP7VehiclePii+0xe0>
  47dccc:	e59fc0d4 	ldr	ip, [pc, #212]	; 47dda8 <_ZN25MissionConditionDriveWellC1EP7VehiclePii+0xe4>
  47dcd0:	e1a04000 	mov	r4, r0
  47dcd4:	e08f5005 	add	r5, pc, r5
  47dcd8:	e5801004 	str	r1, [r0, #4]
  47dcdc:	e1a07003 	mov	r7, r3
  47dce0:	e1a00001 	mov	r0, r1
  47dce4:	e795c00c 	ldr	ip, [r5, ip]
  47dce8:	e1a06002 	mov	r6, r2
  47dcec:	e28cc008 	add	ip, ip, #8	; 0x8
  47dcf0:	e584c000 	str	ip, [r4]
  47dcf4:	e5913000 	ldr	r3, [r1]
  47dcf8:	e1a0e00f 	mov	lr, pc
  47dcfc:	e593f094 	ldr	pc, [r3, #148]
  47dd00:	e59f30a4 	ldr	r3, [pc, #164]	; 47ddac <_ZN25MissionConditionDriveWellC1EP7VehiclePii+0xe8>
  47dd04:	e5846010 	str	r6, [r4, #16]
  47dd08:	e584700c 	str	r7, [r4, #12]
  47dd0c:	e7956003 	ldr	r6, [r5, r3]
  47dd10:	e5840008 	str	r0, [r4, #8]
  47dd14:	e5967000 	ldr	r7, [r6]
  47dd18:	e3570000 	cmp	r7, #0	; 0x0
  47dd1c:	0a000014 	beq	47dd74 <_ZN25MissionConditionDriveWellC1EP7VehiclePii+0xb0>
  47dd20:	e5973004 	ldr	r3, [r7, #4]
  47dd24:	e5843014 	str	r3, [r4, #20]
  47dd28:	e59f3080 	ldr	r3, [pc, #128]	; 47ddb0 <_ZN25MissionConditionDriveWellC1EP7VehiclePii+0xec>
  47dd2c:	e7950003 	ldr	r0, [r5, r3]
  47dd30:	ebff8969 	bl	4602dc <_ZN18AchievementManager30getDestroyedDestructiblesCountEv>
  47dd34:	eddf7a18 	flds	s15, [pc, #96]
  47dd38:	edc47a0b 	fsts	s15, [r4, #44]
  47dd3c:	edc47a08 	fsts	s15, [r4, #32]
  47dd40:	edc47a09 	fsts	s15, [r4, #36]
  47dd44:	edc47a0a 	fsts	s15, [r4, #40]
  47dd48:	eddf7a14 	flds	s15, [pc, #80]
  47dd4c:	edc47a0c 	fsts	s15, [r4, #48]
  47dd50:	edc47a07 	fsts	s15, [r4, #28]
  47dd54:	e5840018 	str	r0, [r4, #24]
  47dd58:	ebfc3366 	bl	38aaf8 <_ZN11CHudManager11getInstanceEv>
  47dd5c:	e3a01001 	mov	r1, #1	; 0x1
  47dd60:	ebfe9959 	bl	4242cc <_ZN11CHudManager12showSpyGaugeEb>
  47dd64:	ebfc3363 	bl	38aaf8 <_ZN11CHudManager11getInstanceEv>
  47dd68:	ebfe9960 	bl	4242f0 <_ZN11CHudManager24useDriveWellBGInSpyGaugeEv>
  47dd6c:	e1a00004 	mov	r0, r4
  47dd70:	e8bd81f0 	pop	{r4, r5, r6, r7, r8, pc}
  47dd74:	e59f1038 	ldr	r1, [pc, #56]	; 47ddb4 <_ZN25MissionConditionDriveWellC1EP7VehiclePii+0xf0>
  47dd78:	e3a02085 	mov	r2, #133	; 0x85
  47dd7c:	e3a03001 	mov	r3, #1	; 0x1
  47dd80:	e3a00080 	mov	r0, #128	; 0x80
  47dd84:	e08f1001 	add	r1, pc, r1
  47dd88:	ebfc3947 	bl	38c2ac <_Z11CustomAllocjPKcii>
  47dd8c:	e1a07000 	mov	r7, r0
  47dd90:	ebff4c3e 	bl	450e90 <_ZN18WantedLevelManagerC1Ev>
  47dd94:	e5867000 	str	r7, [r6]
  47dd98:	eaffffe0 	b	47dd20 <_ZN25MissionConditionDriveWellC1EP7VehiclePii+0x5c>
  47dd9c:	00000000 	.word	0x00000000
  47dda0:	447a0000 	.word	0x447a0000
  47dda4:	00a077d0 	.word	0x00a077d0
  47dda8:	00001f60 	.word	0x00001f60
  47ddac:	00002c54 	.word	0x00002c54
  47ddb0:	00001670 	.word	0x00001670
  47ddb4:	008ac1e0 	.word	0x008ac1e0

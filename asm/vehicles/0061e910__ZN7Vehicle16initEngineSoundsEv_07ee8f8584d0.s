/* _ZN7Vehicle16initEngineSoundsEv
 * Vehicle::initEngineSounds()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 6967
 * Address: 0x0061e910  Size: 0x44c
 * Instruction mode: ARM
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Vehicle; source candidate from embedded path
 * Source file candidate: Vehicle.cpp
 * Section: .text
 * Alias symbol indices: 6967
 * Status: analysis listing
 */

0061e910 <_ZN7Vehicle16initEngineSoundsEv>:
  61e910:	e92d47f0 	push	{r4, r5, r6, r7, r8, r9, sl, lr}
  61e914:	e59f643c 	ldr	r6, [pc, #1084]	; 61ed58 <_ZN7Vehicle16initEngineSoundsEv+0x448>
  61e918:	e1a05000 	mov	r5, r0
  61e91c:	e24ddd17 	sub	sp, sp, #1472	; 0x5c0
  61e920:	e08f6006 	add	r6, pc, r6
  61e924:	e30027cb 	movw	r2, #1995	; 0x7cb
  61e928:	e1a01006 	mov	r1, r6
  61e92c:	e3a03001 	mov	r3, #1	; 0x1
  61e930:	e30009d8 	movw	r0, #2520	; 0x9d8
  61e934:	e59546f8 	ldr	r4, [r5, #1784]
  61e938:	ebf5b65b 	bl	38c2ac <_Z11CustomAllocjPKcii>
  61e93c:	e1a07000 	mov	r7, r0
  61e940:	ebfc629e 	bl	5373c0 <_ZN9CarSoundsC1Ev>
  61e944:	e1a01006 	mov	r1, r6
  61e948:	e30027cc 	movw	r2, #1996	; 0x7cc
  61e94c:	e3a03001 	mov	r3, #1	; 0x1
  61e950:	e585757c 	str	r7, [r5, #1404]
  61e954:	e3a00024 	mov	r0, #36	; 0x24
  61e958:	ebf5b653 	bl	38c2ac <_Z11CustomAllocjPKcii>
  61e95c:	e1a06000 	mov	r6, r0
  61e960:	ebfc5efa 	bl	536550 <_ZN18CSUpdateParametersC1Ev>
  61e964:	e3540000 	cmp	r4, #0	; 0x0
  61e968:	e5856580 	str	r6, [r5, #1408]
  61e96c:	0a0000ab 	beq	61ec20 <_ZN7Vehicle16initEngineSoundsEv+0x310>
  61e970:	e3a03000 	mov	r3, #0	; 0x0
  61e974:	e5853590 	str	r3, [r5, #1424]
  61e978:	e5863020 	str	r3, [r6, #32]
  61e97c:	e1a0000d 	mov	r0, sp
  61e980:	e58535b4 	str	r3, [r5, #1460]
  61e984:	e1a0600d 	mov	r6, sp
  61e988:	e59430c8 	ldr	r3, [r4, #200]
  61e98c:	e58535b0 	str	r3, [r5, #1456]
  61e990:	e5943024 	ldr	r3, [r4, #36]
  61e994:	e5853598 	str	r3, [r5, #1432]
  61e998:	e5942020 	ldr	r2, [r4, #32]
  61e99c:	e585358c 	str	r3, [r5, #1420]
  61e9a0:	e0633002 	rsb	r3, r3, r2
  61e9a4:	e585359c 	str	r3, [r5, #1436]
  61e9a8:	e5852584 	str	r2, [r5, #1412]
  61e9ac:	e5943008 	ldr	r3, [r4, #8]
  61e9b0:	ee073a10 	fmsr	s14, r3
  61e9b4:	eef87ac7 	fsitos	s15, s14
  61e9b8:	e5853530 	str	r3, [r5, #1328]
  61e9bc:	ee173a90 	fmrs	r3, s15
  61e9c0:	e58535b8 	str	r3, [r5, #1464]
  61e9c4:	e5942028 	ldr	r2, [r4, #40]
  61e9c8:	e594102c 	ldr	r1, [r4, #44]
  61e9cc:	ebfc5f8d 	bl	536808 <_ZN16CSInitParametersC1Eii>
  61e9d0:	e3a03001 	mov	r3, #1	; 0x1
  61e9d4:	e5cd3464 	strb	r3, [sp, #1124]
  61e9d8:	e3a03064 	mov	r3, #100	; 0x64
  61e9dc:	e58d3020 	str	r3, [sp, #32]
  61e9e0:	e3a03032 	mov	r3, #50	; 0x32
  61e9e4:	e58d3024 	str	r3, [sp, #36]
  61e9e8:	e2850e49 	add	r0, r5, #1168	; 0x490
  61e9ec:	e5943024 	ldr	r3, [r4, #36]
  61e9f0:	e2841090 	add	r1, r4, #144	; 0x90
  61e9f4:	e5952598 	ldr	r2, [r5, #1432]
  61e9f8:	e280000c 	add	r0, r0, #12	; 0xc
  61e9fc:	e58d3028 	str	r3, [sp, #40]
  61ea00:	e5943020 	ldr	r3, [r4, #32]
  61ea04:	e58d2030 	str	r2, [sp, #48]
  61ea08:	e58d302c 	str	r3, [sp, #44]
  61ea0c:	e5943034 	ldr	r3, [r4, #52]
  61ea10:	e58d304c 	str	r3, [sp, #76]
  61ea14:	e59430a4 	ldr	r3, [r4, #164]
  61ea18:	e58d3048 	str	r3, [sp, #72]
  61ea1c:	e5943008 	ldr	r3, [r4, #8]
  61ea20:	ee073a10 	fmsr	s14, r3
  61ea24:	eef87ac7 	fsitos	s15, s14
  61ea28:	e58d3044 	str	r3, [sp, #68]
  61ea2c:	ee173a90 	fmrs	r3, s15
  61ea30:	e58535b8 	str	r3, [r5, #1464]
  61ea34:	e5d43015 	ldrb	r3, [r4, #21]
  61ea38:	e5cd345c 	strb	r3, [sp, #1116]
  61ea3c:	edd47a04 	flds	s15, [r4, #16]
  61ea40:	ee173a90 	fmrs	r3, s15
  61ea44:	e58d3460 	str	r3, [sp, #1120]
  61ea48:	edd47a27 	flds	s15, [r4, #156]
  61ea4c:	edcd7a7a 	fsts	s15, [sp, #488]
  61ea50:	ebf760df 	bl	3f6dd4 <_ZNSt6vectorIi13GameAllocatorIiEEaSERKS2_>
  61ea54:	e2850e4b 	add	r0, r5, #1200	; 0x4b0
  61ea58:	e2841078 	add	r1, r4, #120	; 0x78
  61ea5c:	e2800004 	add	r0, r0, #4	; 0x4
  61ea60:	ebf760db 	bl	3f6dd4 <_ZNSt6vectorIi13GameAllocatorIiEEaSERKS2_>
  61ea64:	e2850e4a 	add	r0, r5, #1184	; 0x4a0
  61ea68:	e2841084 	add	r1, r4, #132	; 0x84
  61ea6c:	e2800008 	add	r0, r0, #8	; 0x8
  61ea70:	ebf760d7 	bl	3f6dd4 <_ZNSt6vectorIi13GameAllocatorIiEEaSERKS2_>
  61ea74:	e595149c 	ldr	r1, [r5, #1180]
  61ea78:	e59524a0 	ldr	r2, [r5, #1184]
  61ea7c:	e1510002 	cmp	r1, r2
  61ea80:	0a000019 	beq	61eaec <_ZN7Vehicle16initEngineSoundsEv+0x1dc>
  61ea84:	e59504a8 	ldr	r0, [r5, #1192]
  61ea88:	e59534ac 	ldr	r3, [r5, #1196]
  61ea8c:	e1500003 	cmp	r0, r3
  61ea90:	0a000015 	beq	61eaec <_ZN7Vehicle16initEngineSoundsEv+0x1dc>
  61ea94:	e59504b4 	ldr	r0, [r5, #1204]
  61ea98:	e59534b8 	ldr	r3, [r5, #1208]
  61ea9c:	e1500003 	cmp	r0, r3
  61eaa0:	0a000011 	beq	61eaec <_ZN7Vehicle16initEngineSoundsEv+0x1dc>
  61eaa4:	e0612002 	rsb	r2, r1, r2
  61eaa8:	e59d01ec 	ldr	r0, [sp, #492]
  61eaac:	e3c22003 	bic	r2, r2, #3	; 0x3
  61eab0:	ebf5493f 	bl	370fb4 <_ZN3glf11GlobalsBaseD1Ev-0x594>
  61eab4:	e59534a8 	ldr	r3, [r5, #1192]
  61eab8:	e59524ac 	ldr	r2, [r5, #1196]
  61eabc:	e1a01003 	mov	r1, r3
  61eac0:	e59d01f0 	ldr	r0, [sp, #496]
  61eac4:	e0633002 	rsb	r3, r3, r2
  61eac8:	e3c32003 	bic	r2, r3, #3	; 0x3
  61eacc:	ebf54938 	bl	370fb4 <_ZN3glf11GlobalsBaseD1Ev-0x594>
  61ead0:	e59534b4 	ldr	r3, [r5, #1204]
  61ead4:	e59524b8 	ldr	r2, [r5, #1208]
  61ead8:	e1a01003 	mov	r1, r3
  61eadc:	e59d01f4 	ldr	r0, [sp, #500]
  61eae0:	e0633002 	rsb	r3, r3, r2
  61eae4:	e3c32003 	bic	r2, r3, #3	; 0x3
  61eae8:	ebf54931 	bl	370fb4 <_ZN3glf11GlobalsBaseD1Ev-0x594>
  61eaec:	e2857d13 	add	r7, r5, #1216	; 0x4c0
  61eaf0:	e284105c 	add	r1, r4, #92	; 0x5c
  61eaf4:	e1a00007 	mov	r0, r7
  61eaf8:	edd47a1a 	flds	s15, [r4, #104]
  61eafc:	edcd7ae6 	fsts	s15, [sp, #920]
  61eb00:	ebf760b3 	bl	3f6dd4 <_ZNSt6vectorIi13GameAllocatorIiEEaSERKS2_>
  61eb04:	e2841050 	add	r1, r4, #80	; 0x50
  61eb08:	e287000c 	add	r0, r7, #12	; 0xc
  61eb0c:	ebf760b0 	bl	3f6dd4 <_ZNSt6vectorIi13GameAllocatorIiEEaSERKS2_>
  61eb10:	e2850e4d 	add	r0, r5, #1232	; 0x4d0
  61eb14:	e2841044 	add	r1, r4, #68	; 0x44
  61eb18:	e2800008 	add	r0, r0, #8	; 0x8
  61eb1c:	ebf760ac 	bl	3f6dd4 <_ZNSt6vectorIi13GameAllocatorIiEEaSERKS2_>
  61eb20:	e59514c0 	ldr	r1, [r5, #1216]
  61eb24:	e59524c4 	ldr	r2, [r5, #1220]
  61eb28:	e1510002 	cmp	r1, r2
  61eb2c:	0a000019 	beq	61eb98 <_ZN7Vehicle16initEngineSoundsEv+0x288>
  61eb30:	e59504cc 	ldr	r0, [r5, #1228]
  61eb34:	e59534d0 	ldr	r3, [r5, #1232]
  61eb38:	e1500003 	cmp	r0, r3
  61eb3c:	0a000015 	beq	61eb98 <_ZN7Vehicle16initEngineSoundsEv+0x288>
  61eb40:	e59504d8 	ldr	r0, [r5, #1240]
  61eb44:	e59534dc 	ldr	r3, [r5, #1244]
  61eb48:	e1500003 	cmp	r0, r3
  61eb4c:	0a000011 	beq	61eb98 <_ZN7Vehicle16initEngineSoundsEv+0x288>
  61eb50:	e0612002 	rsb	r2, r1, r2
  61eb54:	e59d039c 	ldr	r0, [sp, #924]
  61eb58:	e3c22003 	bic	r2, r2, #3	; 0x3
  61eb5c:	ebf54914 	bl	370fb4 <_ZN3glf11GlobalsBaseD1Ev-0x594>
  61eb60:	e59534cc 	ldr	r3, [r5, #1228]
  61eb64:	e59524d0 	ldr	r2, [r5, #1232]
  61eb68:	e1a01003 	mov	r1, r3
  61eb6c:	e59d03a0 	ldr	r0, [sp, #928]
  61eb70:	e0633002 	rsb	r3, r3, r2
  61eb74:	e3c32003 	bic	r2, r3, #3	; 0x3
  61eb78:	ebf5490d 	bl	370fb4 <_ZN3glf11GlobalsBaseD1Ev-0x594>
  61eb7c:	e59534d8 	ldr	r3, [r5, #1240]
  61eb80:	e59524dc 	ldr	r2, [r5, #1244]
  61eb84:	e1a01003 	mov	r1, r3
  61eb88:	e59d03a4 	ldr	r0, [sp, #932]
  61eb8c:	e0633002 	rsb	r3, r3, r2
  61eb90:	e3c32003 	bic	r2, r3, #3	; 0x3
  61eb94:	ebf54906 	bl	370fb4 <_ZN3glf11GlobalsBaseD1Ev-0x594>
  61eb98:	e5d43017 	ldrb	r3, [r4, #23]
  61eb9c:	e1a00005 	mov	r0, r5
  61eba0:	e1a0100d 	mov	r1, sp
  61eba4:	e1a02004 	mov	r2, r4
  61eba8:	e5cd33b0 	strb	r3, [sp, #944]
  61ebac:	e5d4300c 	ldrb	r3, [r4, #12]
  61ebb0:	e5cd33b1 	strb	r3, [sp, #945]
  61ebb4:	edd47a2d 	flds	s15, [r4, #180]
  61ebb8:	edcd7af8 	fsts	s15, [sp, #992]
  61ebbc:	e59430b8 	ldr	r3, [r4, #184]
  61ebc0:	e58d33e8 	str	r3, [sp, #1000]
  61ebc4:	e59430ac 	ldr	r3, [r4, #172]
  61ebc8:	e58d33ec 	str	r3, [sp, #1004]
  61ebcc:	e59430a8 	ldr	r3, [r4, #168]
  61ebd0:	e58d33f0 	str	r3, [sp, #1008]
  61ebd4:	e5d43018 	ldrb	r3, [r4, #24]
  61ebd8:	e5cd33fc 	strb	r3, [sp, #1020]
  61ebdc:	edd47a30 	flds	s15, [r4, #192]
  61ebe0:	ee173a90 	fmrs	r3, s15
  61ebe4:	e58d3428 	str	r3, [sp, #1064]
  61ebe8:	e5d43014 	ldrb	r3, [r4, #20]
  61ebec:	e5cd342c 	strb	r3, [sp, #1068]
  61ebf0:	edd47a00 	flds	s15, [r4]
  61ebf4:	ee173a90 	fmrs	r3, s15
  61ebf8:	e58d3458 	str	r3, [sp, #1112]
  61ebfc:	eb00008d 	bl	61ee38 <_ZN7Vehicle15_getDataHandlesER16CSInitParametersPN7Structs16VehicleSoundPackE>
  61ec00:	e595057c 	ldr	r0, [r5, #1404]
  61ec04:	e1a0100d 	mov	r1, sp
  61ec08:	ebfc6562 	bl	538198 <_ZN9CarSounds4InitEP16CSInitParameters>
  61ec0c:	e5d4301c 	ldrb	r3, [r4, #28]
  61ec10:	e3530000 	cmp	r3, #0	; 0x0
  61ec14:	1a000003 	bne	61ec28 <_ZN7Vehicle16initEngineSoundsEv+0x318>
  61ec18:	e1a0000d 	mov	r0, sp
  61ec1c:	ebfc5fce 	bl	536b5c <_ZN16CSInitParametersD1Ev>
  61ec20:	e28ddd17 	add	sp, sp, #1472	; 0x5c0
  61ec24:	e8bd87f0 	pop	{r4, r5, r6, r7, r8, r9, sl, pc}
  61ec28:	e28d7e46 	add	r7, sp, #1120	; 0x460
  61ec2c:	e5941030 	ldr	r1, [r4, #48]
  61ec30:	e2877008 	add	r7, r7, #8	; 0x8
  61ec34:	e28dae59 	add	sl, sp, #1424	; 0x590
  61ec38:	e1a00007 	mov	r0, r7
  61ec3c:	e28aa008 	add	sl, sl, #8	; 0x8
  61ec40:	ebfc6038 	bl	536d28 <_ZN18TurboSoundSettingsC1Ei>
  61ec44:	e5953584 	ldr	r3, [r5, #1412]
  61ec48:	e28d8e57 	add	r8, sp, #1392	; 0x570
  61ec4c:	e5853588 	str	r3, [r5, #1416]
  61ec50:	ebf5c836 	bl	390d30 <_ZN12SoundManager11getInstanceEv>
  61ec54:	edd47a42 	flds	s15, [r4, #264]
  61ec58:	ee173a90 	fmrs	r3, s15
  61ec5c:	e58d3498 	str	r3, [sp, #1176]
  61ec60:	edd47a41 	flds	s15, [r4, #260]
  61ec64:	ee173a90 	fmrs	r3, s15
  61ec68:	e58d34a0 	str	r3, [sp, #1184]
  61ec6c:	e5943110 	ldr	r3, [r4, #272]
  61ec70:	e58d34a4 	str	r3, [sp, #1188]
  61ec74:	e5943114 	ldr	r3, [r4, #276]
  61ec78:	e58d34a8 	str	r3, [sp, #1192]
  61ec7c:	e594310c 	ldr	r3, [r4, #268]
  61ec80:	e58d349c 	str	r3, [sp, #1180]
  61ec84:	e5942100 	ldr	r2, [r4, #256]
  61ec88:	e1a09000 	mov	r9, r0
  61ec8c:	e1a0000a 	mov	r0, sl
  61ec90:	e1a01009 	mov	r1, r9
  61ec94:	ebfc88bb 	bl	540f88 <_ZNK12SoundManager13getDataHandleEPKc>
  61ec98:	e1a0100a 	mov	r1, sl
  61ec9c:	e2870008 	add	r0, r7, #8	; 0x8
  61eca0:	eb0be654 	bl	9185f8 <_ZN3vox10DataHandleaSERKS0_>
  61eca4:	e1a0000a 	mov	r0, sl
  61eca8:	eb0be5ef 	bl	91846c <_ZN3vox10DataHandleD1Ev>
  61ecac:	e5d4301a 	ldrb	r3, [r4, #26]
  61ecb0:	e1a01009 	mov	r1, r9
  61ecb4:	e1a00008 	mov	r0, r8
  61ecb8:	e5cd34ac 	strb	r3, [sp, #1196]
  61ecbc:	edd47a3c 	flds	s15, [r4, #240]
  61ecc0:	ee173a90 	fmrs	r3, s15
  61ecc4:	e58d34d8 	str	r3, [sp, #1240]
  61ecc8:	e59430f4 	ldr	r3, [r4, #244]
  61eccc:	e58d34dc 	str	r3, [sp, #1244]
  61ecd0:	e59430f8 	ldr	r3, [r4, #248]
  61ecd4:	e58d34e0 	str	r3, [sp, #1248]
  61ecd8:	e59420ec 	ldr	r2, [r4, #236]
  61ecdc:	ebfc88a9 	bl	540f88 <_ZNK12SoundManager13getDataHandleEPKc>
  61ece0:	e1a01008 	mov	r1, r8
  61ece4:	e2870048 	add	r0, r7, #72	; 0x48
  61ece8:	eb0be642 	bl	9185f8 <_ZN3vox10DataHandleaSERKS0_>
  61ecec:	e1a00008 	mov	r0, r8
  61ecf0:	eb0be5dd 	bl	91846c <_ZN3vox10DataHandleD1Ev>
  61ecf4:	e5943030 	ldr	r3, [r4, #48]
  61ecf8:	e3530000 	cmp	r3, #0	; 0x0
  61ecfc:	da000008 	ble	61ed24 <_ZN7Vehicle16initEngineSoundsEv+0x414>
  61ed00:	e3a03000 	mov	r3, #0	; 0x0
  61ed04:	e59420d0 	ldr	r2, [r4, #208]
  61ed08:	e7921103 	ldr	r1, [r2, r3, lsl #2]
  61ed0c:	e59d2560 	ldr	r2, [sp, #1376]
  61ed10:	e7821103 	str	r1, [r2, r3, lsl #2]
  61ed14:	e2833001 	add	r3, r3, #1	; 0x1
  61ed18:	e5942030 	ldr	r2, [r4, #48]
  61ed1c:	e1520003 	cmp	r2, r3
  61ed20:	cafffff7 	bgt	61ed04 <_ZN7Vehicle16initEngineSoundsEv+0x3f4>
  61ed24:	e1a02004 	mov	r2, r4
  61ed28:	e1a00005 	mov	r0, r5
  61ed2c:	e1a01007 	mov	r1, r7
  61ed30:	edd47a3a 	flds	s15, [r4, #232]
  61ed34:	ee173a90 	fmrs	r3, s15
  61ed38:	e58d3564 	str	r3, [sp, #1380]
  61ed3c:	eb00009f 	bl	61efc0 <_ZN7Vehicle20_getTurboDataHandlesER18TurboSoundSettingsPN7Structs16VehicleSoundPackE>
  61ed40:	e595057c 	ldr	r0, [r5, #1404]
  61ed44:	e1a01007 	mov	r1, r7
  61ed48:	ebfc648d 	bl	537f84 <_ZN9CarSounds14AddTurboSoundsEP18TurboSoundSettings>
  61ed4c:	e1a00007 	mov	r0, r7
  61ed50:	ebfc604f 	bl	536e94 <_ZN18TurboSoundSettingsD1Ev>
  61ed54:	eaffffaf 	b	61ec18 <_ZN7Vehicle16initEngineSoundsEv+0x308>
  61ed58:	00736928 	.word	0x00736928

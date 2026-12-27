/* _ZN3Car10CreateBodyEv
 * Car::CreateBody()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 17083
 * Address: 0x004dea94  Size: 0x1220
 * Instruction mode: ARM
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Car; source candidate from embedded path
 * Source file candidate: Car.cpp
 * Section: .text
 * Alias symbol indices: 17083
 * Status: analysis listing
 */

004dea94 <_ZN3Car10CreateBodyEv>:
  4dea94:	e92d4ff0 	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
  4dea98:	ed2d8b10 	vstmdb	sp!, {d8-d15}
  4dea9c:	e5903050 	ldr	r3, [r0, #80]
  4deaa0:	e59f71e8 	ldr	r7, [pc, #488]	; 4dec90 <_ZN3Car10CreateBodyEv+0x1fc>
  4deaa4:	e24ddd17 	sub	sp, sp, #1472	; 0x5c0
  4deaa8:	e3530f52 	cmp	r3, #328	; 0x148
  4deaac:	e24dd00c 	sub	sp, sp, #12	; 0xc
  4deab0:	e08f7007 	add	r7, pc, r7
  4deab4:	e1a04000 	mov	r4, r0
  4deab8:	0a000004 	beq	4dead0 <_ZN3Car10CreateBodyEv+0x3c>
  4deabc:	eb050193 	bl	61f110 <_ZN7Vehicle10CreateBodyEv>
  4deac0:	e28ddf73 	add	sp, sp, #460	; 0x1cc
  4deac4:	e28ddb01 	add	sp, sp, #1024	; 0x400
  4deac8:	ecbd8b10 	vldmia	sp!, {d8-d15}
  4deacc:	e8bd8ff0 	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
  4dead0:	e59f31bc 	ldr	r3, [pc, #444]	; 4dec94 <_ZN3Car10CreateBodyEv+0x200>
  4dead4:	e5900024 	ldr	r0, [r0, #36]
  4dead8:	e7973003 	ldr	r3, [r7, r3]
  4deadc:	e3500000 	cmp	r0, #0	; 0x0
  4deae0:	e5935000 	ldr	r5, [r3]
  4deae4:	0a00002b 	beq	4deb98 <_ZN3Car10CreateBodyEv+0x104>
  4deae8:	e5903000 	ldr	r3, [r0]
  4deaec:	e28d1e5b 	add	r1, sp, #1456	; 0x5b0
  4deaf0:	eddf7a77 	flds	s15, [pc, #476]
  4deaf4:	e2811004 	add	r1, r1, #4	; 0x4
  4deaf8:	ee172a90 	fmrs	r2, s15
  4deafc:	e59330a8 	ldr	r3, [r3, #168]
  4deb00:	e58d25bc 	str	r2, [sp, #1468]
  4deb04:	e58d25b4 	str	r2, [sp, #1460]
  4deb08:	e58d25b8 	str	r2, [sp, #1464]
  4deb0c:	e12fff33 	blx	r3
  4deb10:	e5940024 	ldr	r0, [r4, #36]
  4deb14:	e3500000 	cmp	r0, #0	; 0x0
  4deb18:	0a000451 	beq	4dfc64 <_ZN3Car10CreateBodyEv+0x11d0>
  4deb1c:	eef77a00 	fconsts	s15, #112
  4deb20:	e5903000 	ldr	r3, [r0]
  4deb24:	e28d1e5a 	add	r1, sp, #1440	; 0x5a0
  4deb28:	e2811008 	add	r1, r1, #8	; 0x8
  4deb2c:	e5933098 	ldr	r3, [r3, #152]
  4deb30:	ee179a90 	fmrs	r9, s15
  4deb34:	e58d95b0 	str	r9, [sp, #1456]
  4deb38:	e58d95a8 	str	r9, [sp, #1448]
  4deb3c:	e58d95ac 	str	r9, [sp, #1452]
  4deb40:	e12fff33 	blx	r3
  4deb44:	e5940024 	ldr	r0, [r4, #36]
  4deb48:	e3500000 	cmp	r0, #0	; 0x0
  4deb4c:	0a00044e 	beq	4dfc8c <_ZN3Car10CreateBodyEv+0x11f8>
  4deb50:	eddf7a5f 	flds	s15, [pc, #380]
  4deb54:	ee17aa90 	fmrs	sl, s15
  4deb58:	eef77a00 	fconsts	s15, #112
  4deb5c:	e5903000 	ldr	r3, [r0]
  4deb60:	e28d1e52 	add	r1, sp, #1312	; 0x520
  4deb64:	e281100c 	add	r1, r1, #12	; 0xc
  4deb68:	e59330a0 	ldr	r3, [r3, #160]
  4deb6c:	e58da534 	str	sl, [sp, #1332]
  4deb70:	e58da52c 	str	sl, [sp, #1324]
  4deb74:	e58da530 	str	sl, [sp, #1328]
  4deb78:	ee17ba90 	fmrs	fp, s15
  4deb7c:	e58db538 	str	fp, [sp, #1336]
  4deb80:	e12fff33 	blx	r3
  4deb84:	e5940024 	ldr	r0, [r4, #36]
  4deb88:	e3500000 	cmp	r0, #0	; 0x0
  4deb8c:	0a00042a 	beq	4dfc3c <_ZN3Car10CreateBodyEv+0x11a8>
  4deb90:	e3a01001 	mov	r1, #1	; 0x1
  4deb94:	eb06e859 	bl	698d00 <_ZN6glitch5scene10ISceneNode22updateAbsolutePositionEb>
  4deb98:	e594309c 	ldr	r3, [r4, #156]
  4deb9c:	e3a06001 	mov	r6, #1	; 0x1
  4deba0:	e3a08000 	mov	r8, #0	; 0x0
  4deba4:	e3530000 	cmp	r3, #0	; 0x0
  4deba8:	059430dc 	ldreq	r3, [r4, #220]
  4debac:	e1a00003 	mov	r0, r3
  4debb0:	e5933000 	ldr	r3, [r3]
  4debb4:	e1a0e00f 	mov	lr, pc
  4debb8:	e593f044 	ldr	pc, [r3, #68]
  4debbc:	ed9f7a3c 	flds	s14, [pc, #240]
  4debc0:	e28d1fee 	add	r1, sp, #952	; 0x3b8
  4debc4:	e3a03002 	mov	r3, #2	; 0x2
  4debc8:	edd06a02 	flds	s13, [r0, #8]
  4debcc:	edd07a05 	flds	s15, [r0, #20]
  4debd0:	ee869a87 	fdivs	s18, s13, s14
  4debd4:	ed90ba00 	flds	s22, [r0]
  4debd8:	edd0aa01 	flds	s21, [r0, #4]
  4debdc:	ed908a03 	flds	s16, [r0, #12]
  4debe0:	ed90aa04 	flds	s20, [r0, #16]
  4debe4:	e1a00005 	mov	r0, r5
  4debe8:	e58d33b8 	str	r3, [sp, #952]
  4debec:	e58d83e4 	str	r8, [sp, #996]
  4debf0:	e5cd63dc 	strb	r6, [sp, #988]
  4debf4:	e5cd63dd 	strb	r6, [sp, #989]
  4debf8:	e5cd83de 	strb	r8, [sp, #990]
  4debfc:	e5cd63e0 	strb	r6, [sp, #992]
  4dec00:	e5cd63df 	strb	r6, [sp, #991]
  4dec04:	eec78a87 	fdivs	s17, s15, s14
  4dec08:	eddf7a31 	flds	s15, [pc, #196]
  4dec0c:	edcd7af6 	fsts	s15, [sp, #984]
  4dec10:	edcd7aef 	fsts	s15, [sp, #956]
  4dec14:	edcd7af0 	fsts	s15, [sp, #960]
  4dec18:	edcd7af1 	fsts	s15, [sp, #964]
  4dec1c:	edcd7af2 	fsts	s15, [sp, #968]
  4dec20:	edcd7af3 	fsts	s15, [sp, #972]
  4dec24:	edcd7af4 	fsts	s15, [sp, #976]
  4dec28:	edcd7af5 	fsts	s15, [sp, #980]
  4dec2c:	ed8d9afb 	fsts	s18, [sp, #1004]
  4dec30:	eef77a00 	fconsts	s15, #112
  4dec34:	edcd8afc 	fsts	s17, [sp, #1008]
  4dec38:	edcd7afa 	fsts	s15, [sp, #1000]
  4dec3c:	eb12342e 	bl	96bcfc <_ZN7b2World10CreateBodyEPK9b2BodyDef>
  4dec40:	e59f1050 	ldr	r1, [pc, #80]	; 4dec98 <_ZN3Car10CreateBodyEv+0x204>
  4dec44:	e300214f 	movw	r2, #335	; 0x14f
  4dec48:	e1a03006 	mov	r3, r6
  4dec4c:	e08f1001 	add	r1, pc, r1
  4dec50:	e5840184 	str	r0, [r4, #388]
  4dec54:	e58080a4 	str	r8, [r0, #164]
  4dec58:	e3a000a0 	mov	r0, #160	; 0xa0
  4dec5c:	ebfab592 	bl	38c2ac <_Z11CustomAllocjPKcii>
  4dec60:	e59412dc 	ldr	r1, [r4, #732]
  4dec64:	e1a03006 	mov	r3, r6
  4dec68:	e5942184 	ldr	r2, [r4, #388]
  4dec6c:	e0811006 	add	r1, r1, r6
  4dec70:	e1a05000 	mov	r5, r0
  4dec74:	ebfbdfb2 	bl	3d6b44 <_ZN16PhysicAttributesC1EiP6b2Bodyb>
  4dec78:	e59432dc 	ldr	r3, [r4, #732]
  4dec7c:	e584502c 	str	r5, [r4, #44]
  4dec80:	e1530008 	cmp	r3, r8
  4dec84:	da00001c 	ble	4decfc <_ZN3Car10CreateBodyEv+0x268>
  4dec88:	e1a00005 	mov	r0, r5
  4dec8c:	ea000013 	b	4dece0 <_ZN3Car10CreateBodyEv+0x24c>
  4dec90:	009a69f4 	.word	0x009a69f4
  4dec94:	0000192c 	.word	0x0000192c
  4dec98:	00864bb0 	.word	0x00864bb0
  4dec9c:	000026a0 	.word	0x000026a0
  4deca0:	00001828 	.word	0x00001828
  4deca4:	0000084c 	.word	0x0000084c
  4deca8:	3fa66666 	.word	0x3fa66666
  4decac:	3c23d70a 	.word	0x3c23d70a
  4decb0:	3f19999a 	.word	0x3f19999a
  4decb4:	42c80000 	.word	0x42c80000
  4decb8:	3dcccccd 	.word	0x3dcccccd
  4decbc:	bfb5c28f 	.word	0xbfb5c28f
  4decc0:	c0066666 	.word	0xc0066666
  4decc4:	3f266666 	.word	0x3f266666
  4decc8:	3fb5c28f 	.word	0x3fb5c28f
  4deccc:	3f30a3d7 	.word	0x3f30a3d7
  4decd0:	3e4ccccd 	.word	0x3e4ccccd
  4decd4:	00000000 	.word	0x00000000
  4decd8:	3e99999a 	.word	0x3e99999a
  4decdc:	e594002c 	ldr	r0, [r4, #44]
  4dece0:	e2888001 	add	r8, r8, #1	; 0x1
  4dece4:	e3a02001 	mov	r2, #1	; 0x1
  4dece8:	e1a01008 	mov	r1, r8
  4decec:	ebfc08f1 	bl	3e10b8 <_ZN16PhysicAttributes13SetIsOnGroundEib>
  4decf0:	e59432dc 	ldr	r3, [r4, #732]
  4decf4:	e1530008 	cmp	r3, r8
  4decf8:	cafffff7 	bgt	4decdc <_ZN3Car10CreateBodyEv+0x248>
  4decfc:	ed5f7a14 	flds	s15, [pc, #-80]
  4ded00:	eec89a27 	fdivs	s19, s16, s15
  4ded04:	e28d6e59 	add	r6, sp, #1424	; 0x590
  4ded08:	e28d1e59 	add	r1, sp, #1424	; 0x590
  4ded0c:	e286600c 	add	r6, r6, #12	; 0xc
  4ded10:	e3a05000 	mov	r5, #0	; 0x0
  4ded14:	e1a00006 	mov	r0, r6
  4ded18:	ed5fba1e 	flds	s23, [pc, #-120]
  4ded1c:	ee1bea90 	fmrs	lr, s23
  4ded20:	e30fac9a 	movw	sl, #64666	; 0xfc9a
  4ded24:	e30fbc9e 	movw	fp, #64670	; 0xfc9e
  4ded28:	e34fafff 	movt	sl, #65535	; 0xffff
  4ded2c:	e34fbfff 	movt	fp, #65535	; 0xffff
  4ded30:	e28d8068 	add	r8, sp, #104	; 0x68
  4ded34:	ed1fca24 	flds	s24, [pc, #-144]
  4ded38:	ed1fea24 	flds	s28, [pc, #-144]
  4ded3c:	ed5fda23 	flds	s27, [pc, #-140]
  4ded40:	ed1ffa25 	flds	s30, [pc, #-148]
  4ded44:	eecaca27 	fdivs	s25, s20, s15
  4ded48:	ee8adaa7 	fdivs	s26, s21, s15
  4ded4c:	ee7ccae9 	fsubs	s25, s25, s19
  4ded50:	ee39da8d 	fadds	s26, s19, s26
  4ded54:	ee7afa6a 	fsubs	s31, s20, s21
  4ded58:	ed1faa29 	flds	s20, [pc, #-164]
  4ded5c:	ee1aca10 	fmrs	ip, s20
  4ded60:	ed5faa2a 	flds	s21, [pc, #-168]
  4ded64:	ee1a9a90 	fmrs	r9, s21
  4ded68:	ed5faa2b 	flds	s21, [pc, #-172]
  4ded6c:	ee388a4b 	fsubs	s16, s16, s22
  4ded70:	edc4faca 	fsts	s31, [r4, #808]
  4ded74:	ed1fba2d 	flds	s22, [pc, #-180]
  4ded78:	eeb4daec 	fcmpes	s26, s25
  4ded7c:	ed848acb 	fsts	s16, [r4, #812]
  4ded80:	ed1f8a2f 	flds	s16, [pc, #-188]
  4ded84:	e58de594 	str	lr, [sp, #1428]
  4ded88:	ee182a10 	fmrs	r2, s16
  4ded8c:	e58d559c 	str	r5, [sp, #1436]
  4ded90:	e58d2598 	str	r2, [sp, #1432]
  4ded94:	eef1fa10 	fmstat
  4ded98:	cef07a4d 	fcpysgt	s15, s26
  4ded9c:	e58d55a0 	str	r5, [sp, #1440]
  4deda0:	e58d55a4 	str	r5, [sp, #1444]
  4deda4:	e58dc590 	str	ip, [sp, #1424]
  4deda8:	ceb0da6c 	fcpysgt	s26, s25
  4dedac:	cef0ca67 	fcpysgt	s25, s15
  4dedb0:	ebfc5e93 	bl	3f6804 <_ZNSt6vectorIN6glitch4core8vector3dIfEE13GameAllocatorIS3_EE9push_backERKS3_>
  4dedb4:	e28d1d16 	add	r1, sp, #1408	; 0x580
  4dedb8:	e1a00006 	mov	r0, r6
  4dedbc:	e2811004 	add	r1, r1, #4	; 0x4
  4dedc0:	ee18ca10 	fmrs	ip, s16
  4dedc4:	ee1a3a10 	fmrs	r3, s20
  4dedc8:	e58dc58c 	str	ip, [sp, #1420]
  4dedcc:	e58d3584 	str	r3, [sp, #1412]
  4dedd0:	ed1faa42 	flds	s20, [pc, #-264]
  4dedd4:	e58d9588 	str	r9, [sp, #1416]
  4dedd8:	ebfc5e89 	bl	3f6804 <_ZNSt6vectorIN6glitch4core8vector3dIfEE13GameAllocatorIS3_EE9push_backERKS3_>
  4deddc:	e51fe148 	ldr	lr, [pc, #-328]	; 4dec9c <_ZN3Car10CreateBodyEv+0x208>
  4dede0:	e28d1e57 	add	r1, sp, #1392	; 0x570
  4dede4:	e1a00006 	mov	r0, r6
  4dede8:	e2811008 	add	r1, r1, #8	; 0x8
  4dedec:	ee1b2a10 	fmrs	r2, s22
  4dedf0:	e30f3cba 	movw	r3, #64698	; 0xfcba
  4dedf4:	e58de064 	str	lr, [sp, #100]
  4dedf8:	ee79ea8a 	fadds	s29, s19, s20
  4dedfc:	e58d957c 	str	r9, [sp, #1404]
  4dee00:	ee189a10 	fmrs	r9, s16
  4dee04:	e58d2578 	str	r2, [sp, #1400]
  4dee08:	ed1f8a4f 	flds	s16, [pc, #-316]
  4dee0c:	e58d3010 	str	r3, [sp, #16]
  4dee10:	e58d9580 	str	r9, [sp, #1408]
  4dee14:	ebfc5e7a 	bl	3f6804 <_ZNSt6vectorIN6glitch4core8vector3dIfEE13GameAllocatorIS3_EE9push_backERKS3_>
  4dee18:	e28d1e56 	add	r1, sp, #1376	; 0x560
  4dee1c:	e1a00006 	mov	r0, r6
  4dee20:	e281100c 	add	r1, r1, #12	; 0xc
  4dee24:	ee1bca10 	fmrs	ip, s22
  4dee28:	ee1b2a90 	fmrs	r2, s23
  4dee2c:	e30fecbe 	movw	lr, #64702	; 0xfcbe
  4dee30:	e30f3cda 	movw	r3, #64730	; 0xfcda
  4dee34:	e58dc56c 	str	ip, [sp, #1388]
  4dee38:	e58de018 	str	lr, [sp, #24]
  4dee3c:	e3a06001 	mov	r6, #1	; 0x1
  4dee40:	e58d2570 	str	r2, [sp, #1392]
  4dee44:	ed1fba5d 	flds	s22, [pc, #-372]
  4dee48:	e58d301c 	str	r3, [sp, #28]
  4dee4c:	eef7ba00 	fconsts	s23, #112
  4dee50:	e58d9574 	str	r9, [sp, #1396]
  4dee54:	ebfc5e6a 	bl	3f6804 <_ZNSt6vectorIN6glitch4core8vector3dIfEE13GameAllocatorIS3_EE9push_backERKS3_>
  4dee58:	e59d2064 	ldr	r2, [sp, #100]
  4dee5c:	e30f9cde 	movw	r9, #64734	; 0xfcde
  4dee60:	e51fc1c8 	ldr	ip, [pc, #-456]	; 4deca0 <_ZN3Car10CreateBodyEv+0x20c>
  4dee64:	e34f9fff 	movt	r9, #65535	; 0xffff
  4dee68:	e59de010 	ldr	lr, [sp, #16]
  4dee6c:	ed8d8a96 	fsts	s16, [sp, #600]
  4dee70:	e7973002 	ldr	r3, [r7, r2]
  4dee74:	e30f2cfc 	movw	r2, #64764	; 0xfcfc
  4dee78:	e59d0018 	ldr	r0, [sp, #24]
  4dee7c:	e34fefff 	movt	lr, #65535	; 0xffff
  4dee80:	e59d101c 	ldr	r1, [sp, #28]
  4dee84:	e2833008 	add	r3, r3, #8	; 0x8
  4dee88:	e58d9024 	str	r9, [sp, #36]
  4dee8c:	e30f9c9c 	movw	r9, #64668	; 0xfc9c
  4dee90:	e58d3008 	str	r3, [sp, #8]
  4dee94:	e34f9fff 	movt	r9, #65535	; 0xffff
  4dee98:	e58d3248 	str	r3, [sp, #584]
  4dee9c:	e28d3d17 	add	r3, sp, #1472	; 0x5c0
  4deea0:	e2833008 	add	r3, r3, #8	; 0x8
  4deea4:	e58dc00c 	str	ip, [sp, #12]
  4deea8:	e58de010 	str	lr, [sp, #16]
  4deeac:	e34f0fff 	movt	r0, #65535	; 0xffff
  4deeb0:	e34f1fff 	movt	r1, #65535	; 0xffff
  4deeb4:	e58d0018 	str	r0, [sp, #24]
  4deeb8:	e58d101c 	str	r1, [sp, #28]
  4deebc:	e30fccbc 	movw	ip, #64700	; 0xfcbc
  4deec0:	e30fecdc 	movw	lr, #64732	; 0xfcdc
  4deec4:	e30f0cfa 	movw	r0, #64762	; 0xfcfa
  4deec8:	e30f1cfe 	movw	r1, #64766	; 0xfcfe
  4deecc:	e58d9004 	str	r9, [sp, #4]
  4deed0:	e58d524c 	str	r5, [sp, #588]
  4deed4:	ed8d8a97 	fsts	s16, [sp, #604]
  4deed8:	e58d5250 	str	r5, [sp, #592]
  4deedc:	ed8daa95 	fsts	s20, [sp, #596]
  4deee0:	e34fcfff 	movt	ip, #65535	; 0xffff
  4deee4:	e34fefff 	movt	lr, #65535	; 0xffff
  4deee8:	e58dc014 	str	ip, [sp, #20]
  4deeec:	e34f0fff 	movt	r0, #65535	; 0xffff
  4deef0:	e58de020 	str	lr, [sp, #32]
  4deef4:	e3e0c000 	mvn	ip, #0	; 0x0
  4deef8:	e58d0028 	str	r0, [sp, #40]
  4deefc:	e34f1fff 	movt	r1, #65535	; 0xffff
  4def00:	e34f2fff 	movt	r2, #65535	; 0xffff
  4def04:	e58d1030 	str	r1, [sp, #48]
  4def08:	e58d202c 	str	r2, [sp, #44]
  4def0c:	e3a0e000 	mov	lr, #0	; 0x0
  4def10:	e18360ba 	strh	r6, [r3, sl]
  4def14:	e28d1e4d 	add	r1, sp, #1232	; 0x4d0
  4def18:	e183c0b9 	strh	ip, [r3, r9]
  4def1c:	e2811004 	add	r1, r1, #4	; 0x4
  4def20:	e18350bb 	strh	r5, [r3, fp]
  4def24:	ed8d8a9e 	fsts	s16, [sp, #632]
  4def28:	e59d0008 	ldr	r0, [sp, #8]
  4def2c:	ed8daa9d 	fsts	s20, [sp, #628]
  4def30:	e5cde260 	strb	lr, [sp, #608]
  4def34:	e28dee4b 	add	lr, sp, #1200	; 0x4b0
  4def38:	e58d526c 	str	r5, [sp, #620]
  4def3c:	e28ee004 	add	lr, lr, #4	; 0x4
  4def40:	e58d0268 	str	r0, [sp, #616]
  4def44:	e3a00000 	mov	r0, #0	; 0x0
  4def48:	e58d5270 	str	r5, [sp, #624]
  4def4c:	ed8d8a9f 	fsts	s16, [sp, #636]
  4def50:	e59d2010 	ldr	r2, [sp, #16]
  4def54:	e58d1034 	str	r1, [sp, #52]
  4def58:	e18360b2 	strh	r6, [r3, r2]
  4def5c:	e3a02004 	mov	r2, #4	; 0x4
  4def60:	e59d9014 	ldr	r9, [sp, #20]
  4def64:	e183c0b9 	strh	ip, [r3, r9]
  4def68:	e2889078 	add	r9, r8, #120	; 0x78
  4def6c:	e59dc018 	ldr	ip, [sp, #24]
  4def70:	e18350bc 	strh	r5, [r3, ip]
  4def74:	e288c0f0 	add	ip, r8, #240	; 0xf0
  4def78:	e59d1008 	ldr	r1, [sp, #8]
  4def7c:	ed8d8aa6 	fsts	s16, [sp, #664]
  4def80:	e58d9048 	str	r9, [sp, #72]
  4def84:	ed8d8aa7 	fsts	s16, [sp, #668]
  4def88:	e58dc04c 	str	ip, [sp, #76]
  4def8c:	e28dcd17 	add	ip, sp, #1472	; 0x5c0
  4def90:	e59d901c 	ldr	r9, [sp, #28]
  4def94:	e28cc008 	add	ip, ip, #8	; 0x8
  4def98:	e58de038 	str	lr, [sp, #56]
  4def9c:	ed8daaa5 	fsts	s20, [sp, #660]
  4defa0:	e5cd0280 	strb	r0, [sp, #640]
  4defa4:	e1a0300e 	mov	r3, lr
  4defa8:	e58d1288 	str	r1, [sp, #648]
  4defac:	e288ef5a 	add	lr, r8, #360	; 0x168
  4defb0:	e59d1034 	ldr	r1, [sp, #52]
  4defb4:	e1a00008 	mov	r0, r8
  4defb8:	e58d528c 	str	r5, [sp, #652]
  4defbc:	e58d5290 	str	r5, [sp, #656]
  4defc0:	e58de050 	str	lr, [sp, #80]
  4defc4:	e18c60b9 	strh	r6, [ip, r9]
  4defc8:	e3e09000 	mvn	r9, #0	; 0x0
  4defcc:	e59de020 	ldr	lr, [sp, #32]
  4defd0:	e18c90be 	strh	r9, [ip, lr]
  4defd4:	e59de024 	ldr	lr, [sp, #36]
  4defd8:	e18c50be 	strh	r5, [ip, lr]
  4defdc:	e3a0c000 	mov	ip, #0	; 0x0
  4defe0:	e59d9008 	ldr	r9, [sp, #8]
  4defe4:	e30feeea 	movw	lr, #65258	; 0xfeea
  4defe8:	e5cdc2a0 	strb	ip, [sp, #672]
  4defec:	e30fcee6 	movw	ip, #65254	; 0xfee6
  4deff0:	e34fcfff 	movt	ip, #65535	; 0xffff
  4deff4:	e58d52ac 	str	r5, [sp, #684]
  4deff8:	e58d92a8 	str	r9, [sp, #680]
  4deffc:	e34fefff 	movt	lr, #65535	; 0xffff
  4df000:	e58dc03c 	str	ip, [sp, #60]
  4df004:	e28dce47 	add	ip, sp, #1136	; 0x470
  4df008:	e58de044 	str	lr, [sp, #68]
  4df00c:	e28ded0d 	add	lr, sp, #832	; 0x340
  4df010:	e58d52b0 	str	r5, [sp, #688]
  4df014:	e28cc004 	add	ip, ip, #4	; 0x4
  4df018:	e58de054 	str	lr, [sp, #84]
  4df01c:	e28dee45 	add	lr, sp, #1104	; 0x450
  4df020:	e59d900c 	ldr	r9, [sp, #12]
  4df024:	e28ee004 	add	lr, lr, #4	; 0x4
  4df028:	e58de05c 	str	lr, [sp, #92]
  4df02c:	ed8d8aae 	fsts	s16, [sp, #696]
  4df030:	e59de028 	ldr	lr, [sp, #40]
  4df034:	ed8d8aaf 	fsts	s16, [sp, #700]
  4df038:	e7979009 	ldr	r9, [r7, r9]
  4df03c:	ed8daaad 	fsts	s20, [sp, #692]
  4df040:	e58dc058 	str	ip, [sp, #88]
  4df044:	e30fcee8 	movw	ip, #65256	; 0xfee8
  4df048:	e2899008 	add	r9, r9, #8	; 0x8
  4df04c:	e58d900c 	str	r9, [sp, #12]
  4df050:	e28d9d17 	add	r9, sp, #1472	; 0x5c0
  4df054:	e58dc040 	str	ip, [sp, #64]
  4df058:	e2899008 	add	r9, r9, #8	; 0x8
  4df05c:	e18960be 	strh	r6, [r9, lr]
  4df060:	e3e0e000 	mvn	lr, #0	; 0x0
  4df064:	e59dc02c 	ldr	ip, [sp, #44]
  4df068:	e189e0bc 	strh	lr, [r9, ip]
  4df06c:	e59dc030 	ldr	ip, [sp, #48]
  4df070:	e18950bc 	strh	r5, [r9, ip]
  4df074:	e3a09000 	mov	r9, #0	; 0x0
  4df078:	e59dc00c 	ldr	ip, [sp, #12]
  4df07c:	ed8d8a1d 	fsts	s16, [sp, #116]
  4df080:	e59de040 	ldr	lr, [sp, #64]
  4df084:	ed8d8a1e 	fsts	s16, [sp, #120]
  4df088:	e5cd92c0 	strb	r9, [sp, #704]
  4df08c:	ed8d8a3b 	fsts	s16, [sp, #236]
  4df090:	e34fefff 	movt	lr, #65535	; 0xffff
  4df094:	e58dc068 	str	ip, [sp, #104]
  4df098:	e58de040 	str	lr, [sp, #64]
  4df09c:	ed8d8a3c 	fsts	s16, [sp, #240]
  4df0a0:	e28defb2 	add	lr, sp, #712	; 0x2c8
  4df0a4:	e58d50dc 	str	r5, [sp, #220]
  4df0a8:	e58de060 	str	lr, [sp, #96]
  4df0ac:	ed8dca1c 	fsts	s24, [sp, #112]
  4df0b0:	e58dc0e0 	str	ip, [sp, #224]
  4df0b4:	ed8dca3a 	fsts	s24, [sp, #232]
  4df0b8:	e58d5154 	str	r5, [sp, #340]
  4df0bc:	e58dc158 	str	ip, [sp, #344]
  4df0c0:	e58d606c 	str	r6, [sp, #108]
  4df0c4:	e58d60e4 	str	r6, [sp, #228]
  4df0c8:	e58d615c 	str	r6, [sp, #348]
  4df0cc:	ed8d8a59 	fsts	s16, [sp, #356]
  4df0d0:	e58d51cc 	str	r5, [sp, #460]
  4df0d4:	ed8d8a5a 	fsts	s16, [sp, #360]
  4df0d8:	e58dc1d0 	str	ip, [sp, #464]
  4df0dc:	ed8d8a77 	fsts	s16, [sp, #476]
  4df0e0:	e58d5244 	str	r5, [sp, #580]
  4df0e4:	ed8d8a78 	fsts	s16, [sp, #480]
  4df0e8:	e59dc59c 	ldr	ip, [sp, #1436]
  4df0ec:	ed8dca58 	fsts	s24, [sp, #352]
  4df0f0:	e58d61d4 	str	r6, [sp, #468]
  4df0f4:	ed8dca76 	fsts	s24, [sp, #472]
  4df0f8:	ed9c6a01 	flds	s12, [ip, #4]
  4df0fc:	ee765a6a 	fsubs	s11, s12, s21
  4df100:	ed9c7a02 	flds	s14, [ip, #8]
  4df104:	ed9c5a00 	flds	s10, [ip]
  4df108:	ee366a2a 	fadds	s12, s12, s21
  4df10c:	ee15ca90 	fmrs	ip, s11
  4df110:	e58dc4e8 	str	ip, [sp, #1256]
  4df114:	ee364a08 	fadds	s8, s12, s16
  4df118:	ee754a88 	fadds	s9, s11, s16
  4df11c:	ee777a6d 	fsubs	s15, s14, s27
  4df120:	ee756a0b 	fadds	s13, s10, s22
  4df124:	ee377a0e 	fadds	s14, s14, s28
  4df128:	ee16ea90 	fmrs	lr, s13
  4df12c:	e58de4ec 	str	lr, [sp, #1260]
  4df130:	ee17ea90 	fmrs	lr, s15
  4df134:	e58de4d0 	str	lr, [sp, #1232]
  4df138:	ee355a4b 	fsubs	s10, s10, s22
  4df13c:	ee17ea10 	fmrs	lr, s14
  4df140:	ee17ca10 	fmrs	ip, s14
  4df144:	e58de4b4 	str	lr, [sp, #1204]
  4df148:	e58dc4c0 	str	ip, [sp, #1216]
  4df14c:	ee16ca90 	fmrs	ip, s13
  4df150:	e58de4b8 	str	lr, [sp, #1208]
  4df154:	e58dc4e4 	str	ip, [sp, #1252]
  4df158:	ee17ca90 	fmrs	ip, s15
  4df15c:	e58de4bc 	str	lr, [sp, #1212]
  4df160:	e58dc4c4 	str	ip, [sp, #1220]
  4df164:	e58dc4c8 	str	ip, [sp, #1224]
  4df168:	e58dc4cc 	str	ip, [sp, #1228]
  4df16c:	ee159a10 	fmrs	r9, s10
  4df170:	e58d94d4 	str	r9, [sp, #1236]
  4df174:	e58d94dc 	str	r9, [sp, #1244]
  4df178:	ee149a10 	fmrs	r9, s8
  4df17c:	e58d94f0 	str	r9, [sp, #1264]
  4df180:	ee169a10 	fmrs	r9, s12
  4df184:	e58d94d8 	str	r9, [sp, #1240]
  4df188:	ee149a90 	fmrs	r9, s9
  4df18c:	e58d94e0 	str	r9, [sp, #1248]
  4df190:	eb122492 	bl	9683e0 <_ZN14b2PolygonShape3SetEPK6b2Vec2iPKf>
  4df194:	e28d2d17 	add	r2, sp, #1472	; 0x5c0
  4df198:	e594c02c 	ldr	ip, [r4, #44]
  4df19c:	e2822008 	add	r2, r2, #8	; 0x8
  4df1a0:	ed8d8a96 	fsts	s16, [sp, #600]
  4df1a4:	edcdba97 	fsts	s23, [sp, #604]
  4df1a8:	e59d0048 	ldr	r0, [sp, #72]
  4df1ac:	e59d1034 	ldr	r1, [sp, #52]
  4df1b0:	e3a0e008 	mov	lr, #8	; 0x8
  4df1b4:	e182e0ba 	strh	lr, [r2, sl]
  4df1b8:	e28dad17 	add	sl, sp, #1472	; 0x5c0
  4df1bc:	e59d3004 	ldr	r3, [sp, #4]
  4df1c0:	e3e09000 	mvn	r9, #0	; 0x0
  4df1c4:	e28aa008 	add	sl, sl, #8	; 0x8
  4df1c8:	e18290b3 	strh	r9, [r2, r3]
  4df1cc:	e3a02004 	mov	r2, #4	; 0x4
  4df1d0:	e59cc000 	ldr	ip, [ip]
  4df1d4:	e59d3038 	ldr	r3, [sp, #56]
  4df1d8:	e08cc006 	add	ip, ip, r6
  4df1dc:	e18ac0bb 	strh	ip, [sl, fp]
  4df1e0:	e59dc59c 	ldr	ip, [sp, #1436]
  4df1e4:	e58d824c 	str	r8, [sp, #588]
  4df1e8:	ed9c6a03 	flds	s12, [ip, #12]
  4df1ec:	e28cc00c 	add	ip, ip, #12	; 0xc
  4df1f0:	ed9c5a01 	flds	s10, [ip, #4]
  4df1f4:	eddc7a02 	flds	s15, [ip, #8]
  4df1f8:	ee756a6a 	fsubs	s13, s10, s21
  4df1fc:	ee377aed 	fsubs	s14, s15, s27
  4df200:	ee16ba90 	fmrs	fp, s13
  4df204:	e58db4e8 	str	fp, [sp, #1256]
  4df208:	ee355a2a 	fadds	s10, s10, s21
  4df20c:	ee17ea10 	fmrs	lr, s14
  4df210:	e58de4d0 	str	lr, [sp, #1232]
  4df214:	e58de4c4 	str	lr, [sp, #1220]
  4df218:	e58de4c8 	str	lr, [sp, #1224]
  4df21c:	e58de4cc 	str	lr, [sp, #1228]
  4df220:	ee765a0b 	fadds	s11, s12, s22
  4df224:	ee15ca10 	fmrs	ip, s10
  4df228:	e58dc4d8 	str	ip, [sp, #1240]
  4df22c:	ee367a4b 	fsubs	s14, s12, s22
  4df230:	ee159a90 	fmrs	r9, s11
  4df234:	e58d94ec 	str	r9, [sp, #1260]
  4df238:	e58d94e4 	str	r9, [sp, #1252]
  4df23c:	e28d9d17 	add	r9, sp, #1472	; 0x5c0
  4df240:	e2899008 	add	r9, r9, #8	; 0x8
  4df244:	ee355a08 	fadds	s10, s10, s16
  4df248:	ee17ca10 	fmrs	ip, s14
  4df24c:	e58dc4dc 	str	ip, [sp, #1244]
  4df250:	e58dc4d4 	str	ip, [sp, #1236]
  4df254:	ee777a8e 	fadds	s15, s15, s28
  4df258:	ee15aa10 	fmrs	sl, s10
  4df25c:	e58da4f0 	str	sl, [sp, #1264]
  4df260:	ee766a88 	fadds	s13, s13, s16
  4df264:	ee17ba90 	fmrs	fp, s15
  4df268:	e58db4c0 	str	fp, [sp, #1216]
  4df26c:	e58db4b4 	str	fp, [sp, #1204]
  4df270:	e58db4b8 	str	fp, [sp, #1208]
  4df274:	e58db4bc 	str	fp, [sp, #1212]
  4df278:	e3e0b000 	mvn	fp, #0	; 0x0
  4df27c:	ee16ea90 	fmrs	lr, s13
  4df280:	e58de4e0 	str	lr, [sp, #1248]
  4df284:	eb122455 	bl	9683e0 <_ZN14b2PolygonShape3SetEPK6b2Vec2iPKf>
  4df288:	e59d2010 	ldr	r2, [sp, #16]
  4df28c:	e594c02c 	ldr	ip, [r4, #44]
  4df290:	e3a03008 	mov	r3, #8	; 0x8
  4df294:	ed8d8a9e 	fsts	s16, [sp, #632]
  4df298:	edcdba9f 	fsts	s23, [sp, #636]
  4df29c:	e59d004c 	ldr	r0, [sp, #76]
  4df2a0:	e59d1034 	ldr	r1, [sp, #52]
  4df2a4:	e18930b2 	strh	r3, [r9, r2]
  4df2a8:	e3a02004 	mov	r2, #4	; 0x4
  4df2ac:	e59da014 	ldr	sl, [sp, #20]
  4df2b0:	e189b0ba 	strh	fp, [r9, sl]
  4df2b4:	e59de018 	ldr	lr, [sp, #24]
  4df2b8:	e59cc000 	ldr	ip, [ip]
  4df2bc:	e59d3038 	ldr	r3, [sp, #56]
  4df2c0:	e08cc006 	add	ip, ip, r6
  4df2c4:	e189c0be 	strh	ip, [r9, lr]
  4df2c8:	e59d9048 	ldr	r9, [sp, #72]
  4df2cc:	e59dc59c 	ldr	ip, [sp, #1436]
  4df2d0:	e58d926c 	str	r9, [sp, #620]
  4df2d4:	ed9c6a06 	flds	s12, [ip, #24]
  4df2d8:	e28cc018 	add	ip, ip, #24	; 0x18
  4df2dc:	ed9c5a01 	flds	s10, [ip, #4]
  4df2e0:	eddc7a02 	flds	s15, [ip, #8]
  4df2e4:	ee756a6a 	fsubs	s13, s10, s21
  4df2e8:	ee377aed 	fsubs	s14, s15, s27
  4df2ec:	ee16aa90 	fmrs	sl, s13
  4df2f0:	e58da4e8 	str	sl, [sp, #1256]
  4df2f4:	ee355a2a 	fadds	s10, s10, s21
  4df2f8:	ee17ca10 	fmrs	ip, s14
  4df2fc:	e58dc4d0 	str	ip, [sp, #1232]
  4df300:	e58dc4c4 	str	ip, [sp, #1220]
  4df304:	e58dc4c8 	str	ip, [sp, #1224]
  4df308:	e58dc4cc 	str	ip, [sp, #1228]
  4df30c:	ee765a0b 	fadds	s11, s12, s22
  4df310:	ee15ba10 	fmrs	fp, s10
  4df314:	e58db4d8 	str	fp, [sp, #1240]
  4df318:	ee355a08 	fadds	s10, s10, s16
  4df31c:	ee15ea90 	fmrs	lr, s11
  4df320:	e58de4ec 	str	lr, [sp, #1260]
  4df324:	e58de4e4 	str	lr, [sp, #1252]
  4df328:	ee367a4b 	fsubs	s14, s12, s22
  4df32c:	ee159a10 	fmrs	r9, s10
  4df330:	e58d94f0 	str	r9, [sp, #1264]
  4df334:	ee777a8e 	fadds	s15, s15, s28
  4df338:	ee17ba10 	fmrs	fp, s14
  4df33c:	e58db4dc 	str	fp, [sp, #1244]
  4df340:	ee766a88 	fadds	s13, s13, s16
  4df344:	ee17aa90 	fmrs	sl, s15
  4df348:	e58da4c0 	str	sl, [sp, #1216]
  4df34c:	e58da4b4 	str	sl, [sp, #1204]
  4df350:	e58da4b8 	str	sl, [sp, #1208]
  4df354:	e58da4bc 	str	sl, [sp, #1212]
  4df358:	e3e0a000 	mvn	sl, #0	; 0x0
  4df35c:	e58db4d4 	str	fp, [sp, #1236]
  4df360:	ee16ca90 	fmrs	ip, s13
  4df364:	e58dc4e0 	str	ip, [sp, #1248]
  4df368:	eb12241c 	bl	9683e0 <_ZN14b2PolygonShape3SetEPK6b2Vec2iPKf>
  4df36c:	e59de01c 	ldr	lr, [sp, #28]
  4df370:	e28d2d17 	add	r2, sp, #1472	; 0x5c0
  4df374:	e594c02c 	ldr	ip, [r4, #44]
  4df378:	e2822008 	add	r2, r2, #8	; 0x8
  4df37c:	ed8d8aa6 	fsts	s16, [sp, #664]
  4df380:	edcdbaa7 	fsts	s23, [sp, #668]
  4df384:	e59d1034 	ldr	r1, [sp, #52]
  4df388:	e59d3038 	ldr	r3, [sp, #56]
  4df38c:	e3a00008 	mov	r0, #8	; 0x8
  4df390:	e18200be 	strh	r0, [r2, lr]
  4df394:	e28ded17 	add	lr, sp, #1472	; 0x5c0
  4df398:	e59d9020 	ldr	r9, [sp, #32]
  4df39c:	e28ee008 	add	lr, lr, #8	; 0x8
  4df3a0:	e182a0b9 	strh	sl, [r2, r9]
  4df3a4:	e3a02004 	mov	r2, #4	; 0x4
  4df3a8:	e59db024 	ldr	fp, [sp, #36]
  4df3ac:	e59cc000 	ldr	ip, [ip]
  4df3b0:	e59d0050 	ldr	r0, [sp, #80]
  4df3b4:	e08cc006 	add	ip, ip, r6
  4df3b8:	e18ec0bb 	strh	ip, [lr, fp]
  4df3bc:	e59d904c 	ldr	r9, [sp, #76]
  4df3c0:	e59dc59c 	ldr	ip, [sp, #1436]
  4df3c4:	e58d928c 	str	r9, [sp, #652]
  4df3c8:	ed9c7a09 	flds	s14, [ip, #36]
  4df3cc:	e28cc024 	add	ip, ip, #36	; 0x24
  4df3d0:	eddc6a01 	flds	s13, [ip, #4]
  4df3d4:	ee767aea 	fsubs	s15, s13, s21
  4df3d8:	ed9c6a02 	flds	s12, [ip, #8]
  4df3dc:	ee76aaaa 	fadds	s21, s13, s21
  4df3e0:	ee17aa90 	fmrs	sl, s15
  4df3e4:	e58da4e8 	str	sl, [sp, #1256]
  4df3e8:	ee76da6d 	fsubs	s27, s12, s27
  4df3ec:	ee1aba90 	fmrs	fp, s21
  4df3f0:	e58db4d8 	str	fp, [sp, #1240]
  4df3f4:	ee36ea0e 	fadds	s28, s12, s28
  4df3f8:	ee1dca90 	fmrs	ip, s27
  4df3fc:	e58dc4d0 	str	ip, [sp, #1232]
  4df400:	e58dc4c4 	str	ip, [sp, #1220]
  4df404:	e58dc4c8 	str	ip, [sp, #1224]
  4df408:	e58dc4cc 	str	ip, [sp, #1228]
  4df40c:	ee776a0b 	fadds	s13, s14, s22
  4df410:	ee1e9a10 	fmrs	r9, s28
  4df414:	e58d94c0 	str	r9, [sp, #1216]
  4df418:	e58d94b4 	str	r9, [sp, #1204]
  4df41c:	e58d94b8 	str	r9, [sp, #1208]
  4df420:	e58d94bc 	str	r9, [sp, #1212]
  4df424:	e3e09000 	mvn	r9, #0	; 0x0
  4df428:	ee37ba4b 	fsubs	s22, s14, s22
  4df42c:	ee16ea90 	fmrs	lr, s13
  4df430:	e58de4ec 	str	lr, [sp, #1260]
  4df434:	e58de4e4 	str	lr, [sp, #1252]
  4df438:	ee777a88 	fadds	s15, s15, s16
  4df43c:	ee1bba10 	fmrs	fp, s22
  4df440:	e58db4dc 	str	fp, [sp, #1244]
  4df444:	ee7aaa88 	fadds	s21, s21, s16
  4df448:	ee17ca90 	fmrs	ip, s15
  4df44c:	ee1aaa90 	fmrs	sl, s21
  4df450:	e58da4f0 	str	sl, [sp, #1264]
  4df454:	e58db4d4 	str	fp, [sp, #1236]
  4df458:	e28dbd17 	add	fp, sp, #1472	; 0x5c0
  4df45c:	e58dc4e0 	str	ip, [sp, #1248]
  4df460:	eb1223de 	bl	9683e0 <_ZN14b2PolygonShape3SetEPK6b2Vec2iPKf>
  4df464:	e59de028 	ldr	lr, [sp, #40]
  4df468:	e28d1d17 	add	r1, sp, #1472	; 0x5c0
  4df46c:	e2811008 	add	r1, r1, #8	; 0x8
  4df470:	e594c02c 	ldr	ip, [r4, #44]
  4df474:	e59d305c 	ldr	r3, [sp, #92]
  4df478:	ed8d8aae 	fsts	s16, [sp, #696]
  4df47c:	edcdbaaf 	fsts	s23, [sp, #700]
  4df480:	e3a00008 	mov	r0, #8	; 0x8
  4df484:	e18100be 	strh	r0, [r1, lr]
  4df488:	e28bb008 	add	fp, fp, #8	; 0x8
  4df48c:	e59d202c 	ldr	r2, [sp, #44]
  4df490:	eef17a69 	fnegs	s15, s19
  4df494:	e18190b2 	strh	r9, [r1, r2]
  4df498:	e3a02004 	mov	r2, #4	; 0x4
  4df49c:	e59da030 	ldr	sl, [sp, #48]
  4df4a0:	e59cc000 	ldr	ip, [ip]
  4df4a4:	e59d0054 	ldr	r0, [sp, #84]
  4df4a8:	e59d1058 	ldr	r1, [sp, #88]
  4df4ac:	e08cc006 	add	ip, ip, r6
  4df4b0:	e18bc0ba 	strh	ip, [fp, sl]
  4df4b4:	e59dc050 	ldr	ip, [sp, #80]
  4df4b8:	e59de040 	ldr	lr, [sp, #64]
  4df4bc:	e59da044 	ldr	sl, [sp, #68]
  4df4c0:	e58dc2ac 	str	ip, [sp, #684]
  4df4c4:	e18b90be 	strh	r9, [fp, lr]
  4df4c8:	ee1aea10 	fmrs	lr, s20
  4df4cc:	e59d903c 	ldr	r9, [sp, #60]
  4df4d0:	e18b50ba 	strh	r5, [fp, sl]
  4df4d4:	e3a0a000 	mov	sl, #0	; 0x0
  4df4d8:	e59dc008 	ldr	ip, [sp, #8]
  4df4dc:	e18b60b9 	strh	r6, [fp, r9]
  4df4e0:	ee17ba90 	fmrs	fp, s15
  4df4e4:	e58db48c 	str	fp, [sp, #1164]
  4df4e8:	ee189a10 	fmrs	r9, s16
  4df4ec:	e58db474 	str	fp, [sp, #1140]
  4df4f0:	e59db00c 	ldr	fp, [sp, #12]
  4df4f4:	e58dc494 	str	ip, [sp, #1172]
  4df4f8:	ee1dca10 	fmrs	ip, s26
  4df4fc:	e58d5498 	str	r5, [sp, #1176]
  4df500:	e58d549c 	str	r5, [sp, #1180]
  4df504:	e58de4a0 	str	lr, [sp, #1184]
  4df508:	ee19ea90 	fmrs	lr, s19
  4df50c:	e58d94a4 	str	r9, [sp, #1188]
  4df510:	e58d94a8 	str	r9, [sp, #1192]
  4df514:	ee1c9a90 	fmrs	r9, s25
  4df518:	e5cda4ac 	strb	sl, [sp, #1196]
  4df51c:	ee18aa90 	fmrs	sl, s17
  4df520:	e58db340 	str	fp, [sp, #832]
  4df524:	ee19ba10 	fmrs	fp, s18
  4df528:	e58d6344 	str	r6, [sp, #836]
  4df52c:	ed8d8ad3 	fsts	s16, [sp, #844]
  4df530:	e58d53b4 	str	r5, [sp, #948]
  4df534:	ed8d8ad4 	fsts	s16, [sp, #848]
  4df538:	e58dc478 	str	ip, [sp, #1144]
  4df53c:	ed8dcad2 	fsts	s24, [sp, #840]
  4df540:	e58de47c 	str	lr, [sp, #1148]
  4df544:	e58dc480 	str	ip, [sp, #1152]
  4df548:	e58de484 	str	lr, [sp, #1156]
  4df54c:	e58d9488 	str	r9, [sp, #1160]
  4df550:	e58d9490 	str	r9, [sp, #1168]
  4df554:	e3e09000 	mvn	r9, #0	; 0x0
  4df558:	e58da454 	str	sl, [sp, #1108]
  4df55c:	e58da458 	str	sl, [sp, #1112]
  4df560:	e58da45c 	str	sl, [sp, #1116]
  4df564:	e58da460 	str	sl, [sp, #1120]
  4df568:	e30fae8a 	movw	sl, #65162	; 0xfe8a
  4df56c:	e58db464 	str	fp, [sp, #1124]
  4df570:	e34fafff 	movt	sl, #65535	; 0xffff
  4df574:	e58db468 	str	fp, [sp, #1128]
  4df578:	e58db46c 	str	fp, [sp, #1132]
  4df57c:	e58db470 	str	fp, [sp, #1136]
  4df580:	eb122396 	bl	9683e0 <_ZN14b2PolygonShape3SetEPK6b2Vec2iPKf>
  4df584:	eef67a00 	fconsts	s15, #96
  4df588:	e594202c 	ldr	r2, [r4, #44]
  4df58c:	e59dc03c 	ldr	ip, [sp, #60]
  4df590:	e28d0d17 	add	r0, sp, #1472	; 0x5c0
  4df594:	e59d1040 	ldr	r1, [sp, #64]
  4df598:	e2800008 	add	r0, r0, #8	; 0x8
  4df59c:	e28dbe4b 	add	fp, sp, #1200	; 0x4b0
  4df5a0:	e3a0e008 	mov	lr, #8	; 0x8
  4df5a4:	e24bb002 	sub	fp, fp, #2	; 0x2
  4df5a8:	e180e0bc 	strh	lr, [r0, ip]
  4df5ac:	e18090b1 	strh	r9, [r0, r1]
  4df5b0:	ee18ea10 	fmrs	lr, s16
  4df5b4:	e58db014 	str	fp, [sp, #20]
  4df5b8:	ee1bba90 	fmrs	fp, s23
  4df5bc:	e58de4a4 	str	lr, [sp, #1188]
  4df5c0:	e30fee88 	movw	lr, #65160	; 0xfe88
  4df5c4:	e58db4a8 	str	fp, [sp, #1192]
  4df5c8:	e34fefff 	movt	lr, #65535	; 0xffff
  4df5cc:	e5922000 	ldr	r2, [r2]
  4df5d0:	e30fce86 	movw	ip, #65158	; 0xfe86
  4df5d4:	e59d1014 	ldr	r1, [sp, #20]
  4df5d8:	e34fcfff 	movt	ip, #65535	; 0xffff
  4df5dc:	e51f3940 	ldr	r3, [pc, #-2368]	; 4deca4 <_ZN3Car10CreateBodyEv+0x210>
  4df5e0:	e3e0b000 	mvn	fp, #0	; 0x0
  4df5e4:	e58d2010 	str	r2, [sp, #16]
  4df5e8:	ee172a90 	fmrs	r2, s15
  4df5ec:	e58426fc 	str	r2, [r4, #1788]
  4df5f0:	e28d0e45 	add	r0, sp, #1104	; 0x450
  4df5f4:	e59d9054 	ldr	r9, [sp, #84]
  4df5f8:	e3a02006 	mov	r2, #6	; 0x6
  4df5fc:	e7973003 	ldr	r3, [r7, r3]
  4df600:	e2400002 	sub	r0, r0, #2	; 0x2
  4df604:	e58d5438 	str	r5, [sp, #1080]
  4df608:	e58d9498 	str	r9, [sp, #1176]
  4df60c:	e28d9d17 	add	r9, sp, #1472	; 0x5c0
  4df610:	e2899008 	add	r9, r9, #8	; 0x8
  4df614:	e58d543c 	str	r5, [sp, #1084]
  4df618:	e58d5514 	str	r5, [sp, #1300]
  4df61c:	e189b0be 	strh	fp, [r9, lr]
  4df620:	e28dbd17 	add	fp, sp, #1472	; 0x5c0
  4df624:	e59de044 	ldr	lr, [sp, #68]
  4df628:	e28bb008 	add	fp, fp, #8	; 0x8
  4df62c:	e18960bc 	strh	r6, [r9, ip]
  4df630:	e2839008 	add	r9, r3, #8	; 0x8
  4df634:	e59dc010 	ldr	ip, [sp, #16]
  4df638:	e18b50ba 	strh	r5, [fp, sl]
  4df63c:	ee1aaa10 	fmrs	sl, s20
  4df640:	e08c3006 	add	r3, ip, r6
  4df644:	e18b30be 	strh	r3, [fp, lr]
  4df648:	e59d3008 	ldr	r3, [sp, #8]
  4df64c:	ee18ca10 	fmrs	ip, s16
  4df650:	ee1bea90 	fmrs	lr, s23
  4df654:	e58dc518 	str	ip, [sp, #1304]
  4df658:	e58dc51c 	str	ip, [sp, #1308]
  4df65c:	e3a0b000 	mov	fp, #0	; 0x0
  4df660:	e58d3434 	str	r3, [sp, #1076]
  4df664:	e58dc520 	str	ip, [sp, #1312]
  4df668:	e58de448 	str	lr, [sp, #1096]
  4df66c:	e58da440 	str	sl, [sp, #1088]
  4df670:	e28dad17 	add	sl, sp, #1472	; 0x5c0
  4df674:	e5cdb44c 	strb	fp, [sp, #1100]
  4df678:	e28aa008 	add	sl, sl, #8	; 0x8
  4df67c:	e58d9510 	str	r9, [sp, #1296]
  4df680:	e3e0b000 	mvn	fp, #0	; 0x0
  4df684:	e58dc444 	str	ip, [sp, #1092]
  4df688:	ebfa4649 	bl	370fb4 <_ZN3glf11GlobalsBaseD1Ev-0x594>
  4df68c:	e30fce68 	movw	ip, #65128	; 0xfe68
  4df690:	e30fee66 	movw	lr, #65126	; 0xfe66
  4df694:	e34fcfff 	movt	ip, #65535	; 0xffff
  4df698:	e30f3e6a 	movw	r3, #65130	; 0xfe6a
  4df69c:	e34fefff 	movt	lr, #65535	; 0xffff
  4df6a0:	e34f3fff 	movt	r3, #65535	; 0xffff
  4df6a4:	e18ab0bc 	strh	fp, [sl, ip]
  4df6a8:	ee1bca90 	fmrs	ip, s23
  4df6ac:	e58dc428 	str	ip, [sp, #1064]
  4df6b0:	e28d0e43 	add	r0, sp, #1072	; 0x430
  4df6b4:	e59dc008 	ldr	ip, [sp, #8]
  4df6b8:	e3a02006 	mov	r2, #6	; 0x6
  4df6bc:	e18a50b3 	strh	r5, [sl, r3]
  4df6c0:	e2400002 	sub	r0, r0, #2	; 0x2
  4df6c4:	e18a60be 	strh	r6, [sl, lr]
  4df6c8:	e28d3e51 	add	r3, sp, #1296	; 0x510
  4df6cc:	e59d1014 	ldr	r1, [sp, #20]
  4df6d0:	ee1eea90 	fmrs	lr, s29
  4df6d4:	e58d94f4 	str	r9, [sp, #1268]
  4df6d8:	ee19aa10 	fmrs	sl, s18
  4df6dc:	e58d3438 	str	r3, [sp, #1080]
  4df6e0:	ee1c9a90 	fmrs	r9, s25
  4df6e4:	ee183a10 	fmrs	r3, s16
  4df6e8:	e58de518 	str	lr, [sp, #1304]
  4df6ec:	e58d351c 	str	r3, [sp, #1308]
  4df6f0:	ee1aea10 	fmrs	lr, s20
  4df6f4:	e3a03000 	mov	r3, #0	; 0x0
  4df6f8:	e58d9520 	str	r9, [sp, #1312]
  4df6fc:	e58da524 	str	sl, [sp, #1316]
  4df700:	ee189a10 	fmrs	r9, s16
  4df704:	ee18ba90 	fmrs	fp, s17
  4df708:	e58dc414 	str	ip, [sp, #1044]
  4df70c:	e58db528 	str	fp, [sp, #1320]
  4df710:	e30fae4a 	movw	sl, #65098	; 0xfe4a
  4df714:	e58d5418 	str	r5, [sp, #1048]
  4df718:	e28dbd17 	add	fp, sp, #1472	; 0x5c0
  4df71c:	e58d541c 	str	r5, [sp, #1052]
  4df720:	e28bb008 	add	fp, fp, #8	; 0x8
  4df724:	e58de420 	str	lr, [sp, #1056]
  4df728:	e34fafff 	movt	sl, #65535	; 0xffff
  4df72c:	e5cd342c 	strb	r3, [sp, #1068]
  4df730:	e58d54f8 	str	r5, [sp, #1272]
  4df734:	e58d94fc 	str	r9, [sp, #1276]
  4df738:	e58d9500 	str	r9, [sp, #1280]
  4df73c:	e58d9504 	str	r9, [sp, #1284]
  4df740:	e58d9424 	str	r9, [sp, #1060]
  4df744:	ebfa461a 	bl	370fb4 <_ZN3glf11GlobalsBaseD1Ev-0x594>
  4df748:	eddf7af8 	flds	s15, [pc, #992]
  4df74c:	ee7ffaa7 	fadds	s31, s31, s15
  4df750:	e30fee46 	movw	lr, #65094	; 0xfe46
  4df754:	e30fce48 	movw	ip, #65096	; 0xfe48
  4df758:	e34fefff 	movt	lr, #65535	; 0xffff
  4df75c:	e34fcfff 	movt	ip, #65535	; 0xffff
  4df760:	e18b50ba 	strh	r5, [fp, sl]
  4df764:	ee1aaa10 	fmrs	sl, s20
  4df768:	e18b60be 	strh	r6, [fp, lr]
  4df76c:	e3e0e000 	mvn	lr, #0	; 0x0
  4df770:	e58da400 	str	sl, [sp, #1024]
  4df774:	ee1daa10 	fmrs	sl, s26
  4df778:	e18be0bc 	strh	lr, [fp, ip]
  4df77c:	ee1eea90 	fmrs	lr, s29
  4df780:	e58da504 	str	sl, [sp, #1284]
  4df784:	e28dce4f 	add	ip, sp, #1264	; 0x4f0
  4df788:	e59d9008 	ldr	r9, [sp, #8]
  4df78c:	e28cc004 	add	ip, ip, #4	; 0x4
  4df790:	e58dc418 	str	ip, [sp, #1048]
  4df794:	e3a02004 	mov	r2, #4	; 0x4
  4df798:	eefe7a00 	fconsts	s15, #224
  4df79c:	e59dc00c 	ldr	ip, [sp, #12]
  4df7a0:	e59d305c 	ldr	r3, [sp, #92]
  4df7a4:	e3a0b000 	mov	fp, #0	; 0x0
  4df7a8:	e59d1058 	ldr	r1, [sp, #88]
  4df7ac:	ed8d8ab5 	fsts	s16, [sp, #724]
  4df7b0:	e59d0060 	ldr	r0, [sp, #96]
  4df7b4:	ed8d8ab6 	fsts	s16, [sp, #728]
  4df7b8:	e58d93f4 	str	r9, [sp, #1012]
  4df7bc:	ed8dcab4 	fsts	s24, [sp, #720]
  4df7c0:	ee189a10 	fmrs	r9, s16
  4df7c4:	e5cdb40c 	strb	fp, [sp, #1036]
  4df7c8:	e58dc2c8 	str	ip, [sp, #712]
  4df7cc:	ee19ba10 	fmrs	fp, s18
  4df7d0:	ee18ca90 	fmrs	ip, s17
  4df7d4:	e58d533c 	str	r5, [sp, #828]
  4df7d8:	e58de4fc 	str	lr, [sp, #1276]
  4df7dc:	e58d9500 	str	r9, [sp, #1280]
  4df7e0:	ee6f7aa7 	fmuls	s15, s31, s15
  4df7e4:	e58db508 	str	fp, [sp, #1288]
  4df7e8:	e58dc50c 	str	ip, [sp, #1292]
  4df7ec:	e58d53f8 	str	r5, [sp, #1016]
  4df7f0:	e58d53fc 	str	r5, [sp, #1020]
  4df7f4:	e58d9404 	str	r9, [sp, #1028]
  4df7f8:	e58d9408 	str	r9, [sp, #1032]
  4df7fc:	e58dc454 	str	ip, [sp, #1108]
  4df800:	e58dc458 	str	ip, [sp, #1112]
  4df804:	e58dc45c 	str	ip, [sp, #1116]
  4df808:	e58d62cc 	str	r6, [sp, #716]
  4df80c:	ee877a8f 	fdivs	s14, s15, s30
  4df810:	eef07a00 	fconsts	s15, #0
  4df814:	ee776a27 	fadds	s13, s14, s15
  4df818:	ee377a67 	fsubs	s14, s14, s15
  4df81c:	ee16ea90 	fmrs	lr, s13
  4df820:	e58de490 	str	lr, [sp, #1168]
  4df824:	e58de488 	str	lr, [sp, #1160]
  4df828:	ee18ea90 	fmrs	lr, s17
  4df82c:	ee797a88 	fadds	s15, s19, s16
  4df830:	ee17aa10 	fmrs	sl, s14
  4df834:	ee78ea6e 	fsubs	s29, s16, s29
  4df838:	ee17ba90 	fmrs	fp, s15
  4df83c:	ee387a69 	fsubs	s14, s16, s19
  4df840:	ee1e9a90 	fmrs	r9, s29
  4df844:	e58d9474 	str	r9, [sp, #1140]
  4df848:	ee199a10 	fmrs	r9, s18
  4df84c:	e58da480 	str	sl, [sp, #1152]
  4df850:	e58de460 	str	lr, [sp, #1120]
  4df854:	e58da478 	str	sl, [sp, #1144]
  4df858:	e3a0a001 	mov	sl, #1	; 0x1
  4df85c:	e58db484 	str	fp, [sp, #1156]
  4df860:	e58db47c 	str	fp, [sp, #1148]
  4df864:	ee18ba10 	fmrs	fp, s16
  4df868:	e58d9470 	str	r9, [sp, #1136]
  4df86c:	e58d9464 	str	r9, [sp, #1124]
  4df870:	e58d9468 	str	r9, [sp, #1128]
  4df874:	ee17ca10 	fmrs	ip, s14
  4df878:	e58d946c 	str	r9, [sp, #1132]
  4df87c:	e58dc48c 	str	ip, [sp, #1164]
  4df880:	eb1222d6 	bl	9683e0 <_ZN14b2PolygonShape3SetEPK6b2Vec2iPKf>
  4df884:	e59dc060 	ldr	ip, [sp, #96]
  4df888:	e28d1e43 	add	r1, sp, #1072	; 0x430
  4df88c:	e5940184 	ldr	r0, [r4, #388]
  4df890:	e2811004 	add	r1, r1, #4	; 0x4
  4df894:	e5cda40c 	strb	sl, [sp, #1036]
  4df898:	e58dc3f8 	str	ip, [sp, #1016]
  4df89c:	e58db408 	str	fp, [sp, #1032]
  4df8a0:	eb12280f 	bl	9698e4 <_ZN6b2Body13CreateFixtureEPK12b2FixtureDef>
  4df8a4:	e28d1e41 	add	r1, sp, #1040	; 0x410
  4df8a8:	e5940184 	ldr	r0, [r4, #388]
  4df8ac:	e2811004 	add	r1, r1, #4	; 0x4
  4df8b0:	eb12280b 	bl	9698e4 <_ZN6b2Body13CreateFixtureEPK12b2FixtureDef>
  4df8b4:	e28d1ffd 	add	r1, sp, #1012	; 0x3f4
  4df8b8:	e5940184 	ldr	r0, [r4, #388]
  4df8bc:	eb122808 	bl	9698e4 <_ZN6b2Body13CreateFixtureEPK12b2FixtureDef>
  4df8c0:	e5943000 	ldr	r3, [r4]
  4df8c4:	e28d0e56 	add	r0, sp, #1376	; 0x560
  4df8c8:	e1a01004 	mov	r1, r4
  4df8cc:	e5945184 	ldr	r5, [r4, #388]
  4df8d0:	e1a0e00f 	mov	lr, pc
  4df8d4:	e593f06c 	ldr	pc, [r3, #108]
  4df8d8:	e5943024 	ldr	r3, [r4, #36]
  4df8dc:	e28dee56 	add	lr, sp, #1376	; 0x560
  4df8e0:	e28ee008 	add	lr, lr, #8	; 0x8
  4df8e4:	edde7a00 	flds	s15, [lr]
  4df8e8:	e3530000 	cmp	r3, #0	; 0x0
  4df8ec:	ee878a8f 	fdivs	s16, s15, s30
  4df8f0:	0a0000c7 	beq	4dfc14 <_ZN3Car10CreateBodyEv+0x1180>
  4df8f4:	e1a00003 	mov	r0, r3
  4df8f8:	e5933000 	ldr	r3, [r3]
  4df8fc:	e1a0e00f 	mov	lr, pc
  4df900:	e593f050 	ldr	pc, [r3, #80]
  4df904:	e28d2e55 	add	r2, sp, #1360	; 0x550
  4df908:	e2822004 	add	r2, r2, #4	; 0x4
  4df90c:	ee181a10 	fmrs	r1, s16
  4df910:	e28dbd15 	add	fp, sp, #1344	; 0x540
  4df914:	ed9f9a86 	flds	s18, [pc, #536]
  4df918:	e28bb008 	add	fp, fp, #8	; 0x8
  4df91c:	ee7ccacd 	fsubs	s25, s25, s26
  4df920:	ed9f8a84 	flds	s16, [pc, #528]
  4df924:	e3a06000 	mov	r6, #0	; 0x0
  4df928:	e1a03000 	mov	r3, r0
  4df92c:	e1a00005 	mov	r0, r5
  4df930:	ed937a09 	flds	s14, [r3, #36]
  4df934:	edd36a08 	flds	s13, [r3, #32]
  4df938:	edd37a0a 	flds	s15, [r3, #40]
  4df93c:	ee179a10 	fmrs	r9, s14
  4df940:	ee163a90 	fmrs	r3, s13
  4df944:	ee17aa90 	fmrs	sl, s15
  4df948:	e58d3554 	str	r3, [sp, #1364]
  4df94c:	e28d5f92 	add	r5, sp, #584	; 0x248
  4df950:	e58da55c 	str	sl, [sp, #1372]
  4df954:	e58d9558 	str	r9, [sp, #1368]
  4df958:	eb122962 	bl	969ee8 <_ZN6b2Body13SetTransformZEfPKf>
  4df95c:	e28d0d15 	add	r0, sp, #1344	; 0x540
  4df960:	e1a01004 	mov	r1, r4
  4df964:	e2800008 	add	r0, r0, #8	; 0x8
  4df968:	e5943000 	ldr	r3, [r4]
  4df96c:	e594a184 	ldr	sl, [r4, #388]
  4df970:	e1a0e00f 	mov	lr, pc
  4df974:	e593f06c 	ldr	pc, [r3, #108]
  4df978:	e28d0e53 	add	r0, sp, #1328	; 0x530
  4df97c:	e1a01004 	mov	r1, r4
  4df980:	e280000c 	add	r0, r0, #12	; 0xc
  4df984:	e5943000 	ldr	r3, [r4]
  4df988:	eddb7a00 	flds	s15, [fp]
  4df98c:	eec78a89 	fdivs	s17, s15, s18
  4df990:	e1a0e00f 	mov	lr, pc
  4df994:	e593f06c 	ldr	pc, [r3, #108]
  4df998:	e28dcd15 	add	ip, sp, #1344	; 0x540
  4df99c:	eddc7a00 	flds	s15, [ip]
  4df9a0:	edd46ab4 	flds	s13, [r4, #720]
  4df9a4:	ed9f7a64 	flds	s14, [pc, #400]
  4df9a8:	e1a0000a 	mov	r0, sl
  4df9ac:	e28d1d17 	add	r1, sp, #1472	; 0x5c0
  4df9b0:	eec77a89 	fdivs	s15, s15, s18
  4df9b4:	ee18ea90 	fmrs	lr, s17
  4df9b8:	e58de5c0 	str	lr, [sp, #1472]
  4df9bc:	ee266a87 	fmuls	s12, s13, s14
  4df9c0:	ee173a90 	fmrs	r3, s15
  4df9c4:	e58d35c4 	str	r3, [sp, #1476]
  4df9c8:	ee162a10 	fmrs	r2, s12
  4df9cc:	eb1229a3 	bl	96a060 <_ZN6b2Body12SetTransformERK6b2Vec2f>
  4df9d0:	e28d1e49 	add	r1, sp, #1168	; 0x490
  4df9d4:	e2811004 	add	r1, r1, #4	; 0x4
  4df9d8:	e5940184 	ldr	r0, [r4, #388]
  4df9dc:	eb1227c0 	bl	9698e4 <_ZN6b2Body13CreateFixtureEPK12b2FixtureDef>
  4df9e0:	e1a01005 	mov	r1, r5
  4df9e4:	e5940184 	ldr	r0, [r4, #388]
  4df9e8:	eb1227bd 	bl	9698e4 <_ZN6b2Body13CreateFixtureEPK12b2FixtureDef>
  4df9ec:	e2851020 	add	r1, r5, #32	; 0x20
  4df9f0:	e5940184 	ldr	r0, [r4, #388]
  4df9f4:	eb1227ba 	bl	9698e4 <_ZN6b2Body13CreateFixtureEPK12b2FixtureDef>
  4df9f8:	e2851040 	add	r1, r5, #64	; 0x40
  4df9fc:	e5940184 	ldr	r0, [r4, #388]
  4dfa00:	eb1227b7 	bl	9698e4 <_ZN6b2Body13CreateFixtureEPK12b2FixtureDef>
  4dfa04:	e2851060 	add	r1, r5, #96	; 0x60
  4dfa08:	e5940184 	ldr	r0, [r4, #388]
  4dfa0c:	eb1227b4 	bl	9698e4 <_ZN6b2Body13CreateFixtureEPK12b2FixtureDef>
  4dfa10:	e5940184 	ldr	r0, [r4, #388]
  4dfa14:	eb12284b 	bl	969b48 <_ZN6b2Body13ResetMassDataEv>
  4dfa18:	ee796aa9 	fadds	s13, s19, s19
  4dfa1c:	ed947abc 	flds	s14, [r4, #752]
  4dfa20:	e5940184 	ldr	r0, [r4, #388]
  4dfa24:	e2841f62 	add	r1, r4, #392	; 0x188
  4dfa28:	ed848a63 	fsts	s16, [r4, #396]
  4dfa2c:	ed848a64 	fsts	s16, [r4, #400]
  4dfa30:	ee667aa9 	fmuls	s15, s13, s19
  4dfa34:	ee76caac 	fadds	s25, s13, s25
  4dfa38:	ee777aa7 	fadds	s15, s15, s15
  4dfa3c:	ee4c7aac 	fmacs	s15, s25, s25
  4dfa40:	eeb87a47 	fuitos	s14, s14
  4dfa44:	ee676a27 	fmuls	s13, s14, s15
  4dfa48:	ed847a62 	fsts	s14, [r4, #392]
  4dfa4c:	eef27a08 	fconsts	s15, #40
  4dfa50:	eec67aa7 	fdivs	s15, s13, s15
  4dfa54:	edc47a65 	fsts	s15, [r4, #404]
  4dfa58:	eb1228ba 	bl	969d48 <_ZN6b2Body11SetMassDataEPK10b2MassData>
  4dfa5c:	e59f10dc 	ldr	r1, [pc, #220]	; 4dfb40 <_ZN3Car10CreateBodyEv+0x10ac>
  4dfa60:	e30021f5 	movw	r2, #501	; 0x1f5
  4dfa64:	e3a03001 	mov	r3, #1	; 0x1
  4dfa68:	e08f1001 	add	r1, pc, r1
  4dfa6c:	e3a00014 	mov	r0, #20	; 0x14
  4dfa70:	e594a184 	ldr	sl, [r4, #388]
  4dfa74:	ebfab20c 	bl	38c2ac <_Z11CustomAllocjPKcii>
  4dfa78:	e1a03000 	mov	r3, r0
  4dfa7c:	ed808a01 	fsts	s16, [r0, #4]
  4dfa80:	ed808a02 	fsts	s16, [r0, #8]
  4dfa84:	e5804000 	str	r4, [r0]
  4dfa88:	e583600c 	str	r6, [r3, #12]
  4dfa8c:	e1a00004 	mov	r0, r4
  4dfa90:	e5836010 	str	r6, [r3, #16]
  4dfa94:	e58a30a4 	str	r3, [sl, #164]
  4dfa98:	e5942184 	ldr	r2, [r4, #388]
  4dfa9c:	e5943000 	ldr	r3, [r4]
  4dfaa0:	e59210a4 	ldr	r1, [r2, #164]
  4dfaa4:	e1a0e00f 	mov	lr, pc
  4dfaa8:	e593f13c 	ldr	pc, [r3, #316]
  4dfaac:	e59432dc 	ldr	r3, [r4, #732]
  4dfab0:	e1530006 	cmp	r3, r6
  4dfab4:	da00000f 	ble	4dfaf8 <_ZN3Car10CreateBodyEv+0x1064>
  4dfab8:	eeb57a00 	fconsts	s14, #80
  4dfabc:	e1a03006 	mov	r3, r6
  4dfac0:	edd47abc 	flds	s15, [r4, #752]
  4dfac4:	eef87a67 	fuitos	s15, s15
  4dfac8:	e59422e0 	ldr	r2, [r4, #736]
  4dfacc:	e2833001 	add	r3, r3, #1	; 0x1
  4dfad0:	e0822006 	add	r2, r2, r6
  4dfad4:	ee677a87 	fmuls	s15, s15, s14
  4dfad8:	edc27a0e 	fsts	s15, [r2, #56]
  4dfadc:	e59422e0 	ldr	r2, [r4, #736]
  4dfae0:	e0822006 	add	r2, r2, r6
  4dfae4:	ed828a0f 	fsts	s16, [r2, #60]
  4dfae8:	e59422dc 	ldr	r2, [r4, #732]
  4dfaec:	e2866050 	add	r6, r6, #80	; 0x50
  4dfaf0:	e1520003 	cmp	r2, r3
  4dfaf4:	cafffff1 	bgt	4dfac0 <_ZN3Car10CreateBodyEv+0x102c>
  4dfaf8:	e59d9064 	ldr	r9, [sp, #100]
  4dfafc:	e2880f5a 	add	r0, r8, #360	; 0x168
  4dfb00:	e59f203c 	ldr	r2, [pc, #60]	; 4dfb44 <_ZN3Car10CreateBodyEv+0x10b0>
  4dfb04:	e7973009 	ldr	r3, [r7, r9]
  4dfb08:	e7972002 	ldr	r2, [r7, r2]
  4dfb0c:	e2833008 	add	r3, r3, #8	; 0x8
  4dfb10:	e58d3494 	str	r3, [sp, #1172]
  4dfb14:	e2822008 	add	r2, r2, #8	; 0x8
  4dfb18:	e58d33f4 	str	r3, [sp, #1012]
  4dfb1c:	e58d2340 	str	r2, [sp, #832]
  4dfb20:	e58d22c8 	str	r2, [sp, #712]
  4dfb24:	e58d24f4 	str	r2, [sp, #1268]
  4dfb28:	e58d2510 	str	r2, [sp, #1296]
  4dfb2c:	ea000011 	b	4dfb78 <_ZN3Car10CreateBodyEv+0x10e4>
  4dfb30:	43480000 	.word	0x43480000
  4dfb34:	42c80000 	.word	0x42c80000
  4dfb38:	00000000 	.word	0x00000000
  4dfb3c:	3c8efa35 	.word	0x3c8efa35
  4dfb40:	00863d94 	.word	0x00863d94
  4dfb44:	00002ff4 	.word	0x00002ff4
  4dfb48:	0084a170 	.word	0x0084a170
  4dfb4c:	00864e58 	.word	0x00864e58
  4dfb50:	0084a1a4 	.word	0x0084a1a4
  4dfb54:	0084a148 	.word	0x0084a148
  4dfb58:	00864e30 	.word	0x00864e30
  4dfb5c:	0084a17c 	.word	0x0084a17c
  4dfb60:	0084a120 	.word	0x0084a120
  4dfb64:	00864e08 	.word	0x00864e08
  4dfb68:	0084a154 	.word	0x0084a154
  4dfb6c:	0084a0f8 	.word	0x0084a0f8
  4dfb70:	00864de0 	.word	0x00864de0
  4dfb74:	0084a12c 	.word	0x0084a12c
  4dfb78:	e58d3414 	str	r3, [sp, #1044]
  4dfb7c:	e58d3434 	str	r3, [sp, #1076]
  4dfb80:	e59d31d0 	ldr	r3, [sp, #464]
  4dfb84:	e1a0e00f 	mov	lr, pc
  4dfb88:	e593f000 	ldr	pc, [r3]
  4dfb8c:	e59d3158 	ldr	r3, [sp, #344]
  4dfb90:	e28800f0 	add	r0, r8, #240	; 0xf0
  4dfb94:	e1a0e00f 	mov	lr, pc
  4dfb98:	e593f000 	ldr	pc, [r3]
  4dfb9c:	e59d30e0 	ldr	r3, [sp, #224]
  4dfba0:	e2880078 	add	r0, r8, #120	; 0x78
  4dfba4:	e1a0e00f 	mov	lr, pc
  4dfba8:	e593f000 	ldr	pc, [r3]
  4dfbac:	e59d3068 	ldr	r3, [sp, #104]
  4dfbb0:	e1a00008 	mov	r0, r8
  4dfbb4:	e1a0e00f 	mov	lr, pc
  4dfbb8:	e593f000 	ldr	pc, [r3]
  4dfbbc:	e59d32a8 	ldr	r3, [sp, #680]
  4dfbc0:	e2850060 	add	r0, r5, #96	; 0x60
  4dfbc4:	e1a0e00f 	mov	lr, pc
  4dfbc8:	e593f000 	ldr	pc, [r3]
  4dfbcc:	e59d3288 	ldr	r3, [sp, #648]
  4dfbd0:	e2850040 	add	r0, r5, #64	; 0x40
  4dfbd4:	e1a0e00f 	mov	lr, pc
  4dfbd8:	e593f000 	ldr	pc, [r3]
  4dfbdc:	e59d3268 	ldr	r3, [sp, #616]
  4dfbe0:	e2850020 	add	r0, r5, #32	; 0x20
  4dfbe4:	e1a0e00f 	mov	lr, pc
  4dfbe8:	e593f000 	ldr	pc, [r3]
  4dfbec:	e1a00005 	mov	r0, r5
  4dfbf0:	e59d3248 	ldr	r3, [sp, #584]
  4dfbf4:	e1a0e00f 	mov	lr, pc
  4dfbf8:	e593f000 	ldr	pc, [r3]
  4dfbfc:	e59d059c 	ldr	r0, [sp, #1436]
  4dfc00:	e3500000 	cmp	r0, #0	; 0x0
  4dfc04:	0afffbad 	beq	4deac0 <_ZN3Car10CreateBodyEv+0x2c>
  4dfc08:	e3a01000 	mov	r1, #0	; 0x0
  4dfc0c:	ebfab1db 	bl	38c380 <_Z10CustomFreePvi>
  4dfc10:	eafffbaa 	b	4deac0 <_ZN3Car10CreateBodyEv+0x2c>
  4dfc14:	e51f00d4 	ldr	r0, [pc, #-212]	; 4dfb48 <_ZN3Car10CreateBodyEv+0x10b4>
  4dfc18:	e3a010a6 	mov	r1, #166	; 0xa6
  4dfc1c:	e51f20d8 	ldr	r2, [pc, #-216]	; 4dfb4c <_ZN3Car10CreateBodyEv+0x10b8>
  4dfc20:	e51f30d8 	ldr	r3, [pc, #-216]	; 4dfb50 <_ZN3Car10CreateBodyEv+0x10bc>
  4dfc24:	e08f0000 	add	r0, pc, r0
  4dfc28:	e08f2002 	add	r2, pc, r2
  4dfc2c:	e08f3003 	add	r3, pc, r3
  4dfc30:	ebfa45d2 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  4dfc34:	e5943024 	ldr	r3, [r4, #36]
  4dfc38:	eaffff2d 	b	4df8f4 <_ZN3Car10CreateBodyEv+0xe60>
  4dfc3c:	e51f00f0 	ldr	r0, [pc, #-240]	; 4dfb54 <_ZN3Car10CreateBodyEv+0x10c0>
  4dfc40:	e3a010a6 	mov	r1, #166	; 0xa6
  4dfc44:	e51f20f4 	ldr	r2, [pc, #-244]	; 4dfb58 <_ZN3Car10CreateBodyEv+0x10c4>
  4dfc48:	e51f30f4 	ldr	r3, [pc, #-244]	; 4dfb5c <_ZN3Car10CreateBodyEv+0x10c8>
  4dfc4c:	e08f0000 	add	r0, pc, r0
  4dfc50:	e08f2002 	add	r2, pc, r2
  4dfc54:	e08f3003 	add	r3, pc, r3
  4dfc58:	ebfa45c8 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  4dfc5c:	e5940024 	ldr	r0, [r4, #36]
  4dfc60:	eafffbca 	b	4deb90 <_ZN3Car10CreateBodyEv+0xfc>
  4dfc64:	e51f010c 	ldr	r0, [pc, #-268]	; 4dfb60 <_ZN3Car10CreateBodyEv+0x10cc>
  4dfc68:	e3a010a6 	mov	r1, #166	; 0xa6
  4dfc6c:	e51f2110 	ldr	r2, [pc, #-272]	; 4dfb64 <_ZN3Car10CreateBodyEv+0x10d0>
  4dfc70:	e51f3110 	ldr	r3, [pc, #-272]	; 4dfb68 <_ZN3Car10CreateBodyEv+0x10d4>
  4dfc74:	e08f0000 	add	r0, pc, r0
  4dfc78:	e08f2002 	add	r2, pc, r2
  4dfc7c:	e08f3003 	add	r3, pc, r3
  4dfc80:	ebfa45be 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  4dfc84:	e5940024 	ldr	r0, [r4, #36]
  4dfc88:	eafffba3 	b	4deb1c <_ZN3Car10CreateBodyEv+0x88>
  4dfc8c:	e51f0128 	ldr	r0, [pc, #-296]	; 4dfb6c <_ZN3Car10CreateBodyEv+0x10d8>
  4dfc90:	e3a010a6 	mov	r1, #166	; 0xa6
  4dfc94:	e51f212c 	ldr	r2, [pc, #-300]	; 4dfb70 <_ZN3Car10CreateBodyEv+0x10dc>
  4dfc98:	e51f312c 	ldr	r3, [pc, #-300]	; 4dfb74 <_ZN3Car10CreateBodyEv+0x10e0>
  4dfc9c:	e08f0000 	add	r0, pc, r0
  4dfca0:	e08f2002 	add	r2, pc, r2
  4dfca4:	e08f3003 	add	r3, pc, r3
  4dfca8:	ebfa45b4 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  4dfcac:	e5940024 	ldr	r0, [r4, #36]
  4dfcb0:	eafffba6 	b	4deb50 <_ZN3Car10CreateBodyEv+0xbc>

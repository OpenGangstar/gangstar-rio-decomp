/* _ZN11TimedValues11deserializeER10DataStreami
 * TimedValues::deserialize(DataStream&, int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 36413
 * Address: 0x0050dcb4  Size: 0x274
 * Instruction mode: ARM
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:TimedValues
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 36413
 * Status: analysis listing
 */

0050dcb4 <_ZN11TimedValues11deserializeER10DataStreami>:
  50dcb4:	e92d41f0 	push	{r4, r5, r6, r7, r8, lr}
  50dcb8:	e1a04000 	mov	r4, r0
  50dcbc:	e24dd020 	sub	sp, sp, #32	; 0x20
  50dcc0:	e1a00001 	mov	r0, r1
  50dcc4:	e1a06001 	mov	r6, r1
  50dcc8:	e1a07002 	mov	r7, r2
  50dccc:	eb009dc5 	bl	5353e8 <_ZN10DataStream7ReadIntEv>
  50dcd0:	e59f224c 	ldr	r2, [pc, #588]	; 50df24 <_ZN11TimedValues11deserializeER10DataStreami+0x270>
  50dcd4:	e79f2002 	ldr	r2, [pc, r2]
  50dcd8:	e5922000 	ldr	r2, [r2]
  50dcdc:	e1a03000 	mov	r3, r0
  50dce0:	e5843000 	str	r3, [r4]
  50dce4:	e1a00006 	mov	r0, r6
  50dce8:	e0030392 	mul	r3, r2, r3
  50dcec:	e1a02003 	mov	r2, r3
  50dcf0:	e1a03fc2 	asr	r3, r2, #31
  50dcf4:	e1c420f8 	strd	r2, [r4, #8]
  50dcf8:	eb009d95 	bl	535354 <_ZN10DataStream11ReadBooleanEv>
  50dcfc:	e5c4001c 	strb	r0, [r4, #28]
  50dd00:	e1a00006 	mov	r0, r6
  50dd04:	eb009d99 	bl	535370 <_ZN10DataStream8ReadByteEv>
  50dd08:	e5c40020 	strb	r0, [r4, #32]
  50dd0c:	e1a00006 	mov	r0, r6
  50dd10:	eb009d96 	bl	535370 <_ZN10DataStream8ReadByteEv>
  50dd14:	e5c40021 	strb	r0, [r4, #33]
  50dd18:	e1a00006 	mov	r0, r6
  50dd1c:	eb009d93 	bl	535370 <_ZN10DataStream8ReadByteEv>
  50dd20:	e5c40022 	strb	r0, [r4, #34]
  50dd24:	e1a00006 	mov	r0, r6
  50dd28:	eb009dd2 	bl	535478 <_ZN10DataStream9ReadFloatEv>
  50dd2c:	e5840024 	str	r0, [r4, #36]
  50dd30:	e1a00006 	mov	r0, r6
  50dd34:	eb009dcf 	bl	535478 <_ZN10DataStream9ReadFloatEv>
  50dd38:	e5840028 	str	r0, [r4, #40]
  50dd3c:	e1a00006 	mov	r0, r6
  50dd40:	eb009dcc 	bl	535478 <_ZN10DataStream9ReadFloatEv>
  50dd44:	e3570008 	cmp	r7, #8	; 0x8
  50dd48:	e584002c 	str	r0, [r4, #44]
  50dd4c:	ca000050 	bgt	50de94 <_ZN11TimedValues11deserializeER10DataStreami+0x1e0>
  50dd50:	e1a00006 	mov	r0, r6
  50dd54:	eb009dc7 	bl	535478 <_ZN10DataStream9ReadFloatEv>
  50dd58:	e3570001 	cmp	r7, #1	; 0x1
  50dd5c:	e5840038 	str	r0, [r4, #56]
  50dd60:	d5840034 	strle	r0, [r4, #52]
  50dd64:	ca000044 	bgt	50de7c <_ZN11TimedValues11deserializeER10DataStreami+0x1c8>
  50dd68:	e1a00006 	mov	r0, r6
  50dd6c:	eb009dc1 	bl	535478 <_ZN10DataStream9ReadFloatEv>
  50dd70:	e5840048 	str	r0, [r4, #72]
  50dd74:	e1a00006 	mov	r0, r6
  50dd78:	eb009dbe 	bl	535478 <_ZN10DataStream9ReadFloatEv>
  50dd7c:	e584004c 	str	r0, [r4, #76]
  50dd80:	e1a00006 	mov	r0, r6
  50dd84:	eb009dbb 	bl	535478 <_ZN10DataStream9ReadFloatEv>
  50dd88:	e5840050 	str	r0, [r4, #80]
  50dd8c:	e1a00006 	mov	r0, r6
  50dd90:	eb009db8 	bl	535478 <_ZN10DataStream9ReadFloatEv>
  50dd94:	e5840054 	str	r0, [r4, #84]
  50dd98:	e1a00006 	mov	r0, r6
  50dd9c:	eb009db5 	bl	535478 <_ZN10DataStream9ReadFloatEv>
  50dda0:	e5840058 	str	r0, [r4, #88]
  50dda4:	e1a00006 	mov	r0, r6
  50dda8:	eb009db2 	bl	535478 <_ZN10DataStream9ReadFloatEv>
  50ddac:	e584005c 	str	r0, [r4, #92]
  50ddb0:	e1a00006 	mov	r0, r6
  50ddb4:	eb009daf 	bl	535478 <_ZN10DataStream9ReadFloatEv>
  50ddb8:	e5840060 	str	r0, [r4, #96]
  50ddbc:	e1a00006 	mov	r0, r6
  50ddc0:	eb009dac 	bl	535478 <_ZN10DataStream9ReadFloatEv>
  50ddc4:	e5840064 	str	r0, [r4, #100]
  50ddc8:	e1a00006 	mov	r0, r6
  50ddcc:	eb009da9 	bl	535478 <_ZN10DataStream9ReadFloatEv>
  50ddd0:	e3570002 	cmp	r7, #2	; 0x2
  50ddd4:	e5840068 	str	r0, [r4, #104]
  50ddd8:	ca000040 	bgt	50dee0 <_ZN11TimedValues11deserializeER10DataStreami+0x22c>
  50dddc:	e1a00006 	mov	r0, r6
  50dde0:	eb009d62 	bl	535370 <_ZN10DataStream8ReadByteEv>
  50dde4:	e6af8070 	sxtb	r8, r0
  50dde8:	e3580000 	cmp	r8, #0	; 0x0
  50ddec:	da000006 	ble	50de0c <_ZN11TimedValues11deserializeER10DataStreami+0x158>
  50ddf0:	e28d5004 	add	r5, sp, #4	; 0x4
  50ddf4:	e1a00005 	mov	r0, r5
  50ddf8:	ebfffdb2 	bl	50d4c8 <_ZN11LightValuesC1Ev>
  50ddfc:	e1a01008 	mov	r1, r8
  50de00:	e1a02005 	mov	r2, r5
  50de04:	e2840010 	add	r0, r4, #16	; 0x10
  50de08:	eb001ca7 	bl	5150ac <_ZNSt6vectorI11LightValuesSaIS0_EE6resizeEjS0_>
  50de0c:	e5943010 	ldr	r3, [r4, #16]
  50de10:	e3068db7 	movw	r8, #28087	; 0x6db7
  50de14:	e5942014 	ldr	r2, [r4, #20]
  50de18:	e34b86db 	movt	r8, #46811	; 0xb6db
  50de1c:	e0632002 	rsb	r2, r3, r2
  50de20:	e1a02142 	asr	r2, r2, #2
  50de24:	e0020298 	mul	r2, r8, r2
  50de28:	e3520000 	cmp	r2, #0	; 0x0
  50de2c:	0a000010 	beq	50de74 <_ZN11TimedValues11deserializeER10DataStreami+0x1c0>
  50de30:	e3a00000 	mov	r0, #0	; 0x0
  50de34:	e1a05000 	mov	r5, r0
  50de38:	e1a0c280 	lsl	ip, r0, #5
  50de3c:	e1a02007 	mov	r2, r7
  50de40:	e1a01006 	mov	r1, r6
  50de44:	e2855001 	add	r5, r5, #1	; 0x1
  50de48:	e04c0100 	sub	r0, ip, r0, lsl #2
  50de4c:	e0830000 	add	r0, r3, r0
  50de50:	ebfffddd 	bl	50d5cc <_ZN11LightValues11deserializeER10DataStreami>
  50de54:	e5943010 	ldr	r3, [r4, #16]
  50de58:	e5942014 	ldr	r2, [r4, #20]
  50de5c:	e1a00005 	mov	r0, r5
  50de60:	e0632002 	rsb	r2, r3, r2
  50de64:	e1a02142 	asr	r2, r2, #2
  50de68:	e0020298 	mul	r2, r8, r2
  50de6c:	e1520005 	cmp	r2, r5
  50de70:	8afffff0 	bhi	50de38 <_ZN11TimedValues11deserializeER10DataStreami+0x184>
  50de74:	e28dd020 	add	sp, sp, #32	; 0x20
  50de78:	e8bd81f0 	pop	{r4, r5, r6, r7, r8, pc}
  50de7c:	e1a00006 	mov	r0, r6
  50de80:	eb009d7c 	bl	535478 <_ZN10DataStream9ReadFloatEv>
  50de84:	e3570005 	cmp	r7, #5	; 0x5
  50de88:	e5840034 	str	r0, [r4, #52]
  50de8c:	daffffb5 	ble	50dd68 <_ZN11TimedValues11deserializeER10DataStreami+0xb4>
  50de90:	ea000008 	b	50deb8 <_ZN11TimedValues11deserializeER10DataStreami+0x204>
  50de94:	e1a00006 	mov	r0, r6
  50de98:	eb009d76 	bl	535478 <_ZN10DataStream9ReadFloatEv>
  50de9c:	e5840030 	str	r0, [r4, #48]
  50dea0:	e1a00006 	mov	r0, r6
  50dea4:	eb009d73 	bl	535478 <_ZN10DataStream9ReadFloatEv>
  50dea8:	e5840038 	str	r0, [r4, #56]
  50deac:	e1a00006 	mov	r0, r6
  50deb0:	eb009d70 	bl	535478 <_ZN10DataStream9ReadFloatEv>
  50deb4:	e5840034 	str	r0, [r4, #52]
  50deb8:	e1a00006 	mov	r0, r6
  50debc:	eb009d6d 	bl	535478 <_ZN10DataStream9ReadFloatEv>
  50dec0:	e584003c 	str	r0, [r4, #60]
  50dec4:	e1a00006 	mov	r0, r6
  50dec8:	eb009d6a 	bl	535478 <_ZN10DataStream9ReadFloatEv>
  50decc:	e5840040 	str	r0, [r4, #64]
  50ded0:	e1a00006 	mov	r0, r6
  50ded4:	eb009d67 	bl	535478 <_ZN10DataStream9ReadFloatEv>
  50ded8:	e5840044 	str	r0, [r4, #68]
  50dedc:	eaffffa1 	b	50dd68 <_ZN11TimedValues11deserializeER10DataStreami+0xb4>
  50dee0:	e284006c 	add	r0, r4, #108	; 0x6c
  50dee4:	e1a01006 	mov	r1, r6
  50dee8:	e1a02007 	mov	r2, r7
  50deec:	ebfffcbf 	bl	50d1f0 <_ZN12SkyBoxColors11deserializeER10DataStreami>
  50def0:	e3570006 	cmp	r7, #6	; 0x6
  50def4:	daffffb8 	ble	50dddc <_ZN11TimedValues11deserializeER10DataStreami+0x128>
  50def8:	e28400a4 	add	r0, r4, #164	; 0xa4
  50defc:	e1a01006 	mov	r1, r6
  50df00:	e1a02007 	mov	r2, r7
  50df04:	ebfffb9c 	bl	50cd7c <_ZN13CubeMapValues11deserializeER10DataStreami>
  50df08:	e3570009 	cmp	r7, #9	; 0x9
  50df0c:	daffffb2 	ble	50dddc <_ZN11TimedValues11deserializeER10DataStreami+0x128>
  50df10:	e28400b8 	add	r0, r4, #184	; 0xb8
  50df14:	e1a01006 	mov	r1, r6
  50df18:	e1a02007 	mov	r2, r7
  50df1c:	ebfffadd 	bl	50ca98 <_ZN10SpecValues11deserializeER10DataStreami>
  50df20:	eaffffad 	b	50dddc <_ZN11TimedValues11deserializeER10DataStreami+0x128>
  50df24:	00979f3c 	.word	0x00979f3c

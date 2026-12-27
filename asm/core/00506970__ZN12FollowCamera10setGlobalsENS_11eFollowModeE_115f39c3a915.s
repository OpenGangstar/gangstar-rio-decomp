/* _ZN12FollowCamera10setGlobalsENS_11eFollowModeE
 * FollowCamera::setGlobals(FollowCamera::eFollowMode)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 19191
 * Address: 0x00506970  Size: 0x128
 * Instruction mode: ARM
 * Gameplay area: core
 * Component: unassigned
 * Attribution evidence: symbol scope:FollowCamera; source candidate from embedded path
 * Source file candidate: FollowCamera.cpp
 * Section: .text
 * Alias symbol indices: 19191
 * Status: analysis listing
 */

00506970 <_ZN12FollowCamera10setGlobalsENS_11eFollowModeE>:
  506970:	e3510001 	cmp	r1, #1	; 0x1
  506974:	e59f30fc 	ldr	r3, [pc, #252]	; 506a78 <_ZN12FollowCamera10setGlobalsENS_11eFollowModeE+0x108>
  506978:	e08f3003 	add	r3, pc, r3
  50697c:	0a000018 	beq	5069e4 <_ZN12FollowCamera10setGlobalsENS_11eFollowModeE+0x74>
  506980:	e59f20f4 	ldr	r2, [pc, #244]	; 506a7c <_ZN12FollowCamera10setGlobalsENS_11eFollowModeE+0x10c>
  506984:	eddf7a35 	flds	s15, [pc, #212]
  506988:	e7932002 	ldr	r2, [r3, r2]
  50698c:	edc27a00 	fsts	s15, [r2]
  506990:	e5902004 	ldr	r2, [r0, #4]
  506994:	e3520000 	cmp	r2, #0	; 0x0
  506998:	0a000004 	beq	5069b0 <_ZN12FollowCamera10setGlobalsENS_11eFollowModeE+0x40>
  50699c:	e59f10dc 	ldr	r1, [pc, #220]	; 506a80 <_ZN12FollowCamera10setGlobalsENS_11eFollowModeE+0x110>
  5069a0:	e7931001 	ldr	r1, [r3, r1]
  5069a4:	e5911000 	ldr	r1, [r1]
  5069a8:	e1520001 	cmp	r2, r1
  5069ac:	0a000018 	beq	506a14 <_ZN12FollowCamera10setGlobalsENS_11eFollowModeE+0xa4>
  5069b0:	e59f20cc 	ldr	r2, [pc, #204]	; 506a84 <_ZN12FollowCamera10setGlobalsENS_11eFollowModeE+0x114>
  5069b4:	eddf7a2a 	flds	s15, [pc, #168]
  5069b8:	e59f10c8 	ldr	r1, [pc, #200]	; 506a88 <_ZN12FollowCamera10setGlobalsENS_11eFollowModeE+0x118>
  5069bc:	e7932002 	ldr	r2, [r3, r2]
  5069c0:	edc27a00 	fsts	s15, [r2]
  5069c4:	e59f20c0 	ldr	r2, [pc, #192]	; 506a8c <_ZN12FollowCamera10setGlobalsENS_11eFollowModeE+0x11c>
  5069c8:	eddf7a26 	flds	s15, [pc, #152]
  5069cc:	e7932002 	ldr	r2, [r3, r2]
  5069d0:	e7933001 	ldr	r3, [r3, r1]
  5069d4:	edc37a00 	fsts	s15, [r3]
  5069d8:	eefb7a04 	fconsts	s15, #180
  5069dc:	edc27a00 	fsts	s15, [r2]
  5069e0:	e12fff1e 	bx	lr
  5069e4:	e59f2090 	ldr	r2, [pc, #144]	; 506a7c <_ZN12FollowCamera10setGlobalsENS_11eFollowModeE+0x10c>
  5069e8:	eddf7a1f 	flds	s15, [pc, #124]
  5069ec:	e7932002 	ldr	r2, [r3, r2]
  5069f0:	edc27a00 	fsts	s15, [r2]
  5069f4:	e5902004 	ldr	r2, [r0, #4]
  5069f8:	e3520000 	cmp	r2, #0	; 0x0
  5069fc:	0affffeb 	beq	5069b0 <_ZN12FollowCamera10setGlobalsENS_11eFollowModeE+0x40>
  506a00:	e59f1078 	ldr	r1, [pc, #120]	; 506a80 <_ZN12FollowCamera10setGlobalsENS_11eFollowModeE+0x110>
  506a04:	e7931001 	ldr	r1, [r3, r1]
  506a08:	e5911000 	ldr	r1, [r1]
  506a0c:	e1520001 	cmp	r2, r1
  506a10:	1affffe6 	bne	5069b0 <_ZN12FollowCamera10setGlobalsENS_11eFollowModeE+0x40>
  506a14:	e5d129b4 	ldrb	r2, [r1, #2484]
  506a18:	e3520000 	cmp	r2, #0	; 0x0
  506a1c:	1a000008 	bne	506a44 <_ZN12FollowCamera10setGlobalsENS_11eFollowModeE+0xd4>
  506a20:	e59f2068 	ldr	r2, [pc, #104]	; 506a90 <_ZN12FollowCamera10setGlobalsENS_11eFollowModeE+0x120>
  506a24:	eddf7a11 	flds	s15, [pc, #68]
  506a28:	e7932002 	ldr	r2, [r3, r2]
  506a2c:	edc27a00 	fsts	s15, [r2]
  506a30:	e5902004 	ldr	r2, [r0, #4]
  506a34:	e3520000 	cmp	r2, #0	; 0x0
  506a38:	0affffdc 	beq	5069b0 <_ZN12FollowCamera10setGlobalsENS_11eFollowModeE+0x40>
  506a3c:	e1510002 	cmp	r1, r2
  506a40:	1affffda 	bne	5069b0 <_ZN12FollowCamera10setGlobalsENS_11eFollowModeE+0x40>
  506a44:	e5d12624 	ldrb	r2, [r1, #1572]
  506a48:	e3520000 	cmp	r2, #0	; 0x0
  506a4c:	059f2040 	ldreq	r2, [pc, #64]	; 506a94 <_ZN12FollowCamera10setGlobalsENS_11eFollowModeE+0x124>
  506a50:	0ddf7a07 	fldseq	s15, [pc, #28]
  506a54:	07932002 	ldreq	r2, [r3, r2]
  506a58:	0dc27a00 	fstseq	s15, [r2]
  506a5c:	eaffffd3 	b	5069b0 <_ZN12FollowCamera10setGlobalsENS_11eFollowModeE+0x40>
  506a60:	43e10000 	.word	0x43e10000
  506a64:	00000000 	.word	0x00000000
  506a68:	42820000 	.word	0x42820000
  506a6c:	43af0000 	.word	0x43af0000
  506a70:	428c0000 	.word	0x428c0000
  506a74:	43340000 	.word	0x43340000
  506a78:	0097eb2c 	.word	0x0097eb2c
  506a7c:	00000bb0 	.word	0x00000bb0
  506a80:	00003748 	.word	0x00003748
  506a84:	0000359c 	.word	0x0000359c
  506a88:	00002660 	.word	0x00002660
  506a8c:	00000fc0 	.word	0x00000fc0
  506a90:	00002b4c 	.word	0x00002b4c
  506a94:	000019bc 	.word	0x000019bc

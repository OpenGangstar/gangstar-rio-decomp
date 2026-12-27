/* _ZN11SideMission6fadeInEi
 * SideMission::fadeIn(int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 22862
 * Address: 0x0047c980  Size: 0xec
 * Instruction mode: ARM
 * Gameplay area: missions
 * Component: unassigned
 * Attribution evidence: symbol scope:SideMission
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 22862
 * Status: analysis listing
 */

0047c980 <_ZN11SideMission6fadeInEi>:
  47c980:	e92d4010 	push	{r4, lr}
  47c984:	e59f40cc 	ldr	r4, [pc, #204]	; 47ca58 <_ZN11SideMission6fadeInEi+0xd8>
  47c988:	e59f20cc 	ldr	r2, [pc, #204]	; 47ca5c <_ZN11SideMission6fadeInEi+0xdc>
  47c98c:	e30f3c19 	movw	r3, #64537	; 0xfc19
  47c990:	e08f4004 	add	r4, pc, r4
  47c994:	e59f00c4 	ldr	r0, [pc, #196]	; 47ca60 <_ZN11SideMission6fadeInEi+0xe0>
  47c998:	e34f3fff 	movt	r3, #65535	; 0xffff
  47c99c:	e7942002 	ldr	r2, [r4, r2]
  47c9a0:	e7940000 	ldr	r0, [r4, r0]
  47c9a4:	edd07a00 	flds	s15, [r0]
  47c9a8:	e5920000 	ldr	r0, [r2]
  47c9ac:	e1500003 	cmp	r0, r3
  47c9b0:	0a00000d 	beq	47c9ec <_ZN11SideMission6fadeInEi+0x6c>
  47c9b4:	e3500000 	cmp	r0, #0	; 0x0
  47c9b8:	da000013 	ble	47ca0c <_ZN11SideMission6fadeInEi+0x8c>
  47c9bc:	eefc7ae7 	ftouizs	s15, s15
  47c9c0:	e59f309c 	ldr	r3, [pc, #156]	; 47ca64 <_ZN11SideMission6fadeInEi+0xe4>
  47c9c4:	e7944003 	ldr	r4, [r4, r3]
  47c9c8:	ee173a90 	fmrs	r3, s15
  47c9cc:	e0630000 	rsb	r0, r3, r0
  47c9d0:	e5820000 	str	r0, [r2]
  47c9d4:	e0600400 	rsb	r0, r0, r0, lsl #8
  47c9d8:	ebfc12d4 	bl	381530 <__aeabi_idiv>
  47c9dc:	e3a03000 	mov	r3, #0	; 0x0
  47c9e0:	e5840000 	str	r0, [r4]
  47c9e4:	e1a00003 	mov	r0, r3
  47c9e8:	e8bd8010 	pop	{r4, pc}
  47c9ec:	e5821000 	str	r1, [r2]
  47c9f0:	e3a03000 	mov	r3, #0	; 0x0
  47c9f4:	e59f2068 	ldr	r2, [pc, #104]	; 47ca64 <_ZN11SideMission6fadeInEi+0xe4>
  47c9f8:	e3a010ff 	mov	r1, #255	; 0xff
  47c9fc:	e1a00003 	mov	r0, r3
  47ca00:	e7942002 	ldr	r2, [r4, r2]
  47ca04:	e5821000 	str	r1, [r2]
  47ca08:	e8bd8010 	pop	{r4, pc}
  47ca0c:	e5823000 	str	r3, [r2]
  47ca10:	e3a02000 	mov	r2, #0	; 0x0
  47ca14:	e59f3048 	ldr	r3, [pc, #72]	; 47ca64 <_ZN11SideMission6fadeInEi+0xe4>
  47ca18:	e7943003 	ldr	r3, [r4, r3]
  47ca1c:	e5832000 	str	r2, [r3]
  47ca20:	ebfc3834 	bl	38aaf8 <_ZN11CHudManager11getInstanceEv>
  47ca24:	ebfe97e6 	bl	4229c4 <_ZN11CHudManager4showEv>
  47ca28:	ebfc3832 	bl	38aaf8 <_ZN11CHudManager11getInstanceEv>
  47ca2c:	ebfe9f4f 	bl	424770 <_ZN11CHudManager14activateScreenEv>
  47ca30:	e59f3030 	ldr	r3, [pc, #48]	; 47ca68 <_ZN11SideMission6fadeInEi+0xe8>
  47ca34:	e7943003 	ldr	r3, [r4, r3]
  47ca38:	e5933000 	ldr	r3, [r3]
  47ca3c:	e1a00003 	mov	r0, r3
  47ca40:	e5933000 	ldr	r3, [r3]
  47ca44:	e1a0e00f 	mov	lr, pc
  47ca48:	e593f140 	ldr	pc, [r3, #320]
  47ca4c:	eb06ae33 	bl	628320 <_ZN7Vehicle8mobilizeEv>
  47ca50:	e3a03001 	mov	r3, #1	; 0x1
  47ca54:	eaffffe2 	b	47c9e4 <_ZN11SideMission6fadeInEi+0x64>
  47ca58:	00a08b14 	.word	0x00a08b14
  47ca5c:	00000db4 	.word	0x00000db4
  47ca60:	00004500 	.word	0x00004500
  47ca64:	000015a4 	.word	0x000015a4
  47ca68:	00003748 	.word	0x00003748

/* _ZN11SideMission7fadeOutEi
 * SideMission::fadeOut(int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 4287
 * Address: 0x0047c888  Size: 0xf8
 * Instruction mode: ARM
 * Gameplay area: missions
 * Component: unassigned
 * Attribution evidence: symbol scope:SideMission
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 4287
 * Status: analysis listing
 */

0047c888 <_ZN11SideMission7fadeOutEi>:
  47c888:	e92d4070 	push	{r4, r5, r6, lr}
  47c88c:	e59f40d8 	ldr	r4, [pc, #216]	; 47c96c <_ZN11SideMission7fadeOutEi+0xe4>
  47c890:	e59f20d8 	ldr	r2, [pc, #216]	; 47c970 <_ZN11SideMission7fadeOutEi+0xe8>
  47c894:	e30f3c19 	movw	r3, #64537	; 0xfc19
  47c898:	e08f4004 	add	r4, pc, r4
  47c89c:	e34f3fff 	movt	r3, #65535	; 0xffff
  47c8a0:	e1a06001 	mov	r6, r1
  47c8a4:	e7945002 	ldr	r5, [r4, r2]
  47c8a8:	e59f20c4 	ldr	r2, [pc, #196]	; 47c974 <_ZN11SideMission7fadeOutEi+0xec>
  47c8ac:	e5950000 	ldr	r0, [r5]
  47c8b0:	e7942002 	ldr	r2, [r4, r2]
  47c8b4:	edd27a00 	flds	s15, [r2]
  47c8b8:	e1500003 	cmp	r0, r3
  47c8bc:	0a000017 	beq	47c920 <_ZN11SideMission7fadeOutEi+0x98>
  47c8c0:	e3500000 	cmp	r0, #0	; 0x0
  47c8c4:	da00000d 	ble	47c900 <_ZN11SideMission7fadeOutEi+0x78>
  47c8c8:	eefc7ae7 	ftouizs	s15, s15
  47c8cc:	e59f30a4 	ldr	r3, [pc, #164]	; 47c978 <_ZN11SideMission7fadeOutEi+0xf0>
  47c8d0:	e7944003 	ldr	r4, [r4, r3]
  47c8d4:	ee173a90 	fmrs	r3, s15
  47c8d8:	e0630000 	rsb	r0, r3, r0
  47c8dc:	e3e030fe 	mvn	r3, #254	; 0xfe
  47c8e0:	e5850000 	str	r0, [r5]
  47c8e4:	e0000093 	mul	r0, r3, r0
  47c8e8:	ebfc1310 	bl	381530 <__aeabi_idiv>
  47c8ec:	e3a03000 	mov	r3, #0	; 0x0
  47c8f0:	e28000ff 	add	r0, r0, #255	; 0xff
  47c8f4:	e5840000 	str	r0, [r4]
  47c8f8:	e1a00003 	mov	r0, r3
  47c8fc:	e8bd8070 	pop	{r4, r5, r6, pc}
  47c900:	e59f2070 	ldr	r2, [pc, #112]	; 47c978 <_ZN11SideMission7fadeOutEi+0xf0>
  47c904:	e3a010ff 	mov	r1, #255	; 0xff
  47c908:	e5853000 	str	r3, [r5]
  47c90c:	e3a03001 	mov	r3, #1	; 0x1
  47c910:	e1a00003 	mov	r0, r3
  47c914:	e7942002 	ldr	r2, [r4, r2]
  47c918:	e5821000 	str	r1, [r2]
  47c91c:	e8bd8070 	pop	{r4, r5, r6, pc}
  47c920:	e59f3054 	ldr	r3, [pc, #84]	; 47c97c <_ZN11SideMission7fadeOutEi+0xf4>
  47c924:	e7943003 	ldr	r3, [r4, r3]
  47c928:	e5933000 	ldr	r3, [r3]
  47c92c:	e1a00003 	mov	r0, r3
  47c930:	e5933000 	ldr	r3, [r3]
  47c934:	e1a0e00f 	mov	lr, pc
  47c938:	e593f140 	ldr	pc, [r3, #320]
  47c93c:	eb06ae89 	bl	628368 <_ZN7Vehicle10immobilizeEv>
  47c940:	ebfc386c 	bl	38aaf8 <_ZN11CHudManager11getInstanceEv>
  47c944:	ebfe9f8d 	bl	424780 <_ZN11CHudManager16deactivateScreenEv>
  47c948:	ebfc386a 	bl	38aaf8 <_ZN11CHudManager11getInstanceEv>
  47c94c:	ebfe9921 	bl	422dd8 <_ZN11CHudManager4hideEv>
  47c950:	e59f1020 	ldr	r1, [pc, #32]	; 47c978 <_ZN11SideMission7fadeOutEi+0xf0>
  47c954:	e3a02000 	mov	r2, #0	; 0x0
  47c958:	e5856000 	str	r6, [r5]
  47c95c:	e1a03002 	mov	r3, r2
  47c960:	e7941001 	ldr	r1, [r4, r1]
  47c964:	e5812000 	str	r2, [r1]
  47c968:	eaffffe2 	b	47c8f8 <_ZN11SideMission7fadeOutEi+0x70>
  47c96c:	00a08c0c 	.word	0x00a08c0c
  47c970:	00000db4 	.word	0x00000db4
  47c974:	00004500 	.word	0x00004500
  47c978:	000015a4 	.word	0x000015a4
  47c97c:	00003748 	.word	0x00003748

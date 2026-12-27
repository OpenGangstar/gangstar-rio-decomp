/* _ZN18SpecialFlashLayout6RenderEv
 * SpecialFlashLayout::Render()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 22875
 * Address: 0x005bbed4  Size: 0xdc
 * Instruction mode: ARM
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:SpecialFlashLayout
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 22875
 * Status: analysis listing
 */

005bbed4 <_ZN18SpecialFlashLayout6RenderEv>:
  5bbed4:	e92d4070 	push	{r4, r5, r6, lr}
  5bbed8:	e24dd008 	sub	sp, sp, #8	; 0x8
  5bbedc:	e1a05000 	mov	r5, r0
  5bbee0:	ebf755d2 	bl	391630 <_ZN11Application16GetViewportWidthEv>
  5bbee4:	e59f40b8 	ldr	r4, [pc, #184]	; 5bbfa4 <_ZN18SpecialFlashLayout6RenderEv+0xd0>
  5bbee8:	e08f4004 	add	r4, pc, r4
  5bbeec:	e1a06000 	mov	r6, r0
  5bbef0:	ebf755c6 	bl	391610 <_ZN11Application17GetViewportHeightEv>
  5bbef4:	e595c004 	ldr	ip, [r5, #4]
  5bbef8:	e3a01000 	mov	r1, #0	; 0x0
  5bbefc:	e1a03006 	mov	r3, r6
  5bbf00:	e1a02001 	mov	r2, r1
  5bbf04:	e58d0000 	str	r0, [sp]
  5bbf08:	e1a0000c 	mov	r0, ip
  5bbf0c:	eb118d56 	bl	a1f46c <_ZN7gameswf8RenderFX11setViewportEiiii>
  5bbf10:	e5943000 	ldr	r3, [r4]
  5bbf14:	e3130001 	tst	r3, #1	; 0x1
  5bbf18:	0a000015 	beq	5bbf74 <_ZN18SpecialFlashLayout6RenderEv+0xa0>
  5bbf1c:	ee076a90 	fmsr	s15, r6
  5bbf20:	eeb87ae7 	fsitos	s14, s15
  5bbf24:	e59f307c 	ldr	r3, [pc, #124]	; 5bbfa8 <_ZN18SpecialFlashLayout6RenderEv+0xd4>
  5bbf28:	e3a01000 	mov	r1, #0	; 0x0
  5bbf2c:	e5950004 	ldr	r0, [r5, #4]
  5bbf30:	e1a02001 	mov	r2, r1
  5bbf34:	e08f3003 	add	r3, pc, r3
  5bbf38:	edd37a00 	flds	s15, [r3]
  5bbf3c:	e1a03006 	mov	r3, r6
  5bbf40:	e3a0c001 	mov	ip, #1	; 0x1
  5bbf44:	e58dc004 	str	ip, [sp, #4]
  5bbf48:	ee877a27 	fdivs	s14, s14, s15
  5bbf4c:	eef77a00 	fconsts	s15, #112
  5bbf50:	ee777a27 	fadds	s15, s14, s15
  5bbf54:	eefd7ae7 	ftosizs	s15, s15
  5bbf58:	edcd7a00 	fsts	s15, [sp]
  5bbf5c:	eb118d5e 	bl	a1f4dc <_ZN7gameswf8RenderFX9setBoundsEiiiiNS_9ScaleModeE>
  5bbf60:	e5950004 	ldr	r0, [r5, #4]
  5bbf64:	e3a01000 	mov	r1, #0	; 0x0
  5bbf68:	e28dd008 	add	sp, sp, #8	; 0x8
  5bbf6c:	e8bd4070 	pop	{r4, r5, r6, lr}
  5bbf70:	ea118daf 	b	a1f634 <_ZN7gameswf8RenderFX6renderENS_10ScreenTypeE>
  5bbf74:	e1a00004 	mov	r0, r4
  5bbf78:	ebf6d3ce 	bl	370eb8 <_ZN3glf11GlobalsBaseD1Ev-0x690>
  5bbf7c:	e3500000 	cmp	r0, #0	; 0x0
  5bbf80:	0affffe5 	beq	5bbf1c <_ZN18SpecialFlashLayout6RenderEv+0x48>
  5bbf84:	e59f3020 	ldr	r3, [pc, #32]	; 5bbfac <_ZN18SpecialFlashLayout6RenderEv+0xd8>
  5bbf88:	eddf7a04 	flds	s15, [pc, #16]
  5bbf8c:	e1a00004 	mov	r0, r4
  5bbf90:	e08f3003 	add	r3, pc, r3
  5bbf94:	edc37a00 	fsts	s15, [r3]
  5bbf98:	ebf6d474 	bl	371170 <_ZN3glf11GlobalsBaseD1Ev-0x3d8>
  5bbf9c:	eaffffde 	b	5bbf1c <_ZN18SpecialFlashLayout6RenderEv+0x48>
  5bbfa0:	3faaaaab 	.word	0x3faaaaab
  5bbfa4:	00a74840 	.word	0x00a74840
  5bbfa8:	00a7480c 	.word	0x00a7480c
  5bbfac:	00a747b0 	.word	0x00a747b0

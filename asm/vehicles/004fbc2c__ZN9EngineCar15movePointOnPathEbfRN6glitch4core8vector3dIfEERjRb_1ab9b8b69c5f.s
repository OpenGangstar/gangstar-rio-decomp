/* _ZN9EngineCar15movePointOnPathEbfRN6glitch4core8vector3dIfEERjRb
 * EngineCar::movePointOnPath(bool, float, glitch::core::vector3d<float>&, unsigned int&, bool&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 28403
 * Address: 0x004fbc2c  Size: 0x44c
 * Instruction mode: ARM
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:EngineCar
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 28403
 * Status: analysis listing
 */

004fbc2c <_ZN9EngineCar15movePointOnPathEbfRN6glitch4core8vector3dIfEERjRb>:
  4fbc2c:	e92d4ff0 	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
  4fbc30:	ee072a90 	fmsr	s15, r2
  4fbc34:	ed2d8b08 	vstmdb	sp!, {d8-d11}
  4fbc38:	eefd9ae7 	ftosizs	s19, s15
  4fbc3c:	e24dd07c 	sub	sp, sp, #124	; 0x7c
  4fbc40:	e59d20c4 	ldr	r2, [sp, #196]
  4fbc44:	e58d3004 	str	r3, [sp, #4]
  4fbc48:	e3a03000 	mov	r3, #0	; 0x0
  4fbc4c:	e5907158 	ldr	r7, [r0, #344]
  4fbc50:	e5c23000 	strb	r3, [r2]
  4fbc54:	ee193a90 	fmrs	r3, s19
  4fbc58:	e3530000 	cmp	r3, #0	; 0x0
  4fbc5c:	b2633000 	rsblt	r3, r3, #0	; 0x0
  4fbc60:	e3510000 	cmp	r1, #0	; 0x0
  4fbc64:	ee093a90 	fmsr	s19, r3
  4fbc68:	eef89ae9 	fsitos	s19, s19
  4fbc6c:	1a0000c9 	bne	4fbf98 <_ZN9EngineCar15movePointOnPathEbfRN6glitch4core8vector3dIfEERjRb+0x36c>
  4fbc70:	eef57ac0 	fcmpezs	s15
  4fbc74:	eef1fa10 	fmstat
  4fbc78:	4a0000c9 	bmi	4fbfa4 <_ZN9EngineCar15movePointOnPathEbfRN6glitch4core8vector3dIfEERjRb+0x378>
  4fbc7c:	e59720a8 	ldr	r2, [r7, #168]
  4fbc80:	e3e05000 	mvn	r5, #0	; 0x0
  4fbc84:	e59730a4 	ldr	r3, [r7, #164]
  4fbc88:	e59d10c0 	ldr	r1, [sp, #192]
  4fbc8c:	e0633002 	rsb	r3, r3, r2
  4fbc90:	e1a03143 	asr	r3, r3, #2
  4fbc94:	e5914000 	ldr	r4, [r1]
  4fbc98:	e0832103 	add	r2, r3, r3, lsl #2
  4fbc9c:	e0822202 	add	r2, r2, r2, lsl #4
  4fbca0:	e0822402 	add	r2, r2, r2, lsl #8
  4fbca4:	e0822802 	add	r2, r2, r2, lsl #16
  4fbca8:	e0833082 	add	r3, r3, r2, lsl #1
  4fbcac:	e0833005 	add	r3, r3, r5
  4fbcb0:	e1540003 	cmp	r4, r3
  4fbcb4:	b2844001 	addlt	r4, r4, #1	; 0x1
  4fbcb8:	e28d206c 	add	r2, sp, #108	; 0x6c
  4fbcbc:	e1a01004 	mov	r1, r4
  4fbcc0:	e0856004 	add	r6, r5, r4
  4fbcc4:	e1a00007 	mov	r0, r7
  4fbcc8:	e28d8060 	add	r8, sp, #96	; 0x60
  4fbccc:	eddf7ae8 	flds	s15, [pc, #928]
  4fbcd0:	edcd7a1a 	fsts	s15, [sp, #104]
  4fbcd4:	edcd7a1b 	fsts	s15, [sp, #108]
  4fbcd8:	edcd7a1c 	fsts	s15, [sp, #112]
  4fbcdc:	edcd7a1d 	fsts	s15, [sp, #116]
  4fbce0:	edcd7a18 	fsts	s15, [sp, #96]
  4fbce4:	edcd7a19 	fsts	s15, [sp, #100]
  4fbce8:	ebfecc6f 	bl	4aeeac <_ZNK4Path11getWaypointEiRN6glitch4core8vector3dIfEE>
  4fbcec:	e1a00007 	mov	r0, r7
  4fbcf0:	e1a01006 	mov	r1, r6
  4fbcf4:	e1a02008 	mov	r2, r8
  4fbcf8:	ebfecc6b 	bl	4aeeac <_ZNK4Path11getWaypointEiRN6glitch4core8vector3dIfEE>
  4fbcfc:	eddd6a19 	flds	s13, [sp, #100]
  4fbd00:	ed9d4a1c 	flds	s8, [sp, #112]
  4fbd04:	ee768ac4 	fsubs	s17, s13, s8
  4fbd08:	eddd7a18 	flds	s15, [sp, #96]
  4fbd0c:	eddd3a1b 	flds	s7, [sp, #108]
  4fbd10:	ed9d6a1a 	flds	s12, [sp, #104]
  4fbd14:	eddd4a1d 	flds	s9, [sp, #116]
  4fbd18:	ee287aa8 	fmuls	s14, s17, s17
  4fbd1c:	ee378ae3 	fsubs	s16, s15, s7
  4fbd20:	ee087a08 	fmacs	s14, s16, s16
  4fbd24:	ee369a64 	fsubs	s18, s12, s9
  4fbd28:	ee097a09 	fmacs	s14, s18, s18
  4fbd2c:	eeb57a40 	fcmpzs	s14
  4fbd30:	eef1fa10 	fmstat
  4fbd34:	1a00009e 	bne	4fbfb4 <_ZN9EngineCar15movePointOnPathEbfRN6glitch4core8vector3dIfEERjRb+0x388>
  4fbd38:	e59d2004 	ldr	r2, [sp, #4]
  4fbd3c:	ed925a00 	flds	s10, [r2]
  4fbd40:	edd25a01 	flds	s11, [r2, #4]
  4fbd44:	ed927a02 	flds	s14, [r2, #8]
  4fbd48:	ee085a29 	fmacs	s10, s16, s19
  4fbd4c:	e28da054 	add	sl, sp, #84	; 0x54
  4fbd50:	e28d0048 	add	r0, sp, #72	; 0x48
  4fbd54:	e28d1024 	add	r1, sp, #36	; 0x24
  4fbd58:	e1a0200a 	mov	r2, sl
  4fbd5c:	edcd7a0c 	fsts	s15, [sp, #48]
  4fbd60:	edcd3a09 	fsts	s7, [sp, #36]
  4fbd64:	ed8d4a0a 	fsts	s8, [sp, #40]
  4fbd68:	edcd4a0b 	fsts	s9, [sp, #44]
  4fbd6c:	edcd6a0d 	fsts	s13, [sp, #52]
  4fbd70:	ed8d6a0e 	fsts	s12, [sp, #56]
  4fbd74:	ee495aa8 	fmacs	s11, s19, s17
  4fbd78:	ed8d5a15 	fsts	s10, [sp, #84]
  4fbd7c:	ee097a89 	fmacs	s14, s19, s18
  4fbd80:	edcd5a16 	fsts	s11, [sp, #88]
  4fbd84:	ed8d7a17 	fsts	s14, [sp, #92]
  4fbd88:	ebfb348d 	bl	3c8fc4 <_ZN16CollisionHelpers15getClosestPointERKN6glitch4core6line3dIfEERKNS1_8vector3dIfEE>
  4fbd8c:	ed9daa12 	flds	s20, [sp, #72]
  4fbd90:	eddd7a18 	flds	s15, [sp, #96]
  4fbd94:	eeb4aa67 	fcmps	s20, s15
  4fbd98:	e59d3004 	ldr	r3, [sp, #4]
  4fbd9c:	edddaa13 	flds	s21, [sp, #76]
  4fbda0:	ed935a00 	flds	s10, [r3]
  4fbda4:	ed937a01 	flds	s14, [r3, #4]
  4fbda8:	ed9dba14 	flds	s22, [sp, #80]
  4fbdac:	ed8d5a1b 	fsts	s10, [sp, #108]
  4fbdb0:	edd35a02 	flds	s11, [r3, #8]
  4fbdb4:	eef1fa10 	fmstat
  4fbdb8:	ed8d7a1c 	fsts	s14, [sp, #112]
  4fbdbc:	edcd5a1d 	fsts	s11, [sp, #116]
  4fbdc0:	1a000069 	bne	4fbf6c <_ZN9EngineCar15movePointOnPathEbfRN6glitch4core8vector3dIfEERjRb+0x340>
  4fbdc4:	eddd6a19 	flds	s13, [sp, #100]
  4fbdc8:	eef4aa66 	fcmps	s21, s13
  4fbdcc:	eef1fa10 	fmstat
  4fbdd0:	1a000065 	bne	4fbf6c <_ZN9EngineCar15movePointOnPathEbfRN6glitch4core8vector3dIfEERjRb+0x340>
  4fbdd4:	ed9d6a1a 	flds	s12, [sp, #104]
  4fbdd8:	eeb4ba46 	fcmps	s22, s12
  4fbddc:	eef1fa10 	fmstat
  4fbde0:	1a000061 	bne	4fbf6c <_ZN9EngineCar15movePointOnPathEbfRN6glitch4core8vector3dIfEERjRb+0x340>
  4fbde4:	e59720a8 	ldr	r2, [r7, #168]
  4fbde8:	e59730a4 	ldr	r3, [r7, #164]
  4fbdec:	e0633002 	rsb	r3, r3, r2
  4fbdf0:	e1a03143 	asr	r3, r3, #2
  4fbdf4:	e0832103 	add	r2, r3, r3, lsl #2
  4fbdf8:	e0822202 	add	r2, r2, r2, lsl #4
  4fbdfc:	e0822402 	add	r2, r2, r2, lsl #8
  4fbe00:	e0822802 	add	r2, r2, r2, lsl #16
  4fbe04:	e0833082 	add	r3, r3, r2, lsl #1
  4fbe08:	e2433001 	sub	r3, r3, #1	; 0x1
  4fbe0c:	e1560003 	cmp	r6, r3
  4fbe10:	0a000052 	beq	4fbf60 <_ZN9EngineCar15movePointOnPathEbfRN6glitch4core8vector3dIfEERjRb+0x334>
  4fbe14:	e3560000 	cmp	r6, #0	; 0x0
  4fbe18:	0a000050 	beq	4fbf60 <_ZN9EngineCar15movePointOnPathEbfRN6glitch4core8vector3dIfEERjRb+0x334>
  4fbe1c:	eef7ba00 	fconsts	s23, #112
  4fbe20:	e0866005 	add	r6, r6, r5
  4fbe24:	e28d903c 	add	r9, sp, #60	; 0x3c
  4fbe28:	e28db00c 	add	fp, sp, #12	; 0xc
  4fbe2c:	ee367ac7 	fsubs	s14, s13, s14
  4fbe30:	edcd7a1b 	fsts	s15, [sp, #108]
  4fbe34:	ed8d6a1d 	fsts	s12, [sp, #116]
  4fbe38:	e1a01006 	mov	r1, r6
  4fbe3c:	e1a02008 	mov	r2, r8
  4fbe40:	e1a00007 	mov	r0, r7
  4fbe44:	edcd6a1c 	fsts	s13, [sp, #112]
  4fbe48:	e0844005 	add	r4, r4, r5
  4fbe4c:	ee277a07 	fmuls	s14, s14, s14
  4fbe50:	ee777ac5 	fsubs	s15, s15, s10
  4fbe54:	ee077aa7 	fmacs	s14, s15, s15
  4fbe58:	ee366a65 	fsubs	s12, s12, s11
  4fbe5c:	ee067a06 	fmacs	s14, s12, s12
  4fbe60:	eeb17ac7 	fsqrts	s14, s14
  4fbe64:	ee799ac7 	fsubs	s19, s19, s14
  4fbe68:	ebfecc0f 	bl	4aeeac <_ZNK4Path11getWaypointEiRN6glitch4core8vector3dIfEE>
  4fbe6c:	eddd6a19 	flds	s13, [sp, #100]
  4fbe70:	ed9d5a1c 	flds	s10, [sp, #112]
  4fbe74:	eddd7a18 	flds	s15, [sp, #96]
  4fbe78:	eddd4a1b 	flds	s9, [sp, #108]
  4fbe7c:	ed9d6a1a 	flds	s12, [sp, #104]
  4fbe80:	eddd5a1d 	flds	s11, [sp, #116]
  4fbe84:	ee768ac5 	fsubs	s17, s13, s10
  4fbe88:	ee287aa8 	fmuls	s14, s17, s17
  4fbe8c:	ee378ae4 	fsubs	s16, s15, s9
  4fbe90:	ee087a08 	fmacs	s14, s16, s16
  4fbe94:	ee369a65 	fsubs	s18, s12, s11
  4fbe98:	ee097a09 	fmacs	s14, s18, s18
  4fbe9c:	eeb57a40 	fcmpzs	s14
  4fbea0:	eef1fa10 	fmstat
  4fbea4:	1a00005b 	bne	4fc018 <_ZN9EngineCar15movePointOnPathEbfRN6glitch4core8vector3dIfEERjRb+0x3ec>
  4fbea8:	ee08aa29 	fmacs	s20, s16, s19
  4fbeac:	e1a00009 	mov	r0, r9
  4fbeb0:	e1a0100b 	mov	r1, fp
  4fbeb4:	e1a0200a 	mov	r2, sl
  4fbeb8:	edcd7a06 	fsts	s15, [sp, #24]
  4fbebc:	edcd6a07 	fsts	s13, [sp, #28]
  4fbec0:	ed8d6a08 	fsts	s12, [sp, #32]
  4fbec4:	edcd4a03 	fsts	s9, [sp, #12]
  4fbec8:	ed8d5a04 	fsts	s10, [sp, #16]
  4fbecc:	edcd5a05 	fsts	s11, [sp, #20]
  4fbed0:	ee49aaa8 	fmacs	s21, s19, s17
  4fbed4:	ed8daa15 	fsts	s20, [sp, #84]
  4fbed8:	ee09ba89 	fmacs	s22, s19, s18
  4fbedc:	edcdaa16 	fsts	s21, [sp, #88]
  4fbee0:	ed8dba17 	fsts	s22, [sp, #92]
  4fbee4:	ebfb3436 	bl	3c8fc4 <_ZN16CollisionHelpers15getClosestPointERKN6glitch4core6line3dIfEERKNS1_8vector3dIfEE>
  4fbee8:	ed9daa0f 	flds	s20, [sp, #60]
  4fbeec:	eddd7a18 	flds	s15, [sp, #96]
  4fbef0:	eeb4aa67 	fcmps	s20, s15
  4fbef4:	edddaa10 	flds	s21, [sp, #64]
  4fbef8:	ed9dba11 	flds	s22, [sp, #68]
  4fbefc:	eef1fa10 	fmstat
  4fbf00:	1a000019 	bne	4fbf6c <_ZN9EngineCar15movePointOnPathEbfRN6glitch4core8vector3dIfEERjRb+0x340>
  4fbf04:	eddd6a19 	flds	s13, [sp, #100]
  4fbf08:	eef4aa66 	fcmps	s21, s13
  4fbf0c:	eef1fa10 	fmstat
  4fbf10:	1a000015 	bne	4fbf6c <_ZN9EngineCar15movePointOnPathEbfRN6glitch4core8vector3dIfEERjRb+0x340>
  4fbf14:	ed9d6a1a 	flds	s12, [sp, #104]
  4fbf18:	eeb4ba46 	fcmps	s22, s12
  4fbf1c:	eef1fa10 	fmstat
  4fbf20:	1a000011 	bne	4fbf6c <_ZN9EngineCar15movePointOnPathEbfRN6glitch4core8vector3dIfEERjRb+0x340>
  4fbf24:	e59710a8 	ldr	r1, [r7, #168]
  4fbf28:	e0863005 	add	r3, r6, r5
  4fbf2c:	e59720a4 	ldr	r2, [r7, #164]
  4fbf30:	e0622001 	rsb	r2, r2, r1
  4fbf34:	e1a02142 	asr	r2, r2, #2
  4fbf38:	e0821102 	add	r1, r2, r2, lsl #2
  4fbf3c:	e0811201 	add	r1, r1, r1, lsl #4
  4fbf40:	e0811401 	add	r1, r1, r1, lsl #8
  4fbf44:	e0811801 	add	r1, r1, r1, lsl #16
  4fbf48:	e0821081 	add	r1, r2, r1, lsl #1
  4fbf4c:	e2411001 	sub	r1, r1, #1	; 0x1
  4fbf50:	e1510006 	cmp	r1, r6
  4fbf54:	0a000001 	beq	4fbf60 <_ZN9EngineCar15movePointOnPathEbfRN6glitch4core8vector3dIfEERjRb+0x334>
  4fbf58:	e1530005 	cmp	r3, r5
  4fbf5c:	1a00003f 	bne	4fc060 <_ZN9EngineCar15movePointOnPathEbfRN6glitch4core8vector3dIfEERjRb+0x434>
  4fbf60:	e59d10c4 	ldr	r1, [sp, #196]
  4fbf64:	e3a03001 	mov	r3, #1	; 0x1
  4fbf68:	e5c13000 	strb	r3, [r1]
  4fbf6c:	e59d20c0 	ldr	r2, [sp, #192]
  4fbf70:	e3550001 	cmp	r5, #1	; 0x1
  4fbf74:	11a04006 	movne	r4, r6
  4fbf78:	e5824000 	str	r4, [r2]
  4fbf7c:	e59d3004 	ldr	r3, [sp, #4]
  4fbf80:	ed83ba02 	fsts	s22, [r3, #8]
  4fbf84:	ed83aa00 	fsts	s20, [r3]
  4fbf88:	edc3aa01 	fsts	s21, [r3, #4]
  4fbf8c:	e28dd07c 	add	sp, sp, #124	; 0x7c
  4fbf90:	ecbd8b08 	vldmia	sp!, {d8-d11}
  4fbf94:	e8bd8ff0 	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
  4fbf98:	eef57ac0 	fcmpezs	s15
  4fbf9c:	eef1fa10 	fmstat
  4fbfa0:	baffff35 	blt	4fbc7c <_ZN9EngineCar15movePointOnPathEbfRN6glitch4core8vector3dIfEERjRb+0x50>
  4fbfa4:	e59d10c0 	ldr	r1, [sp, #192]
  4fbfa8:	e3a05001 	mov	r5, #1	; 0x1
  4fbfac:	e5914000 	ldr	r4, [r1]
  4fbfb0:	eaffff40 	b	4fbcb8 <_ZN9EngineCar15movePointOnPathEbfRN6glitch4core8vector3dIfEERjRb+0x8c>
  4fbfb4:	eef15ac7 	fsqrts	s11, s14
  4fbfb8:	eef45a65 	fcmps	s11, s11
  4fbfbc:	eef1fa10 	fmstat
  4fbfc0:	1a000005 	bne	4fbfdc <_ZN9EngineCar15movePointOnPathEbfRN6glitch4core8vector3dIfEERjRb+0x3b0>
  4fbfc4:	eeb77a00 	fconsts	s14, #112
  4fbfc8:	ee877a25 	fdivs	s14, s14, s11
  4fbfcc:	ee299a07 	fmuls	s18, s18, s14
  4fbfd0:	ee288a07 	fmuls	s16, s16, s14
  4fbfd4:	ee688a87 	fmuls	s17, s17, s14
  4fbfd8:	eaffff56 	b	4fbd38 <_ZN9EngineCar15movePointOnPathEbfRN6glitch4core8vector3dIfEERjRb+0x10c>
  4fbfdc:	ee170a10 	fmrs	r0, s14
  4fbfe0:	ebf9d210 	bl	370828 <_ZN3glf11GlobalsBaseD1Ev-0xd20>
  4fbfe4:	eeb77a00 	fconsts	s14, #112
  4fbfe8:	eddd7a18 	flds	s15, [sp, #96]
  4fbfec:	eddd6a19 	flds	s13, [sp, #100]
  4fbff0:	ed9d6a1a 	flds	s12, [sp, #104]
  4fbff4:	eddd3a1b 	flds	s7, [sp, #108]
  4fbff8:	ed9d4a1c 	flds	s8, [sp, #112]
  4fbffc:	eddd4a1d 	flds	s9, [sp, #116]
  4fc000:	ee050a90 	fmsr	s11, r0
  4fc004:	ee877a25 	fdivs	s14, s14, s11
  4fc008:	ee299a07 	fmuls	s18, s18, s14
  4fc00c:	ee288a07 	fmuls	s16, s16, s14
  4fc010:	ee688a87 	fmuls	s17, s17, s14
  4fc014:	eaffff47 	b	4fbd38 <_ZN9EngineCar15movePointOnPathEbfRN6glitch4core8vector3dIfEERjRb+0x10c>
  4fc018:	eeb14ac7 	fsqrts	s8, s14
  4fc01c:	ee170a10 	fmrs	r0, s14
  4fc020:	eeb44a44 	fcmps	s8, s8
  4fc024:	eef1fa10 	fmstat
  4fc028:	0a000007 	beq	4fc04c <_ZN9EngineCar15movePointOnPathEbfRN6glitch4core8vector3dIfEERjRb+0x420>
  4fc02c:	ebf9d1fd 	bl	370828 <_ZN3glf11GlobalsBaseD1Ev-0xd20>
  4fc030:	eddd7a18 	flds	s15, [sp, #96]
  4fc034:	eddd6a19 	flds	s13, [sp, #100]
  4fc038:	ed9d6a1a 	flds	s12, [sp, #104]
  4fc03c:	eddd4a1b 	flds	s9, [sp, #108]
  4fc040:	ed9d5a1c 	flds	s10, [sp, #112]
  4fc044:	eddd5a1d 	flds	s11, [sp, #116]
  4fc048:	ee040a10 	fmsr	s8, r0
  4fc04c:	ee8b7a84 	fdivs	s14, s23, s8
  4fc050:	ee299a07 	fmuls	s18, s18, s14
  4fc054:	ee288a07 	fmuls	s16, s16, s14
  4fc058:	ee688a87 	fmuls	s17, s17, s14
  4fc05c:	eaffff91 	b	4fbea8 <_ZN9EngineCar15movePointOnPathEbfRN6glitch4core8vector3dIfEERjRb+0x27c>
  4fc060:	e1a06003 	mov	r6, r3
  4fc064:	ed9d5a1b 	flds	s10, [sp, #108]
  4fc068:	ed9d7a1c 	flds	s14, [sp, #112]
  4fc06c:	eddd5a1d 	flds	s11, [sp, #116]
  4fc070:	eaffff6d 	b	4fbe2c <_ZN9EngineCar15movePointOnPathEbfRN6glitch4core8vector3dIfEERjRb+0x200>
  4fc074:	00000000 	.word	0x00000000

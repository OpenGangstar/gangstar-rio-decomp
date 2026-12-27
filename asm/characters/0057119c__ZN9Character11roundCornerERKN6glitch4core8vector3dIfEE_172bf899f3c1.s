/* _ZN9Character11roundCornerERKN6glitch4core8vector3dIfEE
 * Character::roundCorner(glitch::core::vector3d<float> const&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 18431
 * Address: 0x0057119c  Size: 0x158
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Character; source candidate from embedded path
 * Source file candidate: Character.cpp
 * Section: .text
 * Alias symbol indices: 18431
 * Status: analysis listing
 */

0057119c <_ZN9Character11roundCornerERKN6glitch4core8vector3dIfEE>:
  57119c:	e92d4010 	push	{r4, lr}
  5711a0:	e2802e87 	add	r2, r0, #2160	; 0x870
  5711a4:	edd27a00 	flds	s15, [r2]
  5711a8:	eef57a40 	fcmpzs	s15
  5711ac:	e24dd020 	sub	sp, sp, #32	; 0x20
  5711b0:	e1a04000 	mov	r4, r0
  5711b4:	e1a03001 	mov	r3, r1
  5711b8:	eef1fa10 	fmstat
  5711bc:	0a000032 	beq	57128c <_ZN9Character11roundCornerERKN6glitch4core8vector3dIfEE+0xf0>
  5711c0:	e280ce87 	add	ip, r0, #2160	; 0x870
  5711c4:	e2802e87 	add	r2, r0, #2160	; 0x870
  5711c8:	e28cc004 	add	ip, ip, #4	; 0x4
  5711cc:	e2822008 	add	r2, r2, #8	; 0x8
  5711d0:	ed9c7a00 	flds	s14, [ip]
  5711d4:	edd26a00 	flds	s13, [r2]
  5711d8:	ed936a00 	flds	s12, [r3]
  5711dc:	ee777a86 	fadds	s15, s15, s12
  5711e0:	e28d0014 	add	r0, sp, #20	; 0x14
  5711e4:	e1a01004 	mov	r1, r4
  5711e8:	e5942000 	ldr	r2, [r4]
  5711ec:	ee17ca90 	fmrs	ip, s15
  5711f0:	e584c870 	str	ip, [r4, #2160]
  5711f4:	edd37a01 	flds	s15, [r3, #4]
  5711f8:	ee377a27 	fadds	s14, s14, s15
  5711fc:	ee17ca10 	fmrs	ip, s14
  571200:	e584c874 	str	ip, [r4, #2164]
  571204:	edd37a02 	flds	s15, [r3, #8]
  571208:	ee766aa7 	fadds	s13, s13, s15
  57120c:	ee163a90 	fmrs	r3, s13
  571210:	e5843878 	str	r3, [r4, #2168]
  571214:	e1a0e00f 	mov	lr, pc
  571218:	e592f06c 	ldr	pc, [r2, #108]
  57121c:	e2842e87 	add	r2, r4, #2160	; 0x870
  571220:	e2843e87 	add	r3, r4, #2160	; 0x870
  571224:	eddf6a31 	flds	s13, [pc, #196]
  571228:	e284ce87 	add	ip, r4, #2160	; 0x870
  57122c:	e2822004 	add	r2, r2, #4	; 0x4
  571230:	eddc4a00 	flds	s9, [ip]
  571234:	edd25a00 	flds	s11, [r2]
  571238:	e2833008 	add	r3, r3, #8	; 0x8
  57123c:	ed9d6a05 	flds	s12, [sp, #20]
  571240:	ed935a00 	flds	s10, [r3]
  571244:	eddd7a06 	flds	s15, [sp, #24]
  571248:	ed9d7a07 	flds	s14, [sp, #28]
  57124c:	ee046aa6 	fmacs	s12, s9, s13
  571250:	e1a00004 	mov	r0, r4
  571254:	e28d1008 	add	r1, sp, #8	; 0x8
  571258:	e3a02064 	mov	r2, #100	; 0x64
  57125c:	e3a03001 	mov	r3, #1	; 0x1
  571260:	e3a0c000 	mov	ip, #0	; 0x0
  571264:	e58dc004 	str	ip, [sp, #4]
  571268:	e58dc000 	str	ip, [sp]
  57126c:	ee057a26 	fmacs	s14, s10, s13
  571270:	ed8d6a02 	fsts	s12, [sp, #8]
  571274:	ee457aa6 	fmacs	s15, s11, s13
  571278:	ed8d7a04 	fsts	s14, [sp, #16]
  57127c:	edcd7a03 	fsts	s15, [sp, #12]
  571280:	eb00001b 	bl	5712f4 <_ZN9Character14setDestinationERKN6glitch4core8vector3dIfEEibbb>
  571284:	e28dd020 	add	sp, sp, #32	; 0x20
  571288:	e8bd8010 	pop	{r4, pc}
  57128c:	e280ce87 	add	ip, r0, #2160	; 0x870
  571290:	e28cc004 	add	ip, ip, #4	; 0x4
  571294:	ed9c7a00 	flds	s14, [ip]
  571298:	eeb57a40 	fcmpzs	s14
  57129c:	eef1fa10 	fmstat
  5712a0:	12802e87 	addne	r2, r0, #2160	; 0x870
  5712a4:	12822008 	addne	r2, r2, #8	; 0x8
  5712a8:	1dd26a00 	fldsne	s13, [r2]
  5712ac:	1affffc9 	bne	5711d8 <_ZN9Character11roundCornerERKN6glitch4core8vector3dIfEE+0x3c>
  5712b0:	e280ce87 	add	ip, r0, #2160	; 0x870
  5712b4:	e28cc008 	add	ip, ip, #8	; 0x8
  5712b8:	eddc6a00 	flds	s13, [ip]
  5712bc:	eef56a40 	fcmpzs	s13
  5712c0:	eef1fa10 	fmstat
  5712c4:	1affffc3 	bne	5711d8 <_ZN9Character11roundCornerERKN6glitch4core8vector3dIfEE+0x3c>
  5712c8:	edd17a00 	flds	s15, [r1]
  5712cc:	ee17ca90 	fmrs	ip, s15
  5712d0:	e580c870 	str	ip, [r0, #2160]
  5712d4:	edd17a01 	flds	s15, [r1, #4]
  5712d8:	ee172a90 	fmrs	r2, s15
  5712dc:	e5802874 	str	r2, [r0, #2164]
  5712e0:	edd17a02 	flds	s15, [r1, #8]
  5712e4:	ee173a90 	fmrs	r3, s15
  5712e8:	e5803878 	str	r3, [r0, #2168]
  5712ec:	eaffffe4 	b	571284 <_ZN9Character11roundCornerERKN6glitch4core8vector3dIfEE+0xe8>
  5712f0:	43fa0000 	.word	0x43fa0000

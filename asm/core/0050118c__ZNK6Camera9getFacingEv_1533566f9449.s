/* _ZNK6Camera9getFacingEv
 * Camera::getFacing() const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 20094
 * Address: 0x0050118c  Size: 0xe0
 * Instruction mode: ARM
 * Gameplay area: core
 * Component: unassigned
 * Attribution evidence: symbol scope:Camera; source candidate from embedded path
 * Source file candidate: Camera.cpp
 * Section: .text
 * Alias symbol indices: 20094
 * Status: analysis listing
 */

0050118c <_ZNK6Camera9getFacingEv>:
  50118c:	e92d4030 	push	{r4, r5, lr}
  501190:	e1a05001 	mov	r5, r1
  501194:	e24dd014 	sub	sp, sp, #20	; 0x14
  501198:	e1a04000 	mov	r4, r0
  50119c:	e5913000 	ldr	r3, [r1]
  5011a0:	e28d0004 	add	r0, sp, #4	; 0x4
  5011a4:	e1a0e00f 	mov	lr, pc
  5011a8:	e593f00c 	ldr	pc, [r3, #12]
  5011ac:	e1a00005 	mov	r0, r5
  5011b0:	e5953000 	ldr	r3, [r5]
  5011b4:	e1a0e00f 	mov	lr, pc
  5011b8:	e593f008 	ldr	pc, [r3, #8]
  5011bc:	eddd6a01 	flds	s13, [sp, #4]
  5011c0:	edc46a00 	fsts	s13, [r4]
  5011c4:	eddd7a02 	flds	s15, [sp, #8]
  5011c8:	edc47a01 	fsts	s15, [r4, #4]
  5011cc:	ed9d7a03 	flds	s14, [sp, #12]
  5011d0:	ed847a02 	fsts	s14, [r4, #8]
  5011d4:	ed906a00 	flds	s12, [r0]
  5011d8:	ee766ac6 	fsubs	s13, s13, s12
  5011dc:	edc46a00 	fsts	s13, [r4]
  5011e0:	ed906a01 	flds	s12, [r0, #4]
  5011e4:	ee376ac6 	fsubs	s12, s15, s12
  5011e8:	ee667a06 	fmuls	s15, s12, s12
  5011ec:	ed846a01 	fsts	s12, [r4, #4]
  5011f0:	ed906a02 	flds	s12, [r0, #8]
  5011f4:	ee467aa6 	fmacs	s15, s13, s13
  5011f8:	ee377a46 	fsubs	s14, s14, s12
  5011fc:	ee477a07 	fmacs	s15, s14, s14
  501200:	ed847a02 	fsts	s14, [r4, #8]
  501204:	eef57a40 	fcmpzs	s15
  501208:	eef1fa10 	fmstat
  50120c:	1a000002 	bne	50121c <_ZNK6Camera9getFacingEv+0x90>
  501210:	e1a00004 	mov	r0, r4
  501214:	e28dd014 	add	sp, sp, #20	; 0x14
  501218:	e8bd8030 	pop	{r4, r5, pc}
  50121c:	eeb17ae7 	fsqrts	s14, s15
  501220:	eeb47a47 	fcmps	s14, s14
  501224:	eef1fa10 	fmstat
  501228:	1a00000b 	bne	50125c <_ZNK6Camera9getFacingEv+0xd0>
  50122c:	eef77a00 	fconsts	s15, #112
  501230:	edd45a00 	flds	s11, [r4]
  501234:	edd46a01 	flds	s13, [r4, #4]
  501238:	ed946a02 	flds	s12, [r4, #8]
  50123c:	eec77a87 	fdivs	s15, s15, s14
  501240:	ee266a27 	fmuls	s12, s12, s15
  501244:	ee257aa7 	fmuls	s14, s11, s15
  501248:	ed846a02 	fsts	s12, [r4, #8]
  50124c:	ee667aa7 	fmuls	s15, s13, s15
  501250:	ed847a00 	fsts	s14, [r4]
  501254:	edc47a01 	fsts	s15, [r4, #4]
  501258:	eaffffec 	b	501210 <_ZNK6Camera9getFacingEv+0x84>
  50125c:	ee170a90 	fmrs	r0, s15
  501260:	ebf9bd70 	bl	370828 <_ZN3glf11GlobalsBaseD1Ev-0xd20>
  501264:	ee070a10 	fmsr	s14, r0
  501268:	eaffffef 	b	50122c <_ZNK6Camera9getFacingEv+0xa0>

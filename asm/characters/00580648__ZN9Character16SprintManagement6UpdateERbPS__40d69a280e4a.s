/* _ZN9Character16SprintManagement6UpdateERbPS_
 * Character::SprintManagement::Update(bool&, Character*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 35330
 * Address: 0x00580648  Size: 0x188
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Character; source candidate from embedded path
 * Source file candidate: Character.cpp
 * Section: .text
 * Alias symbol indices: 35330
 * Status: analysis listing
 */

00580648 <_ZN9Character16SprintManagement6UpdateERbPS_>:
  580648:	e5d13000 	ldrb	r3, [r1]
  58064c:	e92d41f0 	push	{r4, r5, r6, r7, r8, lr}
  580650:	e3530000 	cmp	r3, #0	; 0x0
  580654:	e59f4168 	ldr	r4, [pc, #360]	; 5807c4 <_ZN9Character16SprintManagement6UpdateERbPS_+0x17c>
  580658:	e1a06001 	mov	r6, r1
  58065c:	e1a05000 	mov	r5, r0
  580660:	e1a07002 	mov	r7, r2
  580664:	e08f4004 	add	r4, pc, r4
  580668:	0a000028 	beq	580710 <_ZN9Character16SprintManagement6UpdateERbPS_+0xc8>
  58066c:	e59f2154 	ldr	r2, [pc, #340]	; 5807c8 <_ZN9Character16SprintManagement6UpdateERbPS_+0x180>
  580670:	e3073abc 	movw	r3, #31420	; 0x7abc
  580674:	e3403001 	movt	r3, #1	; 0x1
  580678:	e7942002 	ldr	r2, [r4, r2]
  58067c:	e5922000 	ldr	r2, [r2]
  580680:	e7923003 	ldr	r3, [r2, r3]
  580684:	e593301c 	ldr	r3, [r3, #28]
  580688:	e1a00003 	mov	r0, r3
  58068c:	e5933000 	ldr	r3, [r3]
  580690:	e1a0e00f 	mov	lr, pc
  580694:	e593f010 	ldr	pc, [r3, #16]
  580698:	edd56a00 	flds	s13, [r5]
  58069c:	eef86a66 	fuitos	s13, s13
  5806a0:	edd57a01 	flds	s15, [r5, #4]
  5806a4:	ed957a04 	flds	s14, [r5, #16]
  5806a8:	e59f311c 	ldr	r3, [pc, #284]	; 5807cc <_ZN9Character16SprintManagement6UpdateERbPS_+0x184>
  5806ac:	e7943003 	ldr	r3, [r4, r3]
  5806b0:	eef87a67 	fuitos	s15, s15
  5806b4:	e5933000 	ldr	r3, [r3]
  5806b8:	ee050a10 	fmsr	s10, r0
  5806bc:	eeb86a45 	fuitos	s12, s10
  5806c0:	ee766a66 	fsubs	s13, s12, s13
  5806c4:	eec67aa7 	fdivs	s15, s13, s15
  5806c8:	ee777a67 	fsubs	s15, s14, s15
  5806cc:	eef57ac0 	fcmpezs	s15
  5806d0:	eef1fa10 	fmstat
  5806d4:	88bd81f0 	pophi	{r4, r5, r6, r7, r8, pc}
  5806d8:	e1570003 	cmp	r7, r3
  5806dc:	0a000033 	beq	5807b0 <_ZN9Character16SprintManagement6UpdateERbPS_+0x168>
  5806e0:	e3a03001 	mov	r3, #1	; 0x1
  5806e4:	eddf7a35 	flds	s15, [pc, #212]
  5806e8:	e5c53018 	strb	r3, [r5, #24]
  5806ec:	edc57a04 	fsts	s15, [r5, #16]
  5806f0:	e3a03000 	mov	r3, #0	; 0x0
  5806f4:	e5c63000 	strb	r3, [r6]
  5806f8:	e5953008 	ldr	r3, [r5, #8]
  5806fc:	e3530000 	cmp	r3, #0	; 0x0
  580700:	18bd81f0 	popne	{r4, r5, r6, r7, r8, pc}
  580704:	ebf8291d 	bl	38ab80 <_ZN11Application7getTimeEv>
  580708:	e5850008 	str	r0, [r5, #8]
  58070c:	e8bd81f0 	pop	{r4, r5, r6, r7, r8, pc}
  580710:	e5d03018 	ldrb	r3, [r0, #24]
  580714:	e3530000 	cmp	r3, #0	; 0x0
  580718:	0a00001e 	beq	580798 <_ZN9Character16SprintManagement6UpdateERbPS_+0x150>
  58071c:	e59f20a4 	ldr	r2, [pc, #164]	; 5807c8 <_ZN9Character16SprintManagement6UpdateERbPS_+0x180>
  580720:	e3073abc 	movw	r3, #31420	; 0x7abc
  580724:	e3403001 	movt	r3, #1	; 0x1
  580728:	e7942002 	ldr	r2, [r4, r2]
  58072c:	e5922000 	ldr	r2, [r2]
  580730:	e7923003 	ldr	r3, [r2, r3]
  580734:	e593301c 	ldr	r3, [r3, #28]
  580738:	e1a00003 	mov	r0, r3
  58073c:	e5933000 	ldr	r3, [r3]
  580740:	e1a0e00f 	mov	lr, pc
  580744:	e593f010 	ldr	pc, [r3, #16]
  580748:	ed956a02 	flds	s12, [r5, #8]
  58074c:	eeb86a46 	fuitos	s12, s12
  580750:	edd56a03 	flds	s13, [r5, #12]
  580754:	ed957a04 	flds	s14, [r5, #16]
  580758:	eef86a66 	fuitos	s13, s13
  58075c:	eef77a00 	fconsts	s15, #112
  580760:	ee050a10 	fmsr	s10, r0
  580764:	eef85a45 	fuitos	s11, s10
  580768:	ee356ac6 	fsubs	s12, s11, s12
  58076c:	eec66a26 	fdivs	s13, s12, s13
  580770:	ee367a87 	fadds	s14, s13, s14
  580774:	eeb47ae7 	fcmpes	s14, s15
  580778:	eef1fa10 	fmstat
  58077c:	b8bd81f0 	poplt	{r4, r5, r6, r7, r8, pc}
  580780:	e5d53018 	ldrb	r3, [r5, #24]
  580784:	edc57a04 	fsts	s15, [r5, #16]
  580788:	e3530000 	cmp	r3, #0	; 0x0
  58078c:	13a03000 	movne	r3, #0	; 0x0
  580790:	15c53018 	strbne	r3, [r5, #24]
  580794:	e8bd81f0 	pop	{r4, r5, r6, r7, r8, pc}
  580798:	eef77a00 	fconsts	s15, #112
  58079c:	ed907a04 	flds	s14, [r0, #16]
  5807a0:	eeb47ae7 	fcmpes	s14, s15
  5807a4:	eef1fa10 	fmstat
  5807a8:	4affffdb 	bmi	58071c <_ZN9Character16SprintManagement6UpdateERbPS_+0xd4>
  5807ac:	e8bd81f0 	pop	{r4, r5, r6, r7, r8, pc}
  5807b0:	e5973b40 	ldr	r3, [r7, #2880]
  5807b4:	e3530000 	cmp	r3, #0	; 0x0
  5807b8:	c8bd81f0 	popgt	{r4, r5, r6, r7, r8, pc}
  5807bc:	eaffffc7 	b	5806e0 <_ZN9Character16SprintManagement6UpdateERbPS_+0x98>
  5807c0:	00000000 	.word	0x00000000
  5807c4:	00904e40 	.word	0x00904e40
  5807c8:	000047e0 	.word	0x000047e0
  5807cc:	00003748 	.word	0x00003748

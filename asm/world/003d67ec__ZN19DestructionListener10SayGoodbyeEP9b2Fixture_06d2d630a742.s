/* _ZN19DestructionListener10SayGoodbyeEP9b2Fixture
 * DestructionListener::SayGoodbye(b2Fixture*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 15316
 * Address: 0x003d67ec  Size: 0x174
 * Instruction mode: ARM
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:DestructionListener
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 15316
 * Status: analysis listing
 */

003d67ec <_ZN19DestructionListener10SayGoodbyeEP9b2Fixture>:
  3d67ec:	e59f3164 	ldr	r3, [pc, #356]	; 3d6958 <_ZN19DestructionListener10SayGoodbyeEP9b2Fixture+0x16c>
  3d67f0:	e59f2164 	ldr	r2, [pc, #356]	; 3d695c <_ZN19DestructionListener10SayGoodbyeEP9b2Fixture+0x170>
  3d67f4:	e08f3003 	add	r3, pc, r3
  3d67f8:	e92d4010 	push	{r4, lr}
  3d67fc:	e7930002 	ldr	r0, [r3, r2]
  3d6800:	e1a04001 	mov	r4, r1
  3d6804:	e5901004 	ldr	r1, [r0, #4]
  3d6808:	e1510004 	cmp	r1, r4
  3d680c:	0a000049 	beq	3d6938 <_ZN19DestructionListener10SayGoodbyeEP9b2Fixture+0x14c>
  3d6810:	e5901170 	ldr	r1, [r0, #368]
  3d6814:	e1510004 	cmp	r1, r4
  3d6818:	02800f5b 	addeq	r0, r0, #364	; 0x16c
  3d681c:	0a000045 	beq	3d6938 <_ZN19DestructionListener10SayGoodbyeEP9b2Fixture+0x14c>
  3d6820:	e59012dc 	ldr	r1, [r0, #732]
  3d6824:	e1510004 	cmp	r1, r4
  3d6828:	02800fb6 	addeq	r0, r0, #728	; 0x2d8
  3d682c:	0a000041 	beq	3d6938 <_ZN19DestructionListener10SayGoodbyeEP9b2Fixture+0x14c>
  3d6830:	e5901448 	ldr	r1, [r0, #1096]
  3d6834:	e1510004 	cmp	r1, r4
  3d6838:	02800d11 	addeq	r0, r0, #1088	; 0x440
  3d683c:	02800004 	addeq	r0, r0, #4	; 0x4
  3d6840:	0a00003c 	beq	3d6938 <_ZN19DestructionListener10SayGoodbyeEP9b2Fixture+0x14c>
  3d6844:	e59015b4 	ldr	r1, [r0, #1460]
  3d6848:	e1510004 	cmp	r1, r4
  3d684c:	02800e5b 	addeq	r0, r0, #1456	; 0x5b0
  3d6850:	0a000038 	beq	3d6938 <_ZN19DestructionListener10SayGoodbyeEP9b2Fixture+0x14c>
  3d6854:	e5901720 	ldr	r1, [r0, #1824]
  3d6858:	e1510004 	cmp	r1, r4
  3d685c:	02800e71 	addeq	r0, r0, #1808	; 0x710
  3d6860:	0280000c 	addeq	r0, r0, #12	; 0xc
  3d6864:	0a000033 	beq	3d6938 <_ZN19DestructionListener10SayGoodbyeEP9b2Fixture+0x14c>
  3d6868:	e590188c 	ldr	r1, [r0, #2188]
  3d686c:	e1510004 	cmp	r1, r4
  3d6870:	02800d22 	addeq	r0, r0, #2176	; 0x880
  3d6874:	02800008 	addeq	r0, r0, #8	; 0x8
  3d6878:	0a00002e 	beq	3d6938 <_ZN19DestructionListener10SayGoodbyeEP9b2Fixture+0x14c>
  3d687c:	e59019f8 	ldr	r1, [r0, #2552]
  3d6880:	e1510004 	cmp	r1, r4
  3d6884:	02800e9f 	addeq	r0, r0, #2544	; 0x9f0
  3d6888:	02800004 	addeq	r0, r0, #4	; 0x4
  3d688c:	0a000029 	beq	3d6938 <_ZN19DestructionListener10SayGoodbyeEP9b2Fixture+0x14c>
  3d6890:	e5901b64 	ldr	r1, [r0, #2916]
  3d6894:	e1510004 	cmp	r1, r4
  3d6898:	02800eb6 	addeq	r0, r0, #2912	; 0xb60
  3d689c:	0a000025 	beq	3d6938 <_ZN19DestructionListener10SayGoodbyeEP9b2Fixture+0x14c>
  3d68a0:	e5901cd0 	ldr	r1, [r0, #3280]
  3d68a4:	e1510004 	cmp	r1, r4
  3d68a8:	0a00001f 	beq	3d692c <_ZN19DestructionListener10SayGoodbyeEP9b2Fixture+0x140>
  3d68ac:	e5943020 	ldr	r3, [r4, #32]
  3d68b0:	e59330a4 	ldr	r3, [r3, #164]
  3d68b4:	e593300c 	ldr	r3, [r3, #12]
  3d68b8:	e3530000 	cmp	r3, #0	; 0x0
  3d68bc:	08bd8010 	popeq	{r4, pc}
  3d68c0:	e5d32554 	ldrb	r2, [r3, #1364]
  3d68c4:	e3520000 	cmp	r2, #0	; 0x0
  3d68c8:	0a000007 	beq	3d68ec <_ZN19DestructionListener10SayGoodbyeEP9b2Fixture+0x100>
  3d68cc:	e59325ac 	ldr	r2, [r3, #1452]
  3d68d0:	e3520000 	cmp	r2, #0	; 0x0
  3d68d4:	0a000004 	beq	3d68ec <_ZN19DestructionListener10SayGoodbyeEP9b2Fixture+0x100>
  3d68d8:	e5d2103a 	ldrb	r1, [r2, #58]
  3d68dc:	e3510000 	cmp	r1, #0	; 0x0
  3d68e0:	05922020 	ldreq	r2, [r2, #32]
  3d68e4:	059220a4 	ldreq	r2, [r2, #164]
  3d68e8:	0582100c 	streq	r1, [r2, #12]
  3d68ec:	e3a02000 	mov	r2, #0	; 0x0
  3d68f0:	e3a01001 	mov	r1, #1	; 0x1
  3d68f4:	eddf7a16 	flds	s15, [pc, #88]
  3d68f8:	e5c31557 	strb	r1, [r3, #1367]
  3d68fc:	e5c325b0 	strb	r2, [r3, #1456]
  3d6900:	e3a01004 	mov	r1, #4	; 0x4
  3d6904:	e5c32554 	strb	r2, [r3, #1364]
  3d6908:	e583155c 	str	r1, [r3, #1372]
  3d690c:	e3e01000 	mvn	r1, #0	; 0x0
  3d6910:	e5c32558 	strb	r2, [r3, #1368]
  3d6914:	e5831560 	str	r1, [r3, #1376]
  3d6918:	ee171a90 	fmrs	r1, s15
  3d691c:	e5c32559 	strb	r2, [r3, #1369]
  3d6920:	e5831564 	str	r1, [r3, #1380]
  3d6924:	e58325ac 	str	r2, [r3, #1452]
  3d6928:	e8bd8010 	pop	{r4, pc}
  3d692c:	e7930002 	ldr	r0, [r3, r2]
  3d6930:	e2800d33 	add	r0, r0, #3264	; 0xcc0
  3d6934:	e280000c 	add	r0, r0, #12	; 0xc
  3d6938:	ebffe664 	bl	3d02d0 <_ZN16DestructibleInfo6DeinitEv>
  3d693c:	e5943020 	ldr	r3, [r4, #32]
  3d6940:	e59330a4 	ldr	r3, [r3, #164]
  3d6944:	e593300c 	ldr	r3, [r3, #12]
  3d6948:	e3530000 	cmp	r3, #0	; 0x0
  3d694c:	1affffdb 	bne	3d68c0 <_ZN19DestructionListener10SayGoodbyeEP9b2Fixture+0xd4>
  3d6950:	e8bd8010 	pop	{r4, pc}
  3d6954:	00000000 	.word	0x00000000
  3d6958:	00aaecb0 	.word	0x00aaecb0
  3d695c:	00001134 	.word	0x00001134

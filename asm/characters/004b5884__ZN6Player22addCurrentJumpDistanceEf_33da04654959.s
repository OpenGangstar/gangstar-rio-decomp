/* _ZN6Player22addCurrentJumpDistanceEf
 * Player::addCurrentJumpDistance(float)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 9446
 * Address: 0x004b5884  Size: 0x118
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Player; source candidate from embedded path
 * Source file candidate: Player.cpp
 * Section: .text
 * Alias symbol indices: 9446
 * Status: analysis listing
 */

004b5884 <_ZN6Player22addCurrentJumpDistanceEf>:
  4b5884:	e92d41f0 	push	{r4, r5, r6, r7, r8, lr}
  4b5888:	ee071a10 	fmsr	s14, r1
  4b588c:	e5903c60 	ldr	r3, [r0, #3168]
  4b5890:	ee073a90 	fmsr	s15, r3
  4b5894:	eef87ae7 	fsitos	s15, s15
  4b5898:	e59f40ec 	ldr	r4, [pc, #236]	; 4b598c <_ZN6Player22addCurrentJumpDistanceEf+0x108>
  4b589c:	e59f50ec 	ldr	r5, [pc, #236]	; 4b5990 <_ZN6Player22addCurrentJumpDistanceEf+0x10c>
  4b58a0:	e24ddf42 	sub	sp, sp, #264	; 0x108
  4b58a4:	e08f4004 	add	r4, pc, r4
  4b58a8:	e30025dc 	movw	r2, #1500	; 0x5dc
  4b58ac:	e7943005 	ldr	r3, [r4, r5]
  4b58b0:	ee777a87 	fadds	s15, s15, s14
  4b58b4:	e5933000 	ldr	r3, [r3]
  4b58b8:	e58d3104 	str	r3, [sp, #260]
  4b58bc:	eefd7ae7 	ftosizs	s15, s15
  4b58c0:	ee173a90 	fmrs	r3, s15
  4b58c4:	e1530002 	cmp	r3, r2
  4b58c8:	e5803c60 	str	r3, [r0, #3168]
  4b58cc:	ca000006 	bgt	4b58ec <_ZN6Player22addCurrentJumpDistanceEf+0x68>
  4b58d0:	e7943005 	ldr	r3, [r4, r5]
  4b58d4:	e59d2104 	ldr	r2, [sp, #260]
  4b58d8:	e5933000 	ldr	r3, [r3]
  4b58dc:	e1520003 	cmp	r2, r3
  4b58e0:	1a000028 	bne	4b5988 <_ZN6Player22addCurrentJumpDistanceEf+0x104>
  4b58e4:	e28ddf42 	add	sp, sp, #264	; 0x108
  4b58e8:	e8bd81f0 	pop	{r4, r5, r6, r7, r8, pc}
  4b58ec:	e308251f 	movw	r2, #34079	; 0x851f
  4b58f0:	e1a0efc3 	asr	lr, r3, #31
  4b58f4:	e34521eb 	movt	r2, #20971	; 0x51eb
  4b58f8:	e3070ae8 	movw	r0, #31464	; 0x7ae8
  4b58fc:	e3400001 	movt	r0, #1	; 0x1
  4b5900:	e303121b 	movw	r1, #12827	; 0x321b
  4b5904:	e0c8c392 	smull	ip, r8, r2, r3
  4b5908:	e28d7004 	add	r7, sp, #4	; 0x4
  4b590c:	e59f3080 	ldr	r3, [pc, #128]	; 4b5994 <_ZN6Player22addCurrentJumpDistanceEf+0x110>
  4b5910:	e7943003 	ldr	r3, [r4, r3]
  4b5914:	e06e82c8 	rsb	r8, lr, r8, asr #5
  4b5918:	e593c000 	ldr	ip, [r3]
  4b591c:	e0883288 	add	r3, r8, r8, lsl #5
  4b5920:	e1a03083 	lsl	r3, r3, #1
  4b5924:	e79c0000 	ldr	r0, [ip, r0]
  4b5928:	e0c6c392 	smull	ip, r6, r2, r3
  4b592c:	e1a03fc3 	asr	r3, r3, #31
  4b5930:	e06362c6 	rsb	r6, r3, r6, asr #5
  4b5934:	eb01bb03 	bl	524548 <_ZNK13StringManager9getStringEi>
  4b5938:	e1a02008 	mov	r2, r8
  4b593c:	e1a03006 	mov	r3, r6
  4b5940:	e1a01000 	mov	r1, r0
  4b5944:	e1a00007 	mov	r0, r7
  4b5948:	ebfaee2f 	bl	37120c <_ZN3glf11GlobalsBaseD1Ev-0x33c>
  4b594c:	e59f3044 	ldr	r3, [pc, #68]	; 4b5998 <_ZN6Player22addCurrentJumpDistanceEf+0x114>
  4b5950:	e08f3003 	add	r3, pc, r3
  4b5954:	e5932000 	ldr	r2, [r3]
  4b5958:	e5836000 	str	r6, [r3]
  4b595c:	e1560002 	cmp	r6, r2
  4b5960:	0affffda 	beq	4b58d0 <_ZN6Player22addCurrentJumpDistanceEf+0x4c>
  4b5964:	ebfb6c28 	bl	390a0c <_ZN7MenuMgr11getInstanceEv>
  4b5968:	e5903004 	ldr	r3, [r0, #4]
  4b596c:	e3530000 	cmp	r3, #0	; 0x0
  4b5970:	0affffd6 	beq	4b58d0 <_ZN6Player22addCurrentJumpDistanceEf+0x4c>
  4b5974:	ebfb6c24 	bl	390a0c <_ZN7MenuMgr11getInstanceEv>
  4b5978:	e1a01007 	mov	r1, r7
  4b597c:	e5900004 	ldr	r0, [r0, #4]
  4b5980:	eb041faa 	bl	5bd830 <_ZN16InGameTextLayout26setReputationGainTextShortEPKc>
  4b5984:	eaffffd1 	b	4b58d0 <_ZN6Player22addCurrentJumpDistanceEf+0x4c>
  4b5988:	ebfaec27 	bl	370a2c <_ZN3glf11GlobalsBaseD1Ev-0xb1c>
  4b598c:	009cfc00 	.word	0x009cfc00
  4b5990:	00004038 	.word	0x00004038
  4b5994:	000047e0 	.word	0x000047e0
  4b5998:	00b78bd0 	.word	0x00b78bd0

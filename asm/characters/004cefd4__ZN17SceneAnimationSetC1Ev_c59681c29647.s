/* _ZN17SceneAnimationSetC1Ev
 * SceneAnimationSet::SceneAnimationSet()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 29259
 * Address: 0x004cefd4  Size: 0x80
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:SceneAnimationSet; source candidate from embedded path
 * Source file candidate: SceneAnimationSet.cpp
 * Section: .text
 * Alias symbol indices: 29259
 * Status: analysis listing
 */

004cefd4 <_ZN17SceneAnimationSetC1Ev>:
  4cefd4:	e59f3070 	ldr	r3, [pc, #112]	; 4cf04c <_ZN17SceneAnimationSetC1Ev+0x78>
  4cefd8:	e280c038 	add	ip, r0, #56	; 0x38
  4cefdc:	e59f106c 	ldr	r1, [pc, #108]	; 4cf050 <_ZN17SceneAnimationSetC1Ev+0x7c>
  4cefe0:	e08f3003 	add	r3, pc, r3
  4cefe4:	e92d0070 	push	{r4, r5, r6}
  4cefe8:	e7931001 	ldr	r1, [r3, r1]
  4cefec:	e2806014 	add	r6, r0, #20	; 0x14
  4ceff0:	e2805020 	add	r5, r0, #32	; 0x20
  4ceff4:	e280402c 	add	r4, r0, #44	; 0x2c
  4ceff8:	e3a03000 	mov	r3, #0	; 0x0
  4ceffc:	e2811008 	add	r1, r1, #8	; 0x8
  4cf000:	e5803004 	str	r3, [r0, #4]
  4cf004:	e5803008 	str	r3, [r0, #8]
  4cf008:	e5801000 	str	r1, [r0]
  4cf00c:	e580300c 	str	r3, [r0, #12]
  4cf010:	e5803010 	str	r3, [r0, #16]
  4cf014:	e5803014 	str	r3, [r0, #20]
  4cf018:	e5863008 	str	r3, [r6, #8]
  4cf01c:	e5863004 	str	r3, [r6, #4]
  4cf020:	e5803020 	str	r3, [r0, #32]
  4cf024:	e5853008 	str	r3, [r5, #8]
  4cf028:	e5853004 	str	r3, [r5, #4]
  4cf02c:	e580302c 	str	r3, [r0, #44]
  4cf030:	e5843008 	str	r3, [r4, #8]
  4cf034:	e5843004 	str	r3, [r4, #4]
  4cf038:	e5803038 	str	r3, [r0, #56]
  4cf03c:	e58c3008 	str	r3, [ip, #8]
  4cf040:	e58c3004 	str	r3, [ip, #4]
  4cf044:	e8bd0070 	pop	{r4, r5, r6}
  4cf048:	e12fff1e 	bx	lr
  4cf04c:	009b64c4 	.word	0x009b64c4
  4cf050:	00001d34 	.word	0x00001d34

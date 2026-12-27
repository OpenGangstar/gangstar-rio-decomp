/* _ZN17SceneAnimationSetC2Ei
 * SceneAnimationSet::SceneAnimationSet(int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 17948
 * Address: 0x004cf054  Size: 0x88
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:SceneAnimationSet; source candidate from embedded path
 * Source file candidate: SceneAnimationSet.cpp
 * Section: .text
 * Alias symbol indices: 17948
 * Status: analysis listing
 */

004cf054 <_ZN17SceneAnimationSetC2Ei>:
  4cf054:	e59f2078 	ldr	r2, [pc, #120]	; 4cf0d4 <_ZN17SceneAnimationSetC2Ei+0x80>
  4cf058:	e3a03000 	mov	r3, #0	; 0x0
  4cf05c:	e59fc074 	ldr	ip, [pc, #116]	; 4cf0d8 <_ZN17SceneAnimationSetC2Ei+0x84>
  4cf060:	e08f2002 	add	r2, pc, r2
  4cf064:	e92d41f0 	push	{r4, r5, r6, r7, r8, lr}
  4cf068:	e792c00c 	ldr	ip, [r2, ip]
  4cf06c:	e2807014 	add	r7, r0, #20	; 0x14
  4cf070:	e2806020 	add	r6, r0, #32	; 0x20
  4cf074:	e280502c 	add	r5, r0, #44	; 0x2c
  4cf078:	e280e038 	add	lr, r0, #56	; 0x38
  4cf07c:	e5803004 	str	r3, [r0, #4]
  4cf080:	e1a04000 	mov	r4, r0
  4cf084:	e5803008 	str	r3, [r0, #8]
  4cf088:	e28cc008 	add	ip, ip, #8	; 0x8
  4cf08c:	e580300c 	str	r3, [r0, #12]
  4cf090:	e580c000 	str	ip, [r0]
  4cf094:	e5803010 	str	r3, [r0, #16]
  4cf098:	e5803014 	str	r3, [r0, #20]
  4cf09c:	e5873008 	str	r3, [r7, #8]
  4cf0a0:	e5873004 	str	r3, [r7, #4]
  4cf0a4:	e5803020 	str	r3, [r0, #32]
  4cf0a8:	e5863008 	str	r3, [r6, #8]
  4cf0ac:	e5863004 	str	r3, [r6, #4]
  4cf0b0:	e580302c 	str	r3, [r0, #44]
  4cf0b4:	e5853008 	str	r3, [r5, #8]
  4cf0b8:	e5853004 	str	r3, [r5, #4]
  4cf0bc:	e5803038 	str	r3, [r0, #56]
  4cf0c0:	e58e3008 	str	r3, [lr, #8]
  4cf0c4:	e58e3004 	str	r3, [lr, #4]
  4cf0c8:	eb00007c 	bl	4cf2c0 <_ZN17SceneAnimationSet17setAnimDataBaseIdEi>
  4cf0cc:	e1a00004 	mov	r0, r4
  4cf0d0:	e8bd81f0 	pop	{r4, r5, r6, r7, r8, pc}
  4cf0d4:	009b6444 	.word	0x009b6444
  4cf0d8:	00001d34 	.word	0x00001d34

/* _ZN17SceneAnimationSetC1Ei
 * SceneAnimationSet::SceneAnimationSet(int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 15293
 * Address: 0x004cf0dc  Size: 0x88
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:SceneAnimationSet; source candidate from embedded path
 * Source file candidate: SceneAnimationSet.cpp
 * Section: .text
 * Alias symbol indices: 15293
 * Status: analysis listing
 */

004cf0dc <_ZN17SceneAnimationSetC1Ei>:
  4cf0dc:	e59f2078 	ldr	r2, [pc, #120]	; 4cf15c <_ZN17SceneAnimationSetC1Ei+0x80>
  4cf0e0:	e3a03000 	mov	r3, #0	; 0x0
  4cf0e4:	e59fc074 	ldr	ip, [pc, #116]	; 4cf160 <_ZN17SceneAnimationSetC1Ei+0x84>
  4cf0e8:	e08f2002 	add	r2, pc, r2
  4cf0ec:	e92d41f0 	push	{r4, r5, r6, r7, r8, lr}
  4cf0f0:	e792c00c 	ldr	ip, [r2, ip]
  4cf0f4:	e2807014 	add	r7, r0, #20	; 0x14
  4cf0f8:	e2806020 	add	r6, r0, #32	; 0x20
  4cf0fc:	e280502c 	add	r5, r0, #44	; 0x2c
  4cf100:	e280e038 	add	lr, r0, #56	; 0x38
  4cf104:	e5803004 	str	r3, [r0, #4]
  4cf108:	e1a04000 	mov	r4, r0
  4cf10c:	e5803008 	str	r3, [r0, #8]
  4cf110:	e28cc008 	add	ip, ip, #8	; 0x8
  4cf114:	e580300c 	str	r3, [r0, #12]
  4cf118:	e580c000 	str	ip, [r0]
  4cf11c:	e5803010 	str	r3, [r0, #16]
  4cf120:	e5803014 	str	r3, [r0, #20]
  4cf124:	e5873008 	str	r3, [r7, #8]
  4cf128:	e5873004 	str	r3, [r7, #4]
  4cf12c:	e5803020 	str	r3, [r0, #32]
  4cf130:	e5863008 	str	r3, [r6, #8]
  4cf134:	e5863004 	str	r3, [r6, #4]
  4cf138:	e580302c 	str	r3, [r0, #44]
  4cf13c:	e5853008 	str	r3, [r5, #8]
  4cf140:	e5853004 	str	r3, [r5, #4]
  4cf144:	e5803038 	str	r3, [r0, #56]
  4cf148:	e58e3008 	str	r3, [lr, #8]
  4cf14c:	e58e3004 	str	r3, [lr, #4]
  4cf150:	eb00005a 	bl	4cf2c0 <_ZN17SceneAnimationSet17setAnimDataBaseIdEi>
  4cf154:	e1a00004 	mov	r0, r4
  4cf158:	e8bd81f0 	pop	{r4, r5, r6, r7, r8, pc}
  4cf15c:	009b63bc 	.word	0x009b63bc
  4cf160:	00001d34 	.word	0x00001d34

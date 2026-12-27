/* _ZN17SceneAnimationSetC2Ev
 * SceneAnimationSet::SceneAnimationSet()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 4439
 * Address: 0x004cef54  Size: 0x80
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:SceneAnimationSet; source candidate from embedded path
 * Source file candidate: SceneAnimationSet.cpp
 * Section: .text
 * Alias symbol indices: 4439
 * Status: analysis listing
 */

004cef54 <_ZN17SceneAnimationSetC2Ev>:
  4cef54:	e59f3070 	ldr	r3, [pc, #112]	; 4cefcc <_ZN17SceneAnimationSetC2Ev+0x78>
  4cef58:	e280c038 	add	ip, r0, #56	; 0x38
  4cef5c:	e59f106c 	ldr	r1, [pc, #108]	; 4cefd0 <_ZN17SceneAnimationSetC2Ev+0x7c>
  4cef60:	e08f3003 	add	r3, pc, r3
  4cef64:	e92d0070 	push	{r4, r5, r6}
  4cef68:	e7931001 	ldr	r1, [r3, r1]
  4cef6c:	e2806014 	add	r6, r0, #20	; 0x14
  4cef70:	e2805020 	add	r5, r0, #32	; 0x20
  4cef74:	e280402c 	add	r4, r0, #44	; 0x2c
  4cef78:	e3a03000 	mov	r3, #0	; 0x0
  4cef7c:	e2811008 	add	r1, r1, #8	; 0x8
  4cef80:	e5803004 	str	r3, [r0, #4]
  4cef84:	e5803008 	str	r3, [r0, #8]
  4cef88:	e5801000 	str	r1, [r0]
  4cef8c:	e580300c 	str	r3, [r0, #12]
  4cef90:	e5803010 	str	r3, [r0, #16]
  4cef94:	e5803014 	str	r3, [r0, #20]
  4cef98:	e5863008 	str	r3, [r6, #8]
  4cef9c:	e5863004 	str	r3, [r6, #4]
  4cefa0:	e5803020 	str	r3, [r0, #32]
  4cefa4:	e5853008 	str	r3, [r5, #8]
  4cefa8:	e5853004 	str	r3, [r5, #4]
  4cefac:	e580302c 	str	r3, [r0, #44]
  4cefb0:	e5843008 	str	r3, [r4, #8]
  4cefb4:	e5843004 	str	r3, [r4, #4]
  4cefb8:	e5803038 	str	r3, [r0, #56]
  4cefbc:	e58c3008 	str	r3, [ip, #8]
  4cefc0:	e58c3004 	str	r3, [ip, #4]
  4cefc4:	e8bd0070 	pop	{r4, r5, r6}
  4cefc8:	e12fff1e 	bx	lr
  4cefcc:	009b6544 	.word	0x009b6544
  4cefd0:	00001d34 	.word	0x00001d34

/* _ZN10GPSManagerD1Ev
 * GPSManager::~GPSManager()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 32388
 * Address: 0x0043120c  Size: 0xb8
 * Instruction mode: ARM
 * Gameplay area: hud
 * Component: unassigned
 * Attribution evidence: symbol scope:GPSManager
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 32388
 * Status: analysis listing
 */

0043120c <_ZN10GPSManagerD1Ev>:
  43120c:	e92d4070 	push	{r4, r5, r6, lr}
  431210:	e5905000 	ldr	r5, [r0]
  431214:	e1a04000 	mov	r4, r0
  431218:	e3550000 	cmp	r5, #0	; 0x0
  43121c:	0a000003 	beq	431230 <_ZN10GPSManagerD1Ev+0x24>
  431220:	e1a00005 	mov	r0, r5
  431224:	ebffe9d3 	bl	42b978 <_ZN3GPSD1Ev>
  431228:	e1a00005 	mov	r0, r5
  43122c:	ebfd6d0c 	bl	38c664 <_ZdlPv>
  431230:	e5945004 	ldr	r5, [r4, #4]
  431234:	e3a03000 	mov	r3, #0	; 0x0
  431238:	e5843000 	str	r3, [r4]
  43123c:	e1550003 	cmp	r5, r3
  431240:	0a000003 	beq	431254 <_ZN10GPSManagerD1Ev+0x48>
  431244:	e1a00005 	mov	r0, r5
  431248:	ebffe9ca 	bl	42b978 <_ZN3GPSD1Ev>
  43124c:	e1a00005 	mov	r0, r5
  431250:	ebfd6d03 	bl	38c664 <_ZdlPv>
  431254:	e5940044 	ldr	r0, [r4, #68]
  431258:	e3a01000 	mov	r1, #0	; 0x0
  43125c:	e5841004 	str	r1, [r4, #4]
  431260:	e1500001 	cmp	r0, r1
  431264:	0a000000 	beq	43126c <_ZN10GPSManagerD1Ev+0x60>
  431268:	ebfd6c44 	bl	38c380 <_Z10CustomFreePvi>
  43126c:	e5945040 	ldr	r5, [r4, #64]
  431270:	e3550000 	cmp	r5, #0	; 0x0
  431274:	0a000007 	beq	431298 <_ZN10GPSManagerD1Ev+0x8c>
  431278:	e5953000 	ldr	r3, [r5]
  43127c:	e3530002 	cmp	r3, #2	; 0x2
  431280:	0a00000c 	beq	4312b8 <_ZN10GPSManagerD1Ev+0xac>
  431284:	e1a00005 	mov	r0, r5
  431288:	e3a01001 	mov	r1, #1	; 0x1
  43128c:	ebfd5679 	bl	386c78 <__aeabi_uwrite8+0x648>
  431290:	e3500000 	cmp	r0, #0	; 0x0
  431294:	0a000001 	beq	4312a0 <_ZN10GPSManagerD1Ev+0x94>
  431298:	e1a00004 	mov	r0, r4
  43129c:	e8bd8070 	pop	{r4, r5, r6, pc}
  4312a0:	e1a00005 	mov	r0, r5
  4312a4:	eb0c6846 	bl	74b3c4 <_ZN6glitch5video9CMaterialD1Ev>
  4312a8:	e1a00005 	mov	r0, r5
  4312ac:	ebfd6cec 	bl	38c664 <_ZdlPv>
  4312b0:	e1a00004 	mov	r0, r4
  4312b4:	e8bd8070 	pop	{r4, r5, r6, pc}
  4312b8:	e1a00005 	mov	r0, r5
  4312bc:	eb0c6ecb 	bl	74cdf0 <_ZNK6glitch5video9CMaterial23removeFromRootSceneNodeEv>
  4312c0:	eaffffef 	b	431284 <_ZN10GPSManagerD1Ev+0x78>

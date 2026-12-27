/* _ZN10GPSManagerD2Ev
 * GPSManager::~GPSManager()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 22443
 * Address: 0x00431154  Size: 0xb8
 * Instruction mode: ARM
 * Gameplay area: hud
 * Component: unassigned
 * Attribution evidence: symbol scope:GPSManager
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 22443
 * Status: analysis listing
 */

00431154 <_ZN10GPSManagerD2Ev>:
  431154:	e92d4070 	push	{r4, r5, r6, lr}
  431158:	e5905000 	ldr	r5, [r0]
  43115c:	e1a04000 	mov	r4, r0
  431160:	e3550000 	cmp	r5, #0	; 0x0
  431164:	0a000003 	beq	431178 <_ZN10GPSManagerD2Ev+0x24>
  431168:	e1a00005 	mov	r0, r5
  43116c:	ebffea01 	bl	42b978 <_ZN3GPSD1Ev>
  431170:	e1a00005 	mov	r0, r5
  431174:	ebfd6d3a 	bl	38c664 <_ZdlPv>
  431178:	e5945004 	ldr	r5, [r4, #4]
  43117c:	e3a03000 	mov	r3, #0	; 0x0
  431180:	e5843000 	str	r3, [r4]
  431184:	e1550003 	cmp	r5, r3
  431188:	0a000003 	beq	43119c <_ZN10GPSManagerD2Ev+0x48>
  43118c:	e1a00005 	mov	r0, r5
  431190:	ebffe9f8 	bl	42b978 <_ZN3GPSD1Ev>
  431194:	e1a00005 	mov	r0, r5
  431198:	ebfd6d31 	bl	38c664 <_ZdlPv>
  43119c:	e5940044 	ldr	r0, [r4, #68]
  4311a0:	e3a01000 	mov	r1, #0	; 0x0
  4311a4:	e5841004 	str	r1, [r4, #4]
  4311a8:	e1500001 	cmp	r0, r1
  4311ac:	0a000000 	beq	4311b4 <_ZN10GPSManagerD2Ev+0x60>
  4311b0:	ebfd6c72 	bl	38c380 <_Z10CustomFreePvi>
  4311b4:	e5945040 	ldr	r5, [r4, #64]
  4311b8:	e3550000 	cmp	r5, #0	; 0x0
  4311bc:	0a000007 	beq	4311e0 <_ZN10GPSManagerD2Ev+0x8c>
  4311c0:	e5953000 	ldr	r3, [r5]
  4311c4:	e3530002 	cmp	r3, #2	; 0x2
  4311c8:	0a00000c 	beq	431200 <_ZN10GPSManagerD2Ev+0xac>
  4311cc:	e1a00005 	mov	r0, r5
  4311d0:	e3a01001 	mov	r1, #1	; 0x1
  4311d4:	ebfd56a7 	bl	386c78 <__aeabi_uwrite8+0x648>
  4311d8:	e3500000 	cmp	r0, #0	; 0x0
  4311dc:	0a000001 	beq	4311e8 <_ZN10GPSManagerD2Ev+0x94>
  4311e0:	e1a00004 	mov	r0, r4
  4311e4:	e8bd8070 	pop	{r4, r5, r6, pc}
  4311e8:	e1a00005 	mov	r0, r5
  4311ec:	eb0c6874 	bl	74b3c4 <_ZN6glitch5video9CMaterialD1Ev>
  4311f0:	e1a00005 	mov	r0, r5
  4311f4:	ebfd6d1a 	bl	38c664 <_ZdlPv>
  4311f8:	e1a00004 	mov	r0, r4
  4311fc:	e8bd8070 	pop	{r4, r5, r6, pc}
  431200:	e1a00005 	mov	r0, r5
  431204:	eb0c6ef9 	bl	74cdf0 <_ZNK6glitch5video9CMaterial23removeFromRootSceneNodeEv>
  431208:	eaffffef 	b	4311cc <_ZN10GPSManagerD2Ev+0x78>

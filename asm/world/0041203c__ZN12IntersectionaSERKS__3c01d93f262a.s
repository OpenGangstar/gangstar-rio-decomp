/* _ZN12IntersectionaSERKS_
 * Intersection::operator=(Intersection const&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 17176
 * Address: 0x0041203c  Size: 0x124
 * Instruction mode: ARM
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:Intersection
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 17176
 * Status: analysis listing
 */

0041203c <_ZN12IntersectionaSERKS_>:
  41203c:	e1500001 	cmp	r0, r1
  412040:	e92d40f0 	push	{r4, r5, r6, r7, lr}
  412044:	e1a06000 	mov	r6, r0
  412048:	e24dd00c 	sub	sp, sp, #12	; 0xc
  41204c:	e1a04001 	mov	r4, r1
  412050:	0a000017 	beq	4120b4 <_ZN12IntersectionaSERKS_+0x78>
  412054:	e5905000 	ldr	r5, [r0]
  412058:	e5917000 	ldr	r7, [r1]
  41205c:	e1550000 	cmp	r5, r0
  412060:	0a00001f 	beq	4120e4 <_ZN12IntersectionaSERKS_+0xa8>
  412064:	e1570001 	cmp	r7, r1
  412068:	0a000007 	beq	41208c <_ZN12IntersectionaSERKS_+0x50>
  41206c:	e5973008 	ldr	r3, [r7, #8]
  412070:	e5853008 	str	r3, [r5, #8]
  412074:	e5955000 	ldr	r5, [r5]
  412078:	e5977000 	ldr	r7, [r7]
  41207c:	e1560005 	cmp	r6, r5
  412080:	0a000016 	beq	4120e0 <_ZN12IntersectionaSERKS_+0xa4>
  412084:	e1540007 	cmp	r4, r7
  412088:	1afffff7 	bne	41206c <_ZN12IntersectionaSERKS_+0x30>
  41208c:	e1560005 	cmp	r6, r5
  412090:	0a000007 	beq	4120b4 <_ZN12IntersectionaSERKS_+0x78>
  412094:	e5957000 	ldr	r7, [r5]
  412098:	e1a00005 	mov	r0, r5
  41209c:	eb20a4e5 	bl	c3b438 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x32fc>
  4120a0:	e1a00005 	mov	r0, r5
  4120a4:	ebfde96e 	bl	38c664 <_ZdlPv>
  4120a8:	e1560007 	cmp	r6, r7
  4120ac:	e1a05007 	mov	r5, r7
  4120b0:	1afffff7 	bne	412094 <_ZN12IntersectionaSERKS_+0x58>
  4120b4:	edd47a02 	flds	s15, [r4, #8]
  4120b8:	e1a00006 	mov	r0, r6
  4120bc:	edc67a02 	fsts	s15, [r6, #8]
  4120c0:	edd47a03 	flds	s15, [r4, #12]
  4120c4:	edc67a03 	fsts	s15, [r6, #12]
  4120c8:	edd47a04 	flds	s15, [r4, #16]
  4120cc:	edc67a04 	fsts	s15, [r6, #16]
  4120d0:	edd47a05 	flds	s15, [r4, #20]
  4120d4:	edc67a05 	fsts	s15, [r6, #20]
  4120d8:	e28dd00c 	add	sp, sp, #12	; 0xc
  4120dc:	e8bd80f0 	pop	{r4, r5, r6, r7, pc}
  4120e0:	e1a05006 	mov	r5, r6
  4120e4:	e1540007 	cmp	r4, r7
  4120e8:	11a0500d 	movne	r5, sp
  4120ec:	158d5000 	strne	r5, [sp]
  4120f0:	158d5004 	strne	r5, [sp, #4]
  4120f4:	0affffe4 	beq	41208c <_ZN12IntersectionaSERKS_+0x50>
  4120f8:	e3a0000c 	mov	r0, #12	; 0xc
  4120fc:	ebfde956 	bl	38c65c <_Znwj>
  412100:	e1a0100d 	mov	r1, sp
  412104:	e1a03000 	mov	r3, r0
  412108:	e3730008 	cmn	r3, #8	; 0x8
  41210c:	15972008 	ldrne	r2, [r7, #8]
  412110:	15832008 	strne	r2, [r3, #8]
  412114:	eb20a4c1 	bl	c3b420 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x32e4>
  412118:	e5977000 	ldr	r7, [r7]
  41211c:	e1540007 	cmp	r4, r7
  412120:	1afffff4 	bne	4120f8 <_ZN12IntersectionaSERKS_+0xbc>
  412124:	e59d1000 	ldr	r1, [sp]
  412128:	e1510005 	cmp	r1, r5
  41212c:	0affffe0 	beq	4120b4 <_ZN12IntersectionaSERKS_+0x78>
  412130:	e1a00006 	mov	r0, r6
  412134:	e1a0200d 	mov	r2, sp
  412138:	eb20a4a1 	bl	c3b3c4 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x3288>
  41213c:	e59d0000 	ldr	r0, [sp]
  412140:	e1500005 	cmp	r0, r5
  412144:	0affffda 	beq	4120b4 <_ZN12IntersectionaSERKS_+0x78>
  412148:	e5907000 	ldr	r7, [r0]
  41214c:	ebfde944 	bl	38c664 <_ZdlPv>
  412150:	e1570005 	cmp	r7, r5
  412154:	e1a00007 	mov	r0, r7
  412158:	1afffffa 	bne	412148 <_ZN12IntersectionaSERKS_+0x10c>
  41215c:	eaffffd4 	b	4120b4 <_ZN12IntersectionaSERKS_+0x78>

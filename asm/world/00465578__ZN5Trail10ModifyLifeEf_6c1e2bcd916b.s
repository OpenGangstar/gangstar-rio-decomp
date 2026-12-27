/* _ZN5Trail10ModifyLifeEf
 * Trail::ModifyLife(float)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 28770
 * Address: 0x00465578  Size: 0x7c
 * Instruction mode: ARM
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:Trail; source candidate from embedded path
 * Source file candidate: Trail.cpp
 * Section: .text
 * Alias symbol indices: 28770
 * Status: analysis listing
 */

00465578 <_ZN5Trail10ModifyLifeEf>:
  465578:	e5903010 	ldr	r3, [r0, #16]
  46557c:	ee071a10 	fmsr	s14, r1
  465580:	e3a01000 	mov	r1, #0	; 0x0
  465584:	e580102c 	str	r1, [r0, #44]
  465588:	e1530001 	cmp	r3, r1
  46558c:	d12fff1e 	bxle	lr
  465590:	e5902024 	ldr	r2, [r0, #36]
  465594:	e5923018 	ldr	r3, [r2, #24]
  465598:	e1530001 	cmp	r3, r1
  46559c:	c3a0c01c 	movgt	ip, #28	; 0x1c
  4655a0:	ca000006 	bgt	4655c0 <_ZN5Trail10ModifyLifeEf+0x48>
  4655a4:	e12fff1e 	bx	lr
  4655a8:	e5902024 	ldr	r2, [r0, #36]
  4655ac:	e082200c 	add	r2, r2, ip
  4655b0:	e28cc01c 	add	ip, ip, #28	; 0x1c
  4655b4:	e5923018 	ldr	r3, [r2, #24]
  4655b8:	e3530000 	cmp	r3, #0	; 0x0
  4655bc:	d12fff1e 	bxle	lr
  4655c0:	ee063a90 	fmsr	s13, r3
  4655c4:	eef87ae6 	fsitos	s15, s13
  4655c8:	e2811001 	add	r1, r1, #1	; 0x1
  4655cc:	ee677a87 	fmuls	s15, s15, s14
  4655d0:	eefd7ae7 	ftosizs	s15, s15
  4655d4:	edc27a06 	fsts	s15, [r2, #24]
  4655d8:	e5902010 	ldr	r2, [r0, #16]
  4655dc:	e590302c 	ldr	r3, [r0, #44]
  4655e0:	e1520001 	cmp	r2, r1
  4655e4:	e2833001 	add	r3, r3, #1	; 0x1
  4655e8:	e580302c 	str	r3, [r0, #44]
  4655ec:	caffffed 	bgt	4655a8 <_ZN5Trail10ModifyLifeEf+0x30>
  4655f0:	e12fff1e 	bx	lr

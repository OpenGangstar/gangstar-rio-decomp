/* _ZN7Jetpack4initEv
 * Jetpack::init()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 381
 * Address: 0x004ecd58  Size: 0x74
 * Instruction mode: ARM
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Jetpack; source candidate from embedded path
 * Source file candidate: Jetpack.cpp
 * Section: .text
 * Alias symbol indices: 381
 * Status: analysis listing
 */

004ecd58 <_ZN7Jetpack4initEv>:
  4ecd58:	e92d4010 	push	{r4, lr}
  4ecd5c:	e1a04000 	mov	r4, r0
  4ecd60:	eb04f470 	bl	629f28 <_ZN7Vehicle4initEv>
  4ecd64:	e3a03000 	mov	r3, #0	; 0x0
  4ecd68:	e3e02000 	mvn	r2, #0	; 0x0
  4ecd6c:	ed9f7a15 	flds	s14, [pc, #84]
  4ecd70:	e5c43870 	strb	r3, [r4, #2160]
  4ecd74:	ee171a10 	fmrs	r1, s14
  4ecd78:	e5843820 	str	r3, [r4, #2080]
  4ecd7c:	e5c438e4 	strb	r3, [r4, #2276]
  4ecd80:	eef77a00 	fconsts	s15, #112
  4ecd84:	e5c438e5 	strb	r3, [r4, #2277]
  4ecd88:	e584188c 	str	r1, [r4, #2188]
  4ecd8c:	e584287c 	str	r2, [r4, #2172]
  4ecd90:	e5841890 	str	r1, [r4, #2192]
  4ecd94:	e5841880 	str	r1, [r4, #2176]
  4ecd98:	e5841884 	str	r1, [r4, #2180]
  4ecd9c:	e5841888 	str	r1, [r4, #2184]
  4ecda0:	e58418a4 	str	r1, [r4, #2212]
  4ecda4:	e5842874 	str	r2, [r4, #2164]
  4ecda8:	e5842878 	str	r2, [r4, #2168]
  4ecdac:	e5943830 	ldr	r3, [r4, #2096]
  4ecdb0:	ea000000 	b	4ecdb8 <_ZN7Jetpack4initEv+0x60>
  4ecdb4:	ece37a01 	fstmias	r3!, {s15}
  4ecdb8:	e5942834 	ldr	r2, [r4, #2100]
  4ecdbc:	e1520003 	cmp	r2, r3
  4ecdc0:	1afffffb 	bne	4ecdb4 <_ZN7Jetpack4initEv+0x5c>
  4ecdc4:	e8bd8010 	pop	{r4, pc}
  4ecdc8:	00000000 	.word	0x00000000

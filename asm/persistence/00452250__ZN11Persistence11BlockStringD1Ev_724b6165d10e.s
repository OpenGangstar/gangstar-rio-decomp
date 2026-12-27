/* _ZN11Persistence11BlockStringD1Ev
 * Persistence::BlockString::~BlockString()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 12474
 * Address: 0x00452250  Size: 0x70
 * Instruction mode: ARM
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: symbol scope:Persistence; source candidate from embedded path
 * Source file candidate: Persistence.cpp
 * Section: .text
 * Alias symbol indices: 12474
 * Status: analysis listing
 */

00452250 <_ZN11Persistence11BlockStringD1Ev>:
  452250:	e59f305c 	ldr	r3, [pc, #92]	; 4522b4 <_ZN11Persistence11BlockStringD1Ev+0x64>
  452254:	e59f105c 	ldr	r1, [pc, #92]	; 4522b8 <_ZN11Persistence11BlockStringD1Ev+0x68>
  452258:	e08f3003 	add	r3, pc, r3
  45225c:	e59f2058 	ldr	r2, [pc, #88]	; 4522bc <_ZN11Persistence11BlockStringD1Ev+0x6c>
  452260:	e92d4070 	push	{r4, r5, r6, lr}
  452264:	e590500c 	ldr	r5, [r0, #12]
  452268:	e7931001 	ldr	r1, [r3, r1]
  45226c:	e1a04000 	mov	r4, r0
  452270:	e245500c 	sub	r5, r5, #12	; 0xc
  452274:	e7932002 	ldr	r2, [r3, r2]
  452278:	e1550001 	cmp	r5, r1
  45227c:	e2822008 	add	r2, r2, #8	; 0x8
  452280:	e5802000 	str	r2, [r0]
  452284:	1a000001 	bne	452290 <_ZN11Persistence11BlockStringD1Ev+0x40>
  452288:	e1a00004 	mov	r0, r4
  45228c:	e8bd8070 	pop	{r4, r5, r6, pc}
  452290:	e2850008 	add	r0, r5, #8	; 0x8
  452294:	e3e01000 	mvn	r1, #0	; 0x0
  452298:	eb20c710 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  45229c:	e3500000 	cmp	r0, #0	; 0x0
  4522a0:	cafffff8 	bgt	452288 <_ZN11Persistence11BlockStringD1Ev+0x38>
  4522a4:	e1a00005 	mov	r0, r5
  4522a8:	e3a01000 	mov	r1, #0	; 0x0
  4522ac:	ebfce833 	bl	38c380 <_Z10CustomFreePvi>
  4522b0:	eafffff4 	b	452288 <_ZN11Persistence11BlockStringD1Ev+0x38>
  4522b4:	00a3324c 	.word	0x00a3324c
  4522b8:	000041b8 	.word	0x000041b8
  4522bc:	00000adc 	.word	0x00000adc

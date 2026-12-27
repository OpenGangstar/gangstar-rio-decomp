/* _ZN11Persistence11BlockStringD2Ev
 * Persistence::BlockString::~BlockString()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 8556
 * Address: 0x004521e0  Size: 0x70
 * Instruction mode: ARM
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: symbol scope:Persistence; source candidate from embedded path
 * Source file candidate: Persistence.cpp
 * Section: .text
 * Alias symbol indices: 8556
 * Status: analysis listing
 */

004521e0 <_ZN11Persistence11BlockStringD2Ev>:
  4521e0:	e59f305c 	ldr	r3, [pc, #92]	; 452244 <_ZN11Persistence11BlockStringD2Ev+0x64>
  4521e4:	e59f105c 	ldr	r1, [pc, #92]	; 452248 <_ZN11Persistence11BlockStringD2Ev+0x68>
  4521e8:	e08f3003 	add	r3, pc, r3
  4521ec:	e59f2058 	ldr	r2, [pc, #88]	; 45224c <_ZN11Persistence11BlockStringD2Ev+0x6c>
  4521f0:	e92d4070 	push	{r4, r5, r6, lr}
  4521f4:	e590500c 	ldr	r5, [r0, #12]
  4521f8:	e7931001 	ldr	r1, [r3, r1]
  4521fc:	e1a04000 	mov	r4, r0
  452200:	e245500c 	sub	r5, r5, #12	; 0xc
  452204:	e7932002 	ldr	r2, [r3, r2]
  452208:	e1550001 	cmp	r5, r1
  45220c:	e2822008 	add	r2, r2, #8	; 0x8
  452210:	e5802000 	str	r2, [r0]
  452214:	1a000001 	bne	452220 <_ZN11Persistence11BlockStringD2Ev+0x40>
  452218:	e1a00004 	mov	r0, r4
  45221c:	e8bd8070 	pop	{r4, r5, r6, pc}
  452220:	e2850008 	add	r0, r5, #8	; 0x8
  452224:	e3e01000 	mvn	r1, #0	; 0x0
  452228:	eb20c72c 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  45222c:	e3500000 	cmp	r0, #0	; 0x0
  452230:	cafffff8 	bgt	452218 <_ZN11Persistence11BlockStringD2Ev+0x38>
  452234:	e1a00005 	mov	r0, r5
  452238:	e3a01000 	mov	r1, #0	; 0x0
  45223c:	ebfce84f 	bl	38c380 <_Z10CustomFreePvi>
  452240:	eafffff4 	b	452218 <_ZN11Persistence11BlockStringD2Ev+0x38>
  452244:	00a332bc 	.word	0x00a332bc
  452248:	000041b8 	.word	0x000041b8
  45224c:	00000adc 	.word	0x00000adc

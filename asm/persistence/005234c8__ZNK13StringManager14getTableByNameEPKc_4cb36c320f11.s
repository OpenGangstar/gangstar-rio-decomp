/* _ZNK13StringManager14getTableByNameEPKc
 * StringManager::getTableByName(char const*) const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 31709
 * Address: 0x005234c8  Size: 0x9c
 * Instruction mode: ARM
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: symbol scope:StringManager
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 31709
 * Status: analysis listing
 */

005234c8 <_ZNK13StringManager14getTableByNameEPKc>:
  5234c8:	e92d4ff8 	push	{r3, r4, r5, r6, r7, r8, r9, sl, fp, lr}
  5234cc:	e5903014 	ldr	r3, [r0, #20]
  5234d0:	e590a010 	ldr	sl, [r0, #16]
  5234d4:	e1a09001 	mov	r9, r1
  5234d8:	e06a3003 	rsb	r3, sl, r3
  5234dc:	e1a03143 	asr	r3, r3, #2
  5234e0:	e083b083 	add	fp, r3, r3, lsl #1
  5234e4:	e08bb20b 	add	fp, fp, fp, lsl #4
  5234e8:	e08bb40b 	add	fp, fp, fp, lsl #8
  5234ec:	e08bb80b 	add	fp, fp, fp, lsl #16
  5234f0:	e093b10b 	adds	fp, r3, fp, lsl #2
  5234f4:	0a000018 	beq	52355c <_ZNK13StringManager14getTableByNameEPKc+0x94>
  5234f8:	e1a00001 	mov	r0, r1
  5234fc:	e3a04000 	mov	r4, #0	; 0x0
  523500:	ebf93417 	bl	370564 <_ZN3glf11GlobalsBaseD1Ev-0xfe4>
  523504:	e1a05004 	mov	r5, r4
  523508:	e1a08000 	mov	r8, r0
  52350c:	ea000001 	b	523518 <_ZNK13StringManager14getTableByNameEPKc+0x50>
  523510:	e155000b 	cmp	r5, fp
  523514:	2a000010 	bcs	52355c <_ZNK13StringManager14getTableByNameEPKc+0x94>
  523518:	e08a7004 	add	r7, sl, r4
  52351c:	e1a01009 	mov	r1, r9
  523520:	e2855001 	add	r5, r5, #1	; 0x1
  523524:	e2844014 	add	r4, r4, #20	; 0x14
  523528:	e5973004 	ldr	r3, [r7, #4]
  52352c:	e1a00003 	mov	r0, r3
  523530:	e513600c 	ldr	r6, [r3, #-12]
  523534:	e1580006 	cmp	r8, r6
  523538:	31a02008 	movcc	r2, r8
  52353c:	21a02006 	movcs	r2, r6
  523540:	ebf935f3 	bl	370d14 <_ZN3glf11GlobalsBaseD1Ev-0x834>
  523544:	e3500000 	cmp	r0, #0	; 0x0
  523548:	1afffff0 	bne	523510 <_ZNK13StringManager14getTableByNameEPKc+0x48>
  52354c:	e1560008 	cmp	r6, r8
  523550:	1affffee 	bne	523510 <_ZNK13StringManager14getTableByNameEPKc+0x48>
  523554:	e1a00007 	mov	r0, r7
  523558:	e8bd8ff8 	pop	{r3, r4, r5, r6, r7, r8, r9, sl, fp, pc}
  52355c:	e3a00000 	mov	r0, #0	; 0x0
  523560:	e8bd8ff8 	pop	{r3, r4, r5, r6, r7, r8, r9, sl, fp, pc}

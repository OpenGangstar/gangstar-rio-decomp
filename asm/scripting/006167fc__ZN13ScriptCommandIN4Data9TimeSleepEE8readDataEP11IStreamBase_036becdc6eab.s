/* _ZN13ScriptCommandIN4Data9TimeSleepEE8readDataEP11IStreamBase
 * ScriptCommand<Data::TimeSleep>::readData(IStreamBase*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 21110
 * Address: 0x006167fc  Size: 0x84
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommand
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 21110
 * Status: analysis listing
 */

006167fc <_ZN13ScriptCommandIN4Data9TimeSleepEE8readDataEP11IStreamBase>:
  6167fc:	e1a03001 	mov	r3, r1
  616800:	e3a02004 	mov	r2, #4	; 0x4
  616804:	e92d4010 	push	{r4, lr}
  616808:	e1a04000 	mov	r4, r0
  61680c:	e24dd008 	sub	sp, sp, #8	; 0x8
  616810:	e1a00001 	mov	r0, r1
  616814:	e593c000 	ldr	ip, [r3]
  616818:	e284100c 	add	r1, r4, #12	; 0xc
  61681c:	e3a03000 	mov	r3, #0	; 0x0
  616820:	e1a0e00f 	mov	lr, pc
  616824:	e59cf014 	ldr	pc, [ip, #20]
  616828:	e3a03001 	mov	r3, #1	; 0x1
  61682c:	e3530000 	cmp	r3, #0	; 0x0
  616830:	e58d3004 	str	r3, [sp, #4]
  616834:	1a00000f 	bne	616878 <_ZN13ScriptCommandIN4Data9TimeSleepEE8readDataEP11IStreamBase+0x7c>
  616838:	e284300e 	add	r3, r4, #14	; 0xe
  61683c:	e284400d 	add	r4, r4, #13	; 0xd
  616840:	e5d31001 	ldrb	r1, [r3, #1]
  616844:	e1540003 	cmp	r4, r3
  616848:	e5542001 	ldrb	r2, [r4, #-1]
  61684c:	e0212002 	eor	r2, r1, r2
  616850:	e5442001 	strb	r2, [r4, #-1]
  616854:	e5d31001 	ldrb	r1, [r3, #1]
  616858:	e0222001 	eor	r2, r2, r1
  61685c:	e5c32001 	strb	r2, [r3, #1]
  616860:	e5541001 	ldrb	r1, [r4, #-1]
  616864:	e2433001 	sub	r3, r3, #1	; 0x1
  616868:	e0222001 	eor	r2, r2, r1
  61686c:	e5442001 	strb	r2, [r4, #-1]
  616870:	e2844001 	add	r4, r4, #1	; 0x1
  616874:	3afffff1 	bcc	616840 <_ZN13ScriptCommandIN4Data9TimeSleepEE8readDataEP11IStreamBase+0x44>
  616878:	e28dd008 	add	sp, sp, #8	; 0x8
  61687c:	e8bd8010 	pop	{r4, pc}

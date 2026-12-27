/* _ZN12SlideControlD1Ev
 * SlideControl::~SlideControl()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 4191
 * Address: 0x0041f764  Size: 0x40
 * Instruction mode: ARM
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:SlideControl
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 4191
 * Status: analysis listing
 */

0041f764 <_ZN12SlideControlD1Ev>:
  41f764:	e59f2030 	ldr	r2, [pc, #48]	; 41f79c <_ZN12SlideControlD1Ev+0x38>
  41f768:	e59f3030 	ldr	r3, [pc, #48]	; 41f7a0 <_ZN12SlideControlD1Ev+0x3c>
  41f76c:	e08f2002 	add	r2, pc, r2
  41f770:	e92d4010 	push	{r4, lr}
  41f774:	e7923003 	ldr	r3, [r2, r3]
  41f778:	e1a04000 	mov	r4, r0
  41f77c:	e2832080 	add	r2, r3, #128	; 0x80
  41f780:	e580200c 	str	r2, [r0, #12]
  41f784:	e2832008 	add	r2, r3, #8	; 0x8
  41f788:	e2833060 	add	r3, r3, #96	; 0x60
  41f78c:	e880000c 	stm	r0, {r2, r3}
  41f790:	eb004b25 	bl	43242c <_ZN10HudElementD2Ev>
  41f794:	e1a00004 	mov	r0, r4
  41f798:	e8bd8010 	pop	{r4, pc}
  41f79c:	00a65d38 	.word	0x00a65d38
  41f7a0:	00000dc0 	.word	0x00000dc0

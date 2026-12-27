/* _ZN9GSTestSwfC1Ev
 * GSTestSwf::GSTestSwf()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 1307
 * Address: 0x003c7528  Size: 0x38
 * Instruction mode: ARM
 * Gameplay area: app
 * Component: unassigned
 * Attribution evidence: symbol scope:GSTestSwf
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 1307
 * Status: analysis listing
 */

003c7528 <_ZN9GSTestSwfC1Ev>:
  3c7528:	e59f3028 	ldr	r3, [pc, #40]	; 3c7558 <_ZN9GSTestSwfC1Ev+0x30>
  3c752c:	e59f2028 	ldr	r2, [pc, #40]	; 3c755c <_ZN9GSTestSwfC1Ev+0x34>
  3c7530:	e08f3003 	add	r3, pc, r3
  3c7534:	e92d4010 	push	{r4, lr}
  3c7538:	e7932002 	ldr	r2, [r3, r2]
  3c753c:	e1a04000 	mov	r4, r0
  3c7540:	e2822008 	add	r2, r2, #8	; 0x8
  3c7544:	e5802000 	str	r2, [r0]
  3c7548:	ebff252f 	bl	390a0c <_ZN7MenuMgr11getInstanceEv>
  3c754c:	e5840004 	str	r0, [r4, #4]
  3c7550:	e1a00004 	mov	r0, r4
  3c7554:	e8bd8010 	pop	{r4, pc}
  3c7558:	00abdf74 	.word	0x00abdf74
  3c755c:	000039bc 	.word	0x000039bc

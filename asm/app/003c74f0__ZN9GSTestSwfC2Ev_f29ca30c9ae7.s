/* _ZN9GSTestSwfC2Ev
 * GSTestSwf::GSTestSwf()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 32709
 * Address: 0x003c74f0  Size: 0x38
 * Instruction mode: ARM
 * Gameplay area: app
 * Component: unassigned
 * Attribution evidence: symbol scope:GSTestSwf
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 32709
 * Status: analysis listing
 */

003c74f0 <_ZN9GSTestSwfC2Ev>:
  3c74f0:	e59f3028 	ldr	r3, [pc, #40]	; 3c7520 <_ZN9GSTestSwfC2Ev+0x30>
  3c74f4:	e59f2028 	ldr	r2, [pc, #40]	; 3c7524 <_ZN9GSTestSwfC2Ev+0x34>
  3c74f8:	e08f3003 	add	r3, pc, r3
  3c74fc:	e92d4010 	push	{r4, lr}
  3c7500:	e7932002 	ldr	r2, [r3, r2]
  3c7504:	e1a04000 	mov	r4, r0
  3c7508:	e2822008 	add	r2, r2, #8	; 0x8
  3c750c:	e5802000 	str	r2, [r0]
  3c7510:	ebff253d 	bl	390a0c <_ZN7MenuMgr11getInstanceEv>
  3c7514:	e5840004 	str	r0, [r4, #4]
  3c7518:	e1a00004 	mov	r0, r4
  3c751c:	e8bd8010 	pop	{r4, pc}
  3c7520:	00abdfac 	.word	0x00abdfac
  3c7524:	000039bc 	.word	0x000039bc

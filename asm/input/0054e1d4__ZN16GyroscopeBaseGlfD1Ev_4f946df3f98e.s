/* _ZN16GyroscopeBaseGlfD1Ev
 * GyroscopeBaseGlf::~GyroscopeBaseGlf()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 27620
 * Address: 0x0054e1d4  Size: 0x34
 * Instruction mode: ARM
 * Gameplay area: input
 * Component: unassigned
 * Attribution evidence: symbol scope:GyroscopeBaseGlf
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 27620
 * Status: analysis listing
 */

0054e1d4 <_ZN16GyroscopeBaseGlfD1Ev>:
  54e1d4:	e59f3024 	ldr	r3, [pc, #36]	; 54e200 <_ZN16GyroscopeBaseGlfD1Ev+0x2c>
  54e1d8:	e59f2024 	ldr	r2, [pc, #36]	; 54e204 <_ZN16GyroscopeBaseGlfD1Ev+0x30>
  54e1dc:	e08f3003 	add	r3, pc, r3
  54e1e0:	e92d4010 	push	{r4, lr}
  54e1e4:	e7932002 	ldr	r2, [r3, r2]
  54e1e8:	e1a04000 	mov	r4, r0
  54e1ec:	e2822008 	add	r2, r2, #8	; 0x8
  54e1f0:	e5802000 	str	r2, [r0]
  54e1f4:	ebff8277 	bl	52ebd8 <_ZN13GyroscopeBaseD2Ev>
  54e1f8:	e1a00004 	mov	r0, r4
  54e1fc:	e8bd8010 	pop	{r4, pc}
  54e200:	009372c8 	.word	0x009372c8
  54e204:	00003640 	.word	0x00003640

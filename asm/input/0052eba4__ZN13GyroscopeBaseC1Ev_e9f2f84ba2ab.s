/* _ZN13GyroscopeBaseC1Ev
 * GyroscopeBase::GyroscopeBase()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 33989
 * Address: 0x0052eba4  Size: 0x34
 * Instruction mode: ARM
 * Gameplay area: input
 * Component: unassigned
 * Attribution evidence: symbol scope:GyroscopeBase
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 33989
 * Status: analysis listing
 */

0052eba4 <_ZN13GyroscopeBaseC1Ev>:
  52eba4:	e59f3024 	ldr	r3, [pc, #36]	; 52ebd0 <_ZN13GyroscopeBaseC1Ev+0x2c>
  52eba8:	e59f2024 	ldr	r2, [pc, #36]	; 52ebd4 <_ZN13GyroscopeBaseC1Ev+0x30>
  52ebac:	e08f3003 	add	r3, pc, r3
  52ebb0:	e92d4010 	push	{r4, lr}
  52ebb4:	e7932002 	ldr	r2, [r3, r2]
  52ebb8:	e1a04000 	mov	r4, r0
  52ebbc:	e2822008 	add	r2, r2, #8	; 0x8
  52ebc0:	e5802000 	str	r2, [r0]
  52ebc4:	eb000024 	bl	52ec5c <_ZN13GyroscopeBase8clearAllEv>
  52ebc8:	e1a00004 	mov	r0, r4
  52ebcc:	e8bd8010 	pop	{r4, pc}
  52ebd0:	009568f8 	.word	0x009568f8
  52ebd4:	0000181c 	.word	0x0000181c

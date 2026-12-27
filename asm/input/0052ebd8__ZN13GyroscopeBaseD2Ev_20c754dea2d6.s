/* _ZN13GyroscopeBaseD2Ev
 * GyroscopeBase::~GyroscopeBase()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 11893
 * Address: 0x0052ebd8  Size: 0x34
 * Instruction mode: ARM
 * Gameplay area: input
 * Component: unassigned
 * Attribution evidence: symbol scope:GyroscopeBase
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 11893
 * Status: analysis listing
 */

0052ebd8 <_ZN13GyroscopeBaseD2Ev>:
  52ebd8:	e59f3024 	ldr	r3, [pc, #36]	; 52ec04 <_ZN13GyroscopeBaseD2Ev+0x2c>
  52ebdc:	e59f2024 	ldr	r2, [pc, #36]	; 52ec08 <_ZN13GyroscopeBaseD2Ev+0x30>
  52ebe0:	e08f3003 	add	r3, pc, r3
  52ebe4:	e92d4010 	push	{r4, lr}
  52ebe8:	e7932002 	ldr	r2, [r3, r2]
  52ebec:	e1a04000 	mov	r4, r0
  52ebf0:	e2822008 	add	r2, r2, #8	; 0x8
  52ebf4:	e5802000 	str	r2, [r0]
  52ebf8:	eb000022 	bl	52ec88 <_ZN13GyroscopeBase11disableGyroEv>
  52ebfc:	e1a00004 	mov	r0, r4
  52ec00:	e8bd8010 	pop	{r4, pc}
  52ec04:	009568c4 	.word	0x009568c4
  52ec08:	0000181c 	.word	0x0000181c

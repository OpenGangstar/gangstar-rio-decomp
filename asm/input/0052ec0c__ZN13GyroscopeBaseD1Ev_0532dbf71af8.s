/* _ZN13GyroscopeBaseD1Ev
 * GyroscopeBase::~GyroscopeBase()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 15248
 * Address: 0x0052ec0c  Size: 0x34
 * Instruction mode: ARM
 * Gameplay area: input
 * Component: unassigned
 * Attribution evidence: symbol scope:GyroscopeBase
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 15248
 * Status: analysis listing
 */

0052ec0c <_ZN13GyroscopeBaseD1Ev>:
  52ec0c:	e59f3024 	ldr	r3, [pc, #36]	; 52ec38 <_ZN13GyroscopeBaseD1Ev+0x2c>
  52ec10:	e59f2024 	ldr	r2, [pc, #36]	; 52ec3c <_ZN13GyroscopeBaseD1Ev+0x30>
  52ec14:	e08f3003 	add	r3, pc, r3
  52ec18:	e92d4010 	push	{r4, lr}
  52ec1c:	e7932002 	ldr	r2, [r3, r2]
  52ec20:	e1a04000 	mov	r4, r0
  52ec24:	e2822008 	add	r2, r2, #8	; 0x8
  52ec28:	e5802000 	str	r2, [r0]
  52ec2c:	eb000015 	bl	52ec88 <_ZN13GyroscopeBase11disableGyroEv>
  52ec30:	e1a00004 	mov	r0, r4
  52ec34:	e8bd8010 	pop	{r4, pc}
  52ec38:	00956890 	.word	0x00956890
  52ec3c:	0000181c 	.word	0x0000181c

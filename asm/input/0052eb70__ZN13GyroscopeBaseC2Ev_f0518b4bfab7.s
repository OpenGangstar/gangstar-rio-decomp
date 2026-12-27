/* _ZN13GyroscopeBaseC2Ev
 * GyroscopeBase::GyroscopeBase()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 10424
 * Address: 0x0052eb70  Size: 0x34
 * Instruction mode: ARM
 * Gameplay area: input
 * Component: unassigned
 * Attribution evidence: symbol scope:GyroscopeBase
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 10424
 * Status: analysis listing
 */

0052eb70 <_ZN13GyroscopeBaseC2Ev>:
  52eb70:	e59f3024 	ldr	r3, [pc, #36]	; 52eb9c <_ZN13GyroscopeBaseC2Ev+0x2c>
  52eb74:	e59f2024 	ldr	r2, [pc, #36]	; 52eba0 <_ZN13GyroscopeBaseC2Ev+0x30>
  52eb78:	e08f3003 	add	r3, pc, r3
  52eb7c:	e92d4010 	push	{r4, lr}
  52eb80:	e7932002 	ldr	r2, [r3, r2]
  52eb84:	e1a04000 	mov	r4, r0
  52eb88:	e2822008 	add	r2, r2, #8	; 0x8
  52eb8c:	e5802000 	str	r2, [r0]
  52eb90:	eb000031 	bl	52ec5c <_ZN13GyroscopeBase8clearAllEv>
  52eb94:	e1a00004 	mov	r0, r4
  52eb98:	e8bd8010 	pop	{r4, pc}
  52eb9c:	0095692c 	.word	0x0095692c
  52eba0:	0000181c 	.word	0x0000181c

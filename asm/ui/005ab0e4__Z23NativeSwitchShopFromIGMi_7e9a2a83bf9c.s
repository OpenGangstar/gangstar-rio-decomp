/* _Z23NativeSwitchShopFromIGMi
 * NativeSwitchShopFromIGM(int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 5241
 * Address: 0x005ab0e4  Size: 0x20
 * Instruction mode: ARM
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:NativeSwitchShopFromIGM
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 5241
 * Status: analysis listing
 */

005ab0e4 <_Z23NativeSwitchShopFromIGMi>:
  5ab0e4:	e92d4010 	push	{r4, lr}
  5ab0e8:	e1a04000 	mov	r4, r0
  5ab0ec:	ebf79646 	bl	390a0c <_ZN7MenuMgr11getInstanceEv>
  5ab0f0:	e58040e4 	str	r4, [r0, #228]
  5ab0f4:	ebf79644 	bl	390a0c <_ZN7MenuMgr11getInstanceEv>
  5ab0f8:	e3a03001 	mov	r3, #1	; 0x1
  5ab0fc:	e5c030e8 	strb	r3, [r0, #232]
  5ab100:	e8bd8010 	pop	{r4, pc}

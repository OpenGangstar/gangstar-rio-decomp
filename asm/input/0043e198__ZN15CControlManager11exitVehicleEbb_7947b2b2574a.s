/* _ZN15CControlManager11exitVehicleEbb
 * CControlManager::exitVehicle(bool, bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 20294
 * Address: 0x0043e198  Size: 0x88
 * Instruction mode: ARM
 * Gameplay area: input
 * Component: unassigned
 * Attribution evidence: symbol scope:CControlManager; source candidate from embedded path
 * Source file candidate: CControlManager.cpp
 * Section: .text
 * Alias symbol indices: 20294
 * Status: analysis listing
 */

0043e198 <_ZN15CControlManager11exitVehicleEbb>:
  43e198:	e3520000 	cmp	r2, #0	; 0x0
  43e19c:	e92d4010 	push	{r4, lr}
  43e1a0:	e1a04000 	mov	r4, r0
  43e1a4:	e5c01022 	strb	r1, [r0, #34]
  43e1a8:	1a000002 	bne	43e1b8 <_ZN15CControlManager11exitVehicleEbb+0x20>
  43e1ac:	e1a01002 	mov	r1, r2
  43e1b0:	e8bd4010 	pop	{r4, lr}
  43e1b4:	ea0000a1 	b	43e440 <_ZN15CControlManager5enterEi>
  43e1b8:	e5903000 	ldr	r3, [r0]
  43e1bc:	e1a00003 	mov	r0, r3
  43e1c0:	e5933000 	ldr	r3, [r3]
  43e1c4:	e1a0e00f 	mov	lr, pc
  43e1c8:	e593f020 	ldr	pc, [r3, #32]
  43e1cc:	e5943000 	ldr	r3, [r4]
  43e1d0:	e1a00003 	mov	r0, r3
  43e1d4:	e5933000 	ldr	r3, [r3]
  43e1d8:	e1a0e00f 	mov	lr, pc
  43e1dc:	e593f010 	ldr	pc, [r3, #16]
  43e1e0:	e5943004 	ldr	r3, [r4, #4]
  43e1e4:	e309199a 	movw	r1, #39322	; 0x999a
  43e1e8:	e1a00003 	mov	r0, r3
  43e1ec:	e3431e99 	movt	r1, #16025	; 0x3e99
  43e1f0:	e5843000 	str	r3, [r4]
  43e1f4:	e5933000 	ldr	r3, [r3]
  43e1f8:	e1a0e00f 	mov	lr, pc
  43e1fc:	e593f00c 	ldr	pc, [r3, #12]
  43e200:	e5943000 	ldr	r3, [r4]
  43e204:	e1a00003 	mov	r0, r3
  43e208:	e5933000 	ldr	r3, [r3]
  43e20c:	e1a0e00f 	mov	lr, pc
  43e210:	e593f01c 	ldr	pc, [r3, #28]
  43e214:	e3a03000 	mov	r3, #0	; 0x0
  43e218:	e5843028 	str	r3, [r4, #40]
  43e21c:	e8bd8010 	pop	{r4, pc}

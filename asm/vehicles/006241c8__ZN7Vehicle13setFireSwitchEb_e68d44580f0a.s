/* _ZN7Vehicle13setFireSwitchEb
 * Vehicle::setFireSwitch(bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 11850
 * Address: 0x006241c8  Size: 0x48
 * Instruction mode: ARM
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Vehicle; source candidate from embedded path
 * Source file candidate: Vehicle.cpp
 * Section: .text
 * Alias symbol indices: 11850
 * Status: analysis listing
 */

006241c8 <_ZN7Vehicle13setFireSwitchEb>:
  6241c8:	e59f203c 	ldr	r2, [pc, #60]	; 62420c <_ZN7Vehicle13setFireSwitchEb+0x44>
  6241cc:	e3073abc 	movw	r3, #31420	; 0x7abc
  6241d0:	e92d4010 	push	{r4, lr}
  6241d4:	e79f2002 	ldr	r2, [pc, r2]
  6241d8:	e5c01792 	strb	r1, [r0, #1938]
  6241dc:	e3403001 	movt	r3, #1	; 0x1
  6241e0:	e5922000 	ldr	r2, [r2]
  6241e4:	e1a04000 	mov	r4, r0
  6241e8:	e7923003 	ldr	r3, [r2, r3]
  6241ec:	e593301c 	ldr	r3, [r3, #28]
  6241f0:	e1a00003 	mov	r0, r3
  6241f4:	e5933000 	ldr	r3, [r3]
  6241f8:	e1a0e00f 	mov	lr, pc
  6241fc:	e593f010 	ldr	pc, [r3, #16]
  624200:	e584048c 	str	r0, [r4, #1164]
  624204:	e5840490 	str	r0, [r4, #1168]
  624208:	e8bd8010 	pop	{r4, pc}
  62420c:	00865ab0 	.word	0x00865ab0

/* _ZN4MotoD0Ev
 * Moto::~Moto()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 22074
 * Address: 0x004f107c  Size: 0x44
 * Instruction mode: ARM
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Moto; source candidate from embedded path
 * Source file candidate: Moto.cpp
 * Section: .text
 * Alias symbol indices: 22074
 * Status: analysis listing
 */

004f107c <_ZN4MotoD0Ev>:
  4f107c:	e59f2034 	ldr	r2, [pc, #52]	; 4f10b8 <_ZN4MotoD0Ev+0x3c>
  4f1080:	e59f3034 	ldr	r3, [pc, #52]	; 4f10bc <_ZN4MotoD0Ev+0x40>
  4f1084:	e08f2002 	add	r2, pc, r2
  4f1088:	e92d4010 	push	{r4, lr}
  4f108c:	e7923003 	ldr	r3, [r2, r3]
  4f1090:	e1a04000 	mov	r4, r0
  4f1094:	e2832f7a 	add	r2, r3, #488	; 0x1e8
  4f1098:	e2833008 	add	r3, r3, #8	; 0x8
  4f109c:	e5802004 	str	r2, [r0, #4]
  4f10a0:	e5803000 	str	r3, [r0]
  4f10a4:	ebfece53 	bl	4a49f8 <_ZN7VehicleD2Ev>
  4f10a8:	e1a00004 	mov	r0, r4
  4f10ac:	ebfa6d6c 	bl	38c664 <_ZdlPv>
  4f10b0:	e1a00004 	mov	r0, r4
  4f10b4:	e8bd8010 	pop	{r4, pc}
  4f10b8:	00994420 	.word	0x00994420
  4f10bc:	00003560 	.word	0x00003560

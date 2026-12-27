/* _ZN4MotoD1Ev
 * Moto::~Moto()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 16754
 * Address: 0x004f1040  Size: 0x3c
 * Instruction mode: ARM
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Moto; source candidate from embedded path
 * Source file candidate: Moto.cpp
 * Section: .text
 * Alias symbol indices: 16754
 * Status: analysis listing
 */

004f1040 <_ZN4MotoD1Ev>:
  4f1040:	e59f202c 	ldr	r2, [pc, #44]	; 4f1074 <_ZN4MotoD1Ev+0x34>
  4f1044:	e59f302c 	ldr	r3, [pc, #44]	; 4f1078 <_ZN4MotoD1Ev+0x38>
  4f1048:	e08f2002 	add	r2, pc, r2
  4f104c:	e92d4010 	push	{r4, lr}
  4f1050:	e7923003 	ldr	r3, [r2, r3]
  4f1054:	e1a04000 	mov	r4, r0
  4f1058:	e2832f7a 	add	r2, r3, #488	; 0x1e8
  4f105c:	e2833008 	add	r3, r3, #8	; 0x8
  4f1060:	e5802004 	str	r2, [r0, #4]
  4f1064:	e5803000 	str	r3, [r0]
  4f1068:	ebfece62 	bl	4a49f8 <_ZN7VehicleD2Ev>
  4f106c:	e1a00004 	mov	r0, r4
  4f1070:	e8bd8010 	pop	{r4, pc}
  4f1074:	0099445c 	.word	0x0099445c
  4f1078:	00003560 	.word	0x00003560

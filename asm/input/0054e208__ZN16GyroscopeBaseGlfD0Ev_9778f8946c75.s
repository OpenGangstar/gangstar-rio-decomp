/* _ZN16GyroscopeBaseGlfD0Ev
 * GyroscopeBaseGlf::~GyroscopeBaseGlf()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 22372
 * Address: 0x0054e208  Size: 0x3c
 * Instruction mode: ARM
 * Gameplay area: input
 * Component: unassigned
 * Attribution evidence: symbol scope:GyroscopeBaseGlf
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 22372
 * Status: analysis listing
 */

0054e208 <_ZN16GyroscopeBaseGlfD0Ev>:
  54e208:	e59f302c 	ldr	r3, [pc, #44]	; 54e23c <_ZN16GyroscopeBaseGlfD0Ev+0x34>
  54e20c:	e59f202c 	ldr	r2, [pc, #44]	; 54e240 <_ZN16GyroscopeBaseGlfD0Ev+0x38>
  54e210:	e08f3003 	add	r3, pc, r3
  54e214:	e92d4010 	push	{r4, lr}
  54e218:	e7932002 	ldr	r2, [r3, r2]
  54e21c:	e1a04000 	mov	r4, r0
  54e220:	e2822008 	add	r2, r2, #8	; 0x8
  54e224:	e5802000 	str	r2, [r0]
  54e228:	ebff826a 	bl	52ebd8 <_ZN13GyroscopeBaseD2Ev>
  54e22c:	e1a00004 	mov	r0, r4
  54e230:	ebf8f90b 	bl	38c664 <_ZdlPv>
  54e234:	e1a00004 	mov	r0, r4
  54e238:	e8bd8010 	pop	{r4, pc}
  54e23c:	00937294 	.word	0x00937294
  54e240:	00003640 	.word	0x00003640

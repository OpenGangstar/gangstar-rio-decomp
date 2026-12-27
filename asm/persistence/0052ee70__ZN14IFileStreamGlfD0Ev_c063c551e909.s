/* _ZN14IFileStreamGlfD0Ev
 * IFileStreamGlf::~IFileStreamGlf()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 21047
 * Address: 0x0052ee70  Size: 0x60
 * Instruction mode: ARM
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: symbol scope:IFileStreamGlf
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 21047
 * Status: analysis listing
 */

0052ee70 <_ZN14IFileStreamGlfD0Ev>:
  52ee70:	e59f3050 	ldr	r3, [pc, #80]	; 52eec8 <_ZN14IFileStreamGlfD0Ev+0x58>
  52ee74:	e3a01000 	mov	r1, #0	; 0x0
  52ee78:	e59f204c 	ldr	r2, [pc, #76]	; 52eecc <_ZN14IFileStreamGlfD0Ev+0x5c>
  52ee7c:	e92d4010 	push	{r4, lr}
  52ee80:	e08f3003 	add	r3, pc, r3
  52ee84:	e1a04000 	mov	r4, r0
  52ee88:	e5900004 	ldr	r0, [r0, #4]
  52ee8c:	e7932002 	ldr	r2, [r3, r2]
  52ee90:	e1500001 	cmp	r0, r1
  52ee94:	e5841004 	str	r1, [r4, #4]
  52ee98:	e2822008 	add	r2, r2, #8	; 0x8
  52ee9c:	e5842000 	str	r2, [r4]
  52eea0:	0a000004 	beq	52eeb8 <_ZN14IFileStreamGlfD0Ev+0x48>
  52eea4:	ebf969cc 	bl	3895dc <_ZN6glitch21intrusive_ptr_releaseEPKNS_17IReferenceCountedE>
  52eea8:	e5940004 	ldr	r0, [r4, #4]
  52eeac:	e3500000 	cmp	r0, #0	; 0x0
  52eeb0:	0a000000 	beq	52eeb8 <_ZN14IFileStreamGlfD0Ev+0x48>
  52eeb4:	ebf969c8 	bl	3895dc <_ZN6glitch21intrusive_ptr_releaseEPKNS_17IReferenceCountedE>
  52eeb8:	e1a00004 	mov	r0, r4
  52eebc:	ebf975e8 	bl	38c664 <_ZdlPv>
  52eec0:	e1a00004 	mov	r0, r4
  52eec4:	e8bd8010 	pop	{r4, pc}
  52eec8:	00956624 	.word	0x00956624
  52eecc:	00001e0c 	.word	0x00001e0c

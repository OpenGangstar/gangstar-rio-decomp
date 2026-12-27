/* _ZN14IFileStreamGlfD1Ev
 * IFileStreamGlf::~IFileStreamGlf()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 22709
 * Address: 0x0052ee18  Size: 0x58
 * Instruction mode: ARM
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: symbol scope:IFileStreamGlf
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 22709
 * Status: analysis listing
 */

0052ee18 <_ZN14IFileStreamGlfD1Ev>:
  52ee18:	e59f3048 	ldr	r3, [pc, #72]	; 52ee68 <_ZN14IFileStreamGlfD1Ev+0x50>
  52ee1c:	e3a01000 	mov	r1, #0	; 0x0
  52ee20:	e59f2044 	ldr	r2, [pc, #68]	; 52ee6c <_ZN14IFileStreamGlfD1Ev+0x54>
  52ee24:	e92d4010 	push	{r4, lr}
  52ee28:	e08f3003 	add	r3, pc, r3
  52ee2c:	e1a04000 	mov	r4, r0
  52ee30:	e5900004 	ldr	r0, [r0, #4]
  52ee34:	e7932002 	ldr	r2, [r3, r2]
  52ee38:	e1500001 	cmp	r0, r1
  52ee3c:	e5841004 	str	r1, [r4, #4]
  52ee40:	e2822008 	add	r2, r2, #8	; 0x8
  52ee44:	e5842000 	str	r2, [r4]
  52ee48:	0a000004 	beq	52ee60 <_ZN14IFileStreamGlfD1Ev+0x48>
  52ee4c:	ebf969e2 	bl	3895dc <_ZN6glitch21intrusive_ptr_releaseEPKNS_17IReferenceCountedE>
  52ee50:	e5940004 	ldr	r0, [r4, #4]
  52ee54:	e3500000 	cmp	r0, #0	; 0x0
  52ee58:	0a000000 	beq	52ee60 <_ZN14IFileStreamGlfD1Ev+0x48>
  52ee5c:	ebf969de 	bl	3895dc <_ZN6glitch21intrusive_ptr_releaseEPKNS_17IReferenceCountedE>
  52ee60:	e1a00004 	mov	r0, r4
  52ee64:	e8bd8010 	pop	{r4, pc}
  52ee68:	0095667c 	.word	0x0095667c
  52ee6c:	00001e0c 	.word	0x00001e0c

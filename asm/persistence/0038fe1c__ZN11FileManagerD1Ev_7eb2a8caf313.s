/* _ZN11FileManagerD1Ev
 * FileManager::~FileManager()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 28498
 * Address: 0x0038fe1c  Size: 0x3c
 * Instruction mode: ARM
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: symbol scope:FileManager; source candidate from embedded path
 * Source file candidate: FileManager.cpp
 * Section: .text
 * Alias symbol indices: 28498
 * Status: analysis listing
 */

0038fe1c <_ZN11FileManagerD1Ev>:
  38fe1c:	e92d4010 	push	{r4, lr}
  38fe20:	e1a04000 	mov	r4, r0
  38fe24:	e5900000 	ldr	r0, [r0]
  38fe28:	e2800004 	add	r0, r0, #4	; 0x4
  38fe2c:	eb0195fc 	bl	3f5624 <_Z15SafeDeleteArrayIN7Structs9FileEntryEEvRPT_>
  38fe30:	e5940000 	ldr	r0, [r4]
  38fe34:	ebfff20a 	bl	38c664 <_ZdlPv>
  38fe38:	e5940008 	ldr	r0, [r4, #8]
  38fe3c:	e3500000 	cmp	r0, #0	; 0x0
  38fe40:	0a000000 	beq	38fe48 <_ZN11FileManagerD1Ev+0x2c>
  38fe44:	ebfff208 	bl	38c66c <_ZdaPv>
  38fe48:	e3a03000 	mov	r3, #0	; 0x0
  38fe4c:	e1a00004 	mov	r0, r4
  38fe50:	e5843008 	str	r3, [r4, #8]
  38fe54:	e8bd8010 	pop	{r4, pc}

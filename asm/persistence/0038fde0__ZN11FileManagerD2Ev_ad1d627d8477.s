/* _ZN11FileManagerD2Ev
 * FileManager::~FileManager()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 2561
 * Address: 0x0038fde0  Size: 0x3c
 * Instruction mode: ARM
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: symbol scope:FileManager; source candidate from embedded path
 * Source file candidate: FileManager.cpp
 * Section: .text
 * Alias symbol indices: 2561
 * Status: analysis listing
 */

0038fde0 <_ZN11FileManagerD2Ev>:
  38fde0:	e92d4010 	push	{r4, lr}
  38fde4:	e1a04000 	mov	r4, r0
  38fde8:	e5900000 	ldr	r0, [r0]
  38fdec:	e2800004 	add	r0, r0, #4	; 0x4
  38fdf0:	eb01960b 	bl	3f5624 <_Z15SafeDeleteArrayIN7Structs9FileEntryEEvRPT_>
  38fdf4:	e5940000 	ldr	r0, [r4]
  38fdf8:	ebfff219 	bl	38c664 <_ZdlPv>
  38fdfc:	e5940008 	ldr	r0, [r4, #8]
  38fe00:	e3500000 	cmp	r0, #0	; 0x0
  38fe04:	0a000000 	beq	38fe0c <_ZN11FileManagerD2Ev+0x2c>
  38fe08:	ebfff217 	bl	38c66c <_ZdaPv>
  38fe0c:	e3a03000 	mov	r3, #0	; 0x0
  38fe10:	e1a00004 	mov	r0, r4
  38fe14:	e5843008 	str	r3, [r4, #8]
  38fe18:	e8bd8010 	pop	{r4, pc}

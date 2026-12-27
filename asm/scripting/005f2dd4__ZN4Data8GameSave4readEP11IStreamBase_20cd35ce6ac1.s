/* _ZN4Data8GameSave4readEP11IStreamBase
 * Data::GameSave::read(IStreamBase*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 25626
 * Address: 0x005f2dd4  Size: 0x34
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: ScriptCommand template argument:Data::GameSave
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 25626
 * Status: analysis listing
 */

005f2dd4 <_ZN4Data8GameSave4readEP11IStreamBase>:
  5f2dd4:	e1a03001 	mov	r3, r1
  5f2dd8:	e3a02004 	mov	r2, #4	; 0x4
  5f2ddc:	e92d4010 	push	{r4, lr}
  5f2de0:	e2804004 	add	r4, r0, #4	; 0x4
  5f2de4:	e593c000 	ldr	ip, [r3]
  5f2de8:	e1a00001 	mov	r0, r1
  5f2dec:	e3a03000 	mov	r3, #0	; 0x0
  5f2df0:	e1a01004 	mov	r1, r4
  5f2df4:	e1a0e00f 	mov	lr, pc
  5f2df8:	e59cf014 	ldr	pc, [ip, #20]
  5f2dfc:	e1a00004 	mov	r0, r4
  5f2e00:	e8bd4010 	pop	{r4, lr}
  5f2e04:	eafd546f 	b	547fc8 <_ZN6Endian22SwapFromLittleToSystemIiEEvPT_>

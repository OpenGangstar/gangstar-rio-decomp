/* _Z14GetVideoDriverv
 * GetVideoDriver()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 12998
 * Address: 0x003915c8  Size: 0x10
 * Instruction mode: ARM
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:GetVideoDriver
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 12998
 * Status: analysis listing
 */

003915c8 <_Z14GetVideoDriverv>:
  3915c8:	e92d4010 	push	{r4, lr}
  3915cc:	ebfffff5 	bl	3915a8 <_Z9GetDevicev>
  3915d0:	e5900008 	ldr	r0, [r0, #8]
  3915d4:	e8bd8010 	pop	{r4, pc}

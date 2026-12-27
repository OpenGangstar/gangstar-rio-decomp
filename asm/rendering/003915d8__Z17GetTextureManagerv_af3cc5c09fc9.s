/* _Z17GetTextureManagerv
 * GetTextureManager()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 7847
 * Address: 0x003915d8  Size: 0x10
 * Instruction mode: ARM
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:GetTextureManager
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 7847
 * Status: analysis listing
 */

003915d8 <_Z17GetTextureManagerv>:
  3915d8:	e92d4010 	push	{r4, lr}
  3915dc:	ebfffff9 	bl	3915c8 <_Z14GetVideoDriverv>
  3915e0:	e59000c8 	ldr	r0, [r0, #200]
  3915e4:	e8bd8010 	pop	{r4, pc}

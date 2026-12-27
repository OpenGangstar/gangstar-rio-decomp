/* _ZN7MenuMgr15asianFontEnableEv
 * MenuMgr::asianFontEnable()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 4942
 * Address: 0x005bb888  Size: 0x34
 * Instruction mode: ARM
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:MenuMgr
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 4942
 * Status: analysis listing
 */

005bb888 <_ZN7MenuMgr15asianFontEnableEv>:
  5bb888:	e59f2028 	ldr	r2, [pc, #40]	; 5bb8b8 <_ZN7MenuMgr15asianFontEnableEv+0x30>
  5bb88c:	e3073ae8 	movw	r3, #31464	; 0x7ae8
  5bb890:	e92d4010 	push	{r4, lr}
  5bb894:	e79f2002 	ldr	r2, [pc, r2]
  5bb898:	e3403001 	movt	r3, #1	; 0x1
  5bb89c:	e1a04000 	mov	r4, r0
  5bb8a0:	e5922000 	ldr	r2, [r2]
  5bb8a4:	e7923003 	ldr	r3, [r2, r3]
  5bb8a8:	e593001c 	ldr	r0, [r3, #28]
  5bb8ac:	ebfd9aef 	bl	522470 <_ZN13StringManager7isAsianEi>
  5bb8b0:	e5c400c9 	strb	r0, [r4, #201]
  5bb8b4:	e8bd8010 	pop	{r4, pc}
  5bb8b8:	008ce3f0 	.word	0x008ce3f0

/* _Z22NativeUnselectShopItemRKN7gameswf12FunctionCallE
 * NativeUnselectShopItem(gameswf::FunctionCall const&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 16000
 * Address: 0x005b1524  Size: 0x58
 * Instruction mode: ARM
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: free function taking gameswf::FunctionCall
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 16000
 * Status: analysis listing
 */

005b1524 <_Z22NativeUnselectShopItemRKN7gameswf12FunctionCallE>:
  5b1524:	e59f204c 	ldr	r2, [pc, #76]	; 5b1578 <_Z22NativeUnselectShopItemRKN7gameswf12FunctionCallE+0x54>
  5b1528:	e3073af0 	movw	r3, #31472	; 0x7af0
  5b152c:	e92d4010 	push	{r4, lr}
  5b1530:	e79f2002 	ldr	r2, [pc, r2]
  5b1534:	e3403001 	movt	r3, #1	; 0x1
  5b1538:	e5922000 	ldr	r2, [r2]
  5b153c:	e7923003 	ldr	r3, [r2, r3]
  5b1540:	e5934010 	ldr	r4, [r3, #16]
  5b1544:	e3540000 	cmp	r4, #0	; 0x0
  5b1548:	08bd8010 	popeq	{r4, pc}
  5b154c:	e594301c 	ldr	r3, [r4, #28]
  5b1550:	e3530000 	cmp	r3, #0	; 0x0
  5b1554:	0a000004 	beq	5b156c <_Z22NativeUnselectShopItemRKN7gameswf12FunctionCallE+0x48>
  5b1558:	e1a00003 	mov	r0, r3
  5b155c:	e3a01000 	mov	r1, #0	; 0x0
  5b1560:	e5933000 	ldr	r3, [r3]
  5b1564:	e1a0e00f 	mov	lr, pc
  5b1568:	e593f034 	ldr	pc, [r3, #52]
  5b156c:	e3a03000 	mov	r3, #0	; 0x0
  5b1570:	e584301c 	str	r3, [r4, #28]
  5b1574:	e8bd8010 	pop	{r4, pc}
  5b1578:	008d8754 	.word	0x008d8754

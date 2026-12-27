/* _ZN20OnFootControlHandler19handleUseItemButtonEPK15EvVirtualButton
 * OnFootControlHandler::handleUseItemButton(EvVirtualButton const*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 21998
 * Address: 0x00442004  Size: 0x6c
 * Instruction mode: ARM
 * Gameplay area: input
 * Component: unassigned
 * Attribution evidence: symbol scope:OnFootControlHandler
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 21998
 * Status: analysis listing
 */

00442004 <_ZN20OnFootControlHandler19handleUseItemButtonEPK15EvVirtualButton>:
  442004:	e92d4010 	push	{r4, lr}
  442008:	e5913008 	ldr	r3, [r1, #8]
  44200c:	e3530002 	cmp	r3, #2	; 0x2
  442010:	0a000006 	beq	442030 <_ZN20OnFootControlHandler19handleUseItemButtonEPK15EvVirtualButton+0x2c>
  442014:	e3530003 	cmp	r3, #3	; 0x3
  442018:	08bd8010 	popeq	{r4, pc}
  44201c:	e3530001 	cmp	r3, #1	; 0x1
  442020:	08bd8010 	popeq	{r4, pc}
  442024:	e5900004 	ldr	r0, [r0, #4]
  442028:	e8bd4010 	pop	{r4, lr}
  44202c:	ea04f891 	b	580278 <_ZN9Character13stopSprintingEv>
  442030:	e59f0030 	ldr	r0, [pc, #48]	; 442068 <_ZN20OnFootControlHandler19handleUseItemButtonEPK15EvVirtualButton+0x64>
  442034:	e08f0000 	add	r0, pc, r0
  442038:	eb130bb2 	bl	904f08 <_ZN3glf7Console7PrintlnEPKcz>
  44203c:	e59f3028 	ldr	r3, [pc, #40]	; 44206c <_ZN20OnFootControlHandler19handleUseItemButtonEPK15EvVirtualButton+0x68>
  442040:	e79f3003 	ldr	r3, [pc, r3]
  442044:	e5931000 	ldr	r1, [r3]
  442048:	e5913b98 	ldr	r3, [r1, #2968]
  44204c:	e3530000 	cmp	r3, #0	; 0x0
  442050:	08bd8010 	popeq	{r4, pc}
  442054:	e1a00003 	mov	r0, r3
  442058:	e5933000 	ldr	r3, [r3]
  44205c:	e1a0e00f 	mov	lr, pc
  442060:	e593f12c 	ldr	pc, [r3, #300]
  442064:	e8bd8010 	pop	{r4, pc}
  442068:	008f4794 	.word	0x008f4794
  44206c:	00a46bac 	.word	0x00a46bac

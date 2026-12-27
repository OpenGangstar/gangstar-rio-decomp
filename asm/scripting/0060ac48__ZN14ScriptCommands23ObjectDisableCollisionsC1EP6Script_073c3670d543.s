/* _ZN14ScriptCommands23ObjectDisableCollisionsC1EP6Script
 * ScriptCommands::ObjectDisableCollisions::ObjectDisableCollisions(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 12356
 * Address: 0x0060ac48  Size: 0x54
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 12356
 * Status: analysis listing
 */

0060ac48 <_ZN14ScriptCommands23ObjectDisableCollisionsC1EP6Script>:
  60ac48:	e59f2040 	ldr	r2, [pc, #64]	; 60ac90 <_ZN14ScriptCommands23ObjectDisableCollisionsC1EP6Script+0x48>
  60ac4c:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
  60ac50:	e59fc03c 	ldr	ip, [pc, #60]	; 60ac94 <_ZN14ScriptCommands23ObjectDisableCollisionsC1EP6Script+0x4c>
  60ac54:	e59f403c 	ldr	r4, [pc, #60]	; 60ac98 <_ZN14ScriptCommands23ObjectDisableCollisionsC1EP6Script+0x50>
  60ac58:	e08f2002 	add	r2, pc, r2
  60ac5c:	e5801004 	str	r1, [r0, #4]
  60ac60:	e792c00c 	ldr	ip, [r2, ip]
  60ac64:	e7924004 	ldr	r4, [r2, r4]
  60ac68:	e3a02000 	mov	r2, #0	; 0x0
  60ac6c:	e580200c 	str	r2, [r0, #12]
  60ac70:	e28c2040 	add	r2, ip, #64	; 0x40
  60ac74:	e284400c 	add	r4, r4, #12	; 0xc
  60ac78:	e28cc008 	add	ip, ip, #8	; 0x8
  60ac7c:	e5804010 	str	r4, [r0, #16]
  60ac80:	e5802008 	str	r2, [r0, #8]
  60ac84:	e580c000 	str	ip, [r0]
  60ac88:	e8bd0010 	pop	{r4}
  60ac8c:	e12fff1e 	bx	lr
  60ac90:	0087a84c 	.word	0x0087a84c
  60ac94:	00001ca0 	.word	0x00001ca0
  60ac98:	000041b8 	.word	0x000041b8

/* _ZN6ScriptD1Ev
 * Script::~Script()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 30510
 * Address: 0x00482a18  Size: 0x64
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:Script; source candidate from embedded path
 * Source file candidate: Script.cpp
 * Section: .text
 * Alias symbol indices: 30510
 * Status: analysis listing
 */

00482a18 <_ZN6ScriptD1Ev>:
  482a18:	e92d4070 	push	{r4, r5, r6, lr}
  482a1c:	e1a05000 	mov	r5, r0
  482a20:	e5900014 	ldr	r0, [r0, #20]
  482a24:	e3500000 	cmp	r0, #0	; 0x0
  482a28:	0a000011 	beq	482a74 <_ZN6ScriptD1Ev+0x5c>
  482a2c:	e5953004 	ldr	r3, [r5, #4]
  482a30:	e3530000 	cmp	r3, #0	; 0x0
  482a34:	da00000b 	ble	482a68 <_ZN6ScriptD1Ev+0x50>
  482a38:	e3a04000 	mov	r4, #0	; 0x0
  482a3c:	ea000000 	b	482a44 <_ZN6ScriptD1Ev+0x2c>
  482a40:	e5950014 	ldr	r0, [r5, #20]
  482a44:	e7900104 	ldr	r0, [r0, r4, lsl #2]
  482a48:	e2844001 	add	r4, r4, #1	; 0x1
  482a4c:	ebfc2704 	bl	38c664 <_ZdlPv>
  482a50:	e5953004 	ldr	r3, [r5, #4]
  482a54:	e1530004 	cmp	r3, r4
  482a58:	cafffff8 	bgt	482a40 <_ZN6ScriptD1Ev+0x28>
  482a5c:	e5950014 	ldr	r0, [r5, #20]
  482a60:	e3500000 	cmp	r0, #0	; 0x0
  482a64:	0a000000 	beq	482a6c <_ZN6ScriptD1Ev+0x54>
  482a68:	ebfc26ff 	bl	38c66c <_ZdaPv>
  482a6c:	e3a03000 	mov	r3, #0	; 0x0
  482a70:	e5853014 	str	r3, [r5, #20]
  482a74:	e1a00005 	mov	r0, r5
  482a78:	e8bd8070 	pop	{r4, r5, r6, pc}

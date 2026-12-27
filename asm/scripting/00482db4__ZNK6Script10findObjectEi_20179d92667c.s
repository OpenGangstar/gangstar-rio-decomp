/* _ZNK6Script10findObjectEi
 * Script::findObject(int) const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 24122
 * Address: 0x00482db4  Size: 0x11c
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:Script; source candidate from embedded path
 * Source file candidate: Script.cpp
 * Section: .text
 * Alias symbol indices: 24122
 * Status: analysis listing
 */

00482db4 <_ZNK6Script10findObjectEi>:
  482db4:	e92d00f0 	push	{r4, r5, r6, r7}
  482db8:	e5903018 	ldr	r3, [r0, #24]
  482dbc:	e3530000 	cmp	r3, #0	; 0x0
  482dc0:	1a000002 	bne	482dd0 <_ZNK6Script10findObjectEi+0x1c>
  482dc4:	e3a00000 	mov	r0, #0	; 0x0
  482dc8:	e8bd00f0 	pop	{r4, r5, r6, r7}
  482dcc:	e12fff1e 	bx	lr
  482dd0:	e2411001 	sub	r1, r1, #1	; 0x1
  482dd4:	e3510009 	cmp	r1, #9	; 0x9
  482dd8:	908ff101 	addls	pc, pc, r1, lsl #2
  482ddc:	eafffff8 	b	482dc4 <_ZNK6Script10findObjectEi+0x10>
  482de0:	ea000029 	b	482e8c <_ZNK6Script10findObjectEi+0xd8>
  482de4:	ea000026 	b	482e84 <_ZNK6Script10findObjectEi+0xd0>
  482de8:	ea00001a 	b	482e58 <_ZNK6Script10findObjectEi+0xa4>
  482dec:	ea00000e 	b	482e2c <_ZNK6Script10findObjectEi+0x78>
  482df0:	ea000027 	b	482e94 <_ZNK6Script10findObjectEi+0xe0>
  482df4:	eafffff2 	b	482dc4 <_ZNK6Script10findObjectEi+0x10>
  482df8:	ea000029 	b	482ea4 <_ZNK6Script10findObjectEi+0xf0>
  482dfc:	ea000017 	b	482e60 <_ZNK6Script10findObjectEi+0xac>
  482e00:	ea000000 	b	482e08 <_ZNK6Script10findObjectEi+0x54>
  482e04:	ea00000a 	b	482e34 <_ZNK6Script10findObjectEi+0x80>
  482e08:	e593204c 	ldr	r2, [r3, #76]
  482e0c:	e3a04002 	mov	r4, #2	; 0x2
  482e10:	e3a05000 	mov	r5, #0	; 0x0
  482e14:	e1c261d8 	ldrd	r6, [r2, #24]
  482e18:	e0060004 	and	r0, r6, r4
  482e1c:	e0071005 	and	r1, r7, r5
  482e20:	e1902001 	orrs	r2, r0, r1
  482e24:	0affffe6 	beq	482dc4 <_ZNK6Script10findObjectEi+0x10>
  482e28:	e5933850 	ldr	r3, [r3, #2128]
  482e2c:	e593083c 	ldr	r0, [r3, #2108]
  482e30:	eaffffe4 	b	482dc8 <_ZNK6Script10findObjectEi+0x14>
  482e34:	e593204c 	ldr	r2, [r3, #76]
  482e38:	e3a04002 	mov	r4, #2	; 0x2
  482e3c:	e3a05000 	mov	r5, #0	; 0x0
  482e40:	e1c261d8 	ldrd	r6, [r2, #24]
  482e44:	e0060004 	and	r0, r6, r4
  482e48:	e0071005 	and	r1, r7, r5
  482e4c:	e1902001 	orrs	r2, r0, r1
  482e50:	0affffdb 	beq	482dc4 <_ZNK6Script10findObjectEi+0x10>
  482e54:	e5933850 	ldr	r3, [r3, #2128]
  482e58:	e5930960 	ldr	r0, [r3, #2400]
  482e5c:	eaffffd9 	b	482dc8 <_ZNK6Script10findObjectEi+0x14>
  482e60:	e593204c 	ldr	r2, [r3, #76]
  482e64:	e3a04002 	mov	r4, #2	; 0x2
  482e68:	e3a05000 	mov	r5, #0	; 0x0
  482e6c:	e1c261d8 	ldrd	r6, [r2, #24]
  482e70:	e0060004 	and	r0, r6, r4
  482e74:	e0071005 	and	r1, r7, r5
  482e78:	e1902001 	orrs	r2, r0, r1
  482e7c:	0affffd0 	beq	482dc4 <_ZNK6Script10findObjectEi+0x10>
  482e80:	e5933850 	ldr	r3, [r3, #2128]
  482e84:	e5930838 	ldr	r0, [r3, #2104]
  482e88:	eaffffce 	b	482dc8 <_ZNK6Script10findObjectEi+0x14>
  482e8c:	e5930834 	ldr	r0, [r3, #2100]
  482e90:	eaffffcc 	b	482dc8 <_ZNK6Script10findObjectEi+0x14>
  482e94:	e59f3030 	ldr	r3, [pc, #48]	; 482ecc <_ZNK6Script10findObjectEi+0x118>
  482e98:	e79f3003 	ldr	r3, [pc, r3]
  482e9c:	e5930000 	ldr	r0, [r3]
  482ea0:	eaffffc8 	b	482dc8 <_ZNK6Script10findObjectEi+0x14>
  482ea4:	e593204c 	ldr	r2, [r3, #76]
  482ea8:	e3a04002 	mov	r4, #2	; 0x2
  482eac:	e3a05000 	mov	r5, #0	; 0x0
  482eb0:	e1c261d8 	ldrd	r6, [r2, #24]
  482eb4:	e0060004 	and	r0, r6, r4
  482eb8:	e0071005 	and	r1, r7, r5
  482ebc:	e1902001 	orrs	r2, r0, r1
  482ec0:	15930850 	ldrne	r0, [r3, #2128]
  482ec4:	1affffbf 	bne	482dc8 <_ZNK6Script10findObjectEi+0x14>
  482ec8:	eaffffbd 	b	482dc4 <_ZNK6Script10findObjectEi+0x10>
  482ecc:	00a05d54 	.word	0x00a05d54

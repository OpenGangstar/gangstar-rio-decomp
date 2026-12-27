/* _ZNK7Vehicle13LightNodeInfo9IsVisibleEv
 * Vehicle::LightNodeInfo::IsVisible() const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 20244
 * Address: 0x00619b5c  Size: 0x48
 * Instruction mode: ARM
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Vehicle; source candidate from embedded path
 * Source file candidate: Vehicle.cpp
 * Section: .text
 * Alias symbol indices: 20244
 * Status: analysis listing
 */

00619b5c <_ZNK7Vehicle13LightNodeInfo9IsVisibleEv>:
  619b5c:	e5903018 	ldr	r3, [r0, #24]
  619b60:	e3530000 	cmp	r3, #0	; 0x0
  619b64:	0a000005 	beq	619b80 <_ZNK7Vehicle13LightNodeInfo9IsVisibleEv+0x24>
  619b68:	e59300f8 	ldr	r0, [r3, #248]
  619b6c:	e2000018 	and	r0, r0, #24	; 0x18
  619b70:	e3500018 	cmp	r0, #24	; 0x18
  619b74:	13a00000 	movne	r0, #0	; 0x0
  619b78:	03a00001 	moveq	r0, #1	; 0x1
  619b7c:	e12fff1e 	bx	lr
  619b80:	e590000c 	ldr	r0, [r0, #12]
  619b84:	e3500000 	cmp	r0, #0	; 0x0
  619b88:	012fff1e 	bxeq	lr
  619b8c:	e59000f8 	ldr	r0, [r0, #248]
  619b90:	e2000018 	and	r0, r0, #24	; 0x18
  619b94:	e3500018 	cmp	r0, #24	; 0x18
  619b98:	13a00000 	movne	r0, #0	; 0x0
  619b9c:	03a00001 	moveq	r0, #1	; 0x1
  619ba0:	e12fff1e 	bx	lr

/* _ZN15CControlManagerD1Ev
 * CControlManager::~CControlManager()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 17805
 * Address: 0x0043df80  Size: 0xc4
 * Instruction mode: ARM
 * Gameplay area: input
 * Component: unassigned
 * Attribution evidence: symbol scope:CControlManager; source candidate from embedded path
 * Source file candidate: CControlManager.cpp
 * Section: .text
 * Alias symbol indices: 17805
 * Status: analysis listing
 */

0043df80 <_ZN15CControlManagerD1Ev>:
  43df80:	e92d4010 	push	{r4, lr}
  43df84:	e5903004 	ldr	r3, [r0, #4]
  43df88:	e1a04000 	mov	r4, r0
  43df8c:	e3530000 	cmp	r3, #0	; 0x0
  43df90:	0a000003 	beq	43dfa4 <_ZN15CControlManagerD1Ev+0x24>
  43df94:	e1a00003 	mov	r0, r3
  43df98:	e5933000 	ldr	r3, [r3]
  43df9c:	e1a0e00f 	mov	lr, pc
  43dfa0:	e593f004 	ldr	pc, [r3, #4]
  43dfa4:	e5943008 	ldr	r3, [r4, #8]
  43dfa8:	e3a02000 	mov	r2, #0	; 0x0
  43dfac:	e5842004 	str	r2, [r4, #4]
  43dfb0:	e1530002 	cmp	r3, r2
  43dfb4:	0a000003 	beq	43dfc8 <_ZN15CControlManagerD1Ev+0x48>
  43dfb8:	e1a00003 	mov	r0, r3
  43dfbc:	e5933000 	ldr	r3, [r3]
  43dfc0:	e1a0e00f 	mov	lr, pc
  43dfc4:	e593f004 	ldr	pc, [r3, #4]
  43dfc8:	e594300c 	ldr	r3, [r4, #12]
  43dfcc:	e3a02000 	mov	r2, #0	; 0x0
  43dfd0:	e5842008 	str	r2, [r4, #8]
  43dfd4:	e1530002 	cmp	r3, r2
  43dfd8:	0a000003 	beq	43dfec <_ZN15CControlManagerD1Ev+0x6c>
  43dfdc:	e1a00003 	mov	r0, r3
  43dfe0:	e5933000 	ldr	r3, [r3]
  43dfe4:	e1a0e00f 	mov	lr, pc
  43dfe8:	e593f004 	ldr	pc, [r3, #4]
  43dfec:	e5943010 	ldr	r3, [r4, #16]
  43dff0:	e3a02000 	mov	r2, #0	; 0x0
  43dff4:	e584200c 	str	r2, [r4, #12]
  43dff8:	e1530002 	cmp	r3, r2
  43dffc:	0a000003 	beq	43e010 <_ZN15CControlManagerD1Ev+0x90>
  43e000:	e1a00003 	mov	r0, r3
  43e004:	e5933000 	ldr	r3, [r3]
  43e008:	e1a0e00f 	mov	lr, pc
  43e00c:	e593f004 	ldr	pc, [r3, #4]
  43e010:	e5943018 	ldr	r3, [r4, #24]
  43e014:	e3a02000 	mov	r2, #0	; 0x0
  43e018:	e5842010 	str	r2, [r4, #16]
  43e01c:	e1530002 	cmp	r3, r2
  43e020:	0a000003 	beq	43e034 <_ZN15CControlManagerD1Ev+0xb4>
  43e024:	e1a00003 	mov	r0, r3
  43e028:	e5933000 	ldr	r3, [r3]
  43e02c:	e1a0e00f 	mov	lr, pc
  43e030:	e593f004 	ldr	pc, [r3, #4]
  43e034:	e3a03000 	mov	r3, #0	; 0x0
  43e038:	e1a00004 	mov	r0, r4
  43e03c:	e5843018 	str	r3, [r4, #24]
  43e040:	e8bd8010 	pop	{r4, pc}

/* _ZN15CControlManagerD2Ev
 * CControlManager::~CControlManager()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 16954
 * Address: 0x0043debc  Size: 0xc4
 * Instruction mode: ARM
 * Gameplay area: input
 * Component: unassigned
 * Attribution evidence: symbol scope:CControlManager; source candidate from embedded path
 * Source file candidate: CControlManager.cpp
 * Section: .text
 * Alias symbol indices: 16954
 * Status: analysis listing
 */

0043debc <_ZN15CControlManagerD2Ev>:
  43debc:	e92d4010 	push	{r4, lr}
  43dec0:	e5903004 	ldr	r3, [r0, #4]
  43dec4:	e1a04000 	mov	r4, r0
  43dec8:	e3530000 	cmp	r3, #0	; 0x0
  43decc:	0a000003 	beq	43dee0 <_ZN15CControlManagerD2Ev+0x24>
  43ded0:	e1a00003 	mov	r0, r3
  43ded4:	e5933000 	ldr	r3, [r3]
  43ded8:	e1a0e00f 	mov	lr, pc
  43dedc:	e593f004 	ldr	pc, [r3, #4]
  43dee0:	e5943008 	ldr	r3, [r4, #8]
  43dee4:	e3a02000 	mov	r2, #0	; 0x0
  43dee8:	e5842004 	str	r2, [r4, #4]
  43deec:	e1530002 	cmp	r3, r2
  43def0:	0a000003 	beq	43df04 <_ZN15CControlManagerD2Ev+0x48>
  43def4:	e1a00003 	mov	r0, r3
  43def8:	e5933000 	ldr	r3, [r3]
  43defc:	e1a0e00f 	mov	lr, pc
  43df00:	e593f004 	ldr	pc, [r3, #4]
  43df04:	e594300c 	ldr	r3, [r4, #12]
  43df08:	e3a02000 	mov	r2, #0	; 0x0
  43df0c:	e5842008 	str	r2, [r4, #8]
  43df10:	e1530002 	cmp	r3, r2
  43df14:	0a000003 	beq	43df28 <_ZN15CControlManagerD2Ev+0x6c>
  43df18:	e1a00003 	mov	r0, r3
  43df1c:	e5933000 	ldr	r3, [r3]
  43df20:	e1a0e00f 	mov	lr, pc
  43df24:	e593f004 	ldr	pc, [r3, #4]
  43df28:	e5943010 	ldr	r3, [r4, #16]
  43df2c:	e3a02000 	mov	r2, #0	; 0x0
  43df30:	e584200c 	str	r2, [r4, #12]
  43df34:	e1530002 	cmp	r3, r2
  43df38:	0a000003 	beq	43df4c <_ZN15CControlManagerD2Ev+0x90>
  43df3c:	e1a00003 	mov	r0, r3
  43df40:	e5933000 	ldr	r3, [r3]
  43df44:	e1a0e00f 	mov	lr, pc
  43df48:	e593f004 	ldr	pc, [r3, #4]
  43df4c:	e5943018 	ldr	r3, [r4, #24]
  43df50:	e3a02000 	mov	r2, #0	; 0x0
  43df54:	e5842010 	str	r2, [r4, #16]
  43df58:	e1530002 	cmp	r3, r2
  43df5c:	0a000003 	beq	43df70 <_ZN15CControlManagerD2Ev+0xb4>
  43df60:	e1a00003 	mov	r0, r3
  43df64:	e5933000 	ldr	r3, [r3]
  43df68:	e1a0e00f 	mov	lr, pc
  43df6c:	e593f004 	ldr	pc, [r3, #4]
  43df70:	e3a03000 	mov	r3, #0	; 0x0
  43df74:	e1a00004 	mov	r0, r4
  43df78:	e5843018 	str	r3, [r4, #24]
  43df7c:	e8bd8010 	pop	{r4, pc}

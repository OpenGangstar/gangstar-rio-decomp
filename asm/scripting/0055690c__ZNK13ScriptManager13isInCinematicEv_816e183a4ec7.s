/* _ZNK13ScriptManager13isInCinematicEv
 * ScriptManager::isInCinematic() const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 24446
 * Address: 0x0055690c  Size: 0x40
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptManager; source candidate from embedded path
 * Source file candidate: ScriptManager.cpp
 * Section: .text
 * Alias symbol indices: 24446
 * Status: analysis listing
 */

0055690c <_ZNK13ScriptManager13isInCinematicEv>:
  55690c:	e590000c 	ldr	r0, [r0, #12]
  556910:	e3500001 	cmp	r0, #1	; 0x1
  556914:	13500003 	cmpne	r0, #3	; 0x3
  556918:	0a000009 	beq	556944 <_ZNK13ScriptManager13isInCinematicEv+0x38>
  55691c:	e3500002 	cmp	r0, #2	; 0x2
  556920:	0a000007 	beq	556944 <_ZNK13ScriptManager13isInCinematicEv+0x38>
  556924:	e3500004 	cmp	r0, #4	; 0x4
  556928:	0a000005 	beq	556944 <_ZNK13ScriptManager13isInCinematicEv+0x38>
  55692c:	e3500006 	cmp	r0, #6	; 0x6
  556930:	0a000003 	beq	556944 <_ZNK13ScriptManager13isInCinematicEv+0x38>
  556934:	e3500005 	cmp	r0, #5	; 0x5
  556938:	13a00000 	movne	r0, #0	; 0x0
  55693c:	03a00001 	moveq	r0, #1	; 0x1
  556940:	e12fff1e 	bx	lr
  556944:	e3a00001 	mov	r0, #1	; 0x1
  556948:	e12fff1e 	bx	lr

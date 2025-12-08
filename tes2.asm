; ==========================================
; NASM Code to Display mpal.bin and mpixel.bin
; ==========================================
org 100h                ; .COM file format

section .text

start:
    ; 1. Set Video Mode 13h (320x200, 256 colors)
    mov ax, 0013h
    int 10h

    ; --------------------------------------
    ; 2. LOAD PALETTE (mpal.bin)
    ; --------------------------------------
    
    ; Open 'mpal.bin'
    mov ah, 3Dh         ; Open file function
    mov al, 0           ; Read-only mode
    mov dx, file_pal    ; Filename
    int 21h
    jc error_exit       ; If file not found, exit

    mov [handle], ax    ; Save file handle

    ; Read into buffer
    mov ah, 3Fh         ; Read file function
    mov bx, [handle]
    mov cx, 768         ; 256 colors * 3 bytes
    mov dx, pal_buff
    int 21h

    ; Close file
    mov ah, 3Eh
    mov bx, [handle]
    int 21h

    ; Apply Palette to Video Card
    mov dx, 3C8h        ; Palette Index Port
    mov al, 0           ; Start at color 0
    out dx, al
    
    mov dx, 3C9h        ; Palette Data Port
    mov si, pal_buff    ; Source buffer
    mov cx, 768         ; Count
    
set_pal_loop:
    lodsb               ; Load byte from [SI] into AL
    shr al, 2           ; Convert 8-bit color to VGA 6-bit (Divide by 4)
                        ; NOTE: If image is too dark, remove the line above!
    out dx, al          ; Send to port
    loop set_pal_loop

    ; --------------------------------------
    ; 3. LOAD PIXELS (mpixel.bin)
    ; --------------------------------------

    ; Open 'mpixel.bin'
    mov ah, 3Dh
    mov al, 0
    mov dx, file_pix
    int 21h
    jc error_exit
    mov bx, ax          ; Move handle to BX immediately

    ; Point DS to Video Memory (0A000h)
    mov ax, 0A000h
    mov ds, ax
    xor dx, dx          ; DX = 0

    ; Read Pixels Directly to Video Memory
    mov ah, 3Fh
    mov cx, 64000       ; 320 * 200 pixels
    int 21h

    ; Close file
    mov ah, 3Eh
    ; BX still holds handle
    int 21h

    ; --------------------------------------
    ; 4. WAIT & EXIT
    ; --------------------------------------
    
    ; Wait for key press
    xor ax, ax
    int 16h

    ; Restore Text Mode
    mov ax, 0003h
    int 10h

    ; Exit to DOS
    mov ax, 4C00h
    int 21h

error_exit:
    ; Restore Text Mode if error
    mov ax, 0003h
    int 10h
    
    ; Print simple error indicator (beep)
    mov dl, 07h
    mov ah, 02h
    int 21h
    
    mov ax, 4C00h
    int 21h

; ==========================================
; DATA SECTION
; ==========================================
section .data
    file_pal db 'ppal.bin', 0
    file_pix db 'ppixels.bin', 0
    handle   dw 0

section .bss
    pal_buff resb 768   ; Reserve 768 bytes for palette
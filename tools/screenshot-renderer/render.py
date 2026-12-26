"""Pixel-exact reference renderer of the Orao Terminal 1.0 screen layout.
Uses the real font from the source; the layout follows the engine (6x8 cells, 40x32 grid)."""
import json
from PIL import Image
FONT=json.load(open('font.json'))
class Scr:
    def __init__(s): s.px=[[0]*256 for _ in range(256)]
    def cell(s,col,row,ch,xoff=0,inv=0):
        o=(ord(ch)-0x20)*8
        for r in range(8):
            g=FONT[o+r]
            for j in range(1,7):
                s.px[row*8+r][col*6+j-1+xoff]=((g>>j)&1)^inv
    def text(s,col,row,txt,xoff=8,inv=0):
        for i,c in enumerate(txt): s.cell(col+i,row,c,xoff,inv)
    def cursor(s,col,row,xoff=8):
        for r in range(8):
            for k in range(6): s.px[row*8+r][col*6+k+xoff]^=1
    def bars(s,baud='4800',bell=True):
        for y in range(16,24): s.px[y]=[0]*256
        s.text(0,2,'ORAO Terminal v1.0',0)
        s.text(34,2,'B' if bell else ' ',16); s.text(36,2,baud.rjust(4),16)
        for y in range(16,24): s.px[y]=[v^1 for v in s.px[y]]
        s.px[15]=[1]*256; s.px[231]=[1]*256
        for y in range(232,240): s.px[y]=[1]*256
        s.text(0,29,'CTL+I IMENIK',0,1); s.text(27,29,'PF3 KRAJ VEZE',16,1)
    def png(s,path,scale=3):
        im=Image.new('L',(256,256))
        im.putdata([255 if v else 0 for row in s.px for v in row])
        im=im.resize((256*scale,256*scale),Image.NEAREST).convert('RGB')
        im.save(path)
def lines(s,row0,items,**kw):
    for i,t in enumerate(items): s.text(0,row0+i,t,**kw)

# 1 main menu (no bar yet)
a=Scr(); lines(a,5,['ORAO TERMINAL V1.0','','ODABERI MOD','','1. WIFI MODEM','2. RS232']); a.cursor(0,11); a.png('../../docs/screenshots/01-main-menu.png')
# 2 wifi mode: help keys, bar, cursor
b=Scr(); b.text(0,5,'WIFI MODEM MOD'); lines(b,7,['PF1 BRISANJE EKRANA','PF2 ZVUK ISKLJ/UKLJ','PF3 KRAJ VEZE','PF4 RESET TERMINALA']); b.bars(); b.cursor(0,12); b.png('../../docs/screenshots/02-wifi-mode.png')
# 3 connected, sample session with reverse video
c=Scr(); c.bars()
lines(c,4,['ATDT BBS.RETROCAMPUS.COM:6503','CONNECT 4800','','Welcome! (sample text)',''])
c.text(0,9,' MAIN MENU'.ljust(40),8,1)
lines(c,10,['','[M] Messages','[F] Files','[G] Goodbye','','Your choice: '])
c.cursor(13,15); c.png('../../docs/screenshots/03-connected-ansi.png')
# 4 phone book
d=Scr(); d.bars(); d.text(0,4,'IMENIK')
ent=['1. BBS.RETROCAMPUS.COM:6503','2. BBS.OUTSOFTWARE.IT:12848','3. PARTICLESBBS.DYNDNS.ORG:6400','4. ALCATRAZBBS.DDNS.NET:9000']
for k,e in enumerate(ent): d.text(0,6+k,e.ljust(40),8,1 if k==1 else 0)
d.text(31,27,'PF1 IZLAZ',8); d.png('../../docs/screenshots/04-phonebook.png')
# 5 hang up
e=Scr(); e.bars(); lines(e,4,['OK','','+++','OK','ATH','OK','','KRAJ VEZE','']); e.cursor(0,13); e.png('../../docs/screenshots/05-hangup.png')
print('ok')

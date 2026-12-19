#!/usr/bin/env python3
"""Monte Carlo simulation of Scene 1 of The Unfinished Effigy (Aboard the Shining Coin).

PLAYTEST tool. It models the six pregenerated characters against the Scene 1 reavers
using Core Rules §2 and §10, the Adversaries chapter and Module G, as read on main at
90dfb73. Rulings and simplifications are listed in README.md in this folder and in
docs/design/Rules Audit/simplicity-flow/effigy-scene-1-balance-notes.md.

Standard library only. Examples:

    python3 scene1_sim.py --layout main --kossos brute       # main
    python3 scene1_sim.py --layout fixed --kossos brute      # new layout only
    python3 scene1_sim.py                                    # PR #111 (fixed, skirmisher)

One RNG stream runs every party size in order, so a result reproduces only with the
same --fights, --seed and --sizes.
"""
import argparse, random, statistics as st
from collections import Counter, defaultdict

ap = argparse.ArgumentParser(description="Monte Carlo simulation of The Unfinished Effigy, Scene 1.")
ap.add_argument("--fights", type=int, default=20000, help="fights per party size (default 20000)")
ap.add_argument("--seed", type=int, default=99, help="RNG seed; one stream runs 4, 5, then 6 PCs (default 99)")
ap.add_argument("--layout", choices=["main", "fixed"], default="fixed",
                help="main: 13 +3 at 5-6 PCs (main at 90dfb73); fixed: 10 +3 at 4-6 PCs (PR #111)")
ap.add_argument("--kossos", choices=["brute", "skirmisher"], default="skirmisher",
                help="brute: card on main; skirmisher: card in PR #111")
ap.add_argument("--sizes", default="4,5,6", help="party sizes, comma-separated (default 4,5,6)")
ARGS = ap.parse_args()
R = random.Random(ARGS.seed)
SKIRM = ARGS.kossos == "skirmisher"
HR = SKIRM          # Hit and Run on Kossos's successful Maneuver
DTC = 1             # Dirty Trick costs 1 Woe
d12=lambda:R.randint(1,12)

def roll(skill,mods,bonus,diff=None):
    bonus=min(bonus,2); c=d12(); others=[d12() for _ in range(1+bonus)]; o=max(others)
    tot=c+o+skill+mods
    crit=c==o
    return dict(t=tot,c=c,o=o,crit=crit,comp=c>o)

def power(tot,diff,tags,crit):
    return 1+min(tags,2)+max(0,(tot-diff)//3)+(1 if crit else 0)

# ---- characters: action -> (skill+gear mod, tag power, free dice)
PCS={
 'Hadrek':dict(pools={'S':14,'M':11,'P':7,'N':10},edge={'S':2,'M':0,'P':0,'N':1},
   act={'A':(5,1,1,'S'),'D':(4,2,0,'S'),'F':(0,0,0,'M'),'M':(2,1,0,'M')}),
 'Nessa':dict(pools={'S':9,'M':14,'P':10,'N':9},edge={'S':0,'M':2,'P':1,'N':0},
   act={'A':(1,1,0,'S'),'D':(2,0,0,'S'),'F':(2,1,0,'M'),'M':(4,2,1,'M')}),
 'Maro':dict(pools={'S':9,'M':11,'P':10,'N':12},edge={'S':0,'M':0,'P':1,'N':2},
   act={'A':(1,0,0,'S'),'D':(0,0,0,'S'),'F':(3,1,0,'M'),'M':(2,0,0,'M')}),
 'Yara':dict(pools={'S':11,'M':12,'P':10,'N':9},edge={'S':1,'M':1,'P':1,'N':0},
   act={'A':(3,0,0,'S'),'D':(2,0,0,'S'),'F':(0,0,0,'M'),'M':(3,1,0,'M')}),
 'Ketha':dict(pools={'S':8,'M':9,'P':11,'N':14},edge={'S':0,'M':0,'P':1,'N':2},
   act={'A':(0,0,0,'S'),'D':(1,0,0,'S'),'F':(1,0,0,'M'),'M':(4,1,2,'N')}),  # M = Veil of Ash (Arcana, rote+spec dice, Shade tag)
 'Aasiya':dict(pools={'S':8,'M':8,'P':16,'N':10},edge={'S':0,'M':0,'P':2,'N':1},
   act={'A':(0,0,0,'S'),'D':(1,0,0,'S'),'F':(0,0,0,'M'),'M':(2,0,0,'M')}),
}
NPCS={ # ratings, Guard, tags (unused: adversaries add a flat 1 Tag Power), Heavy Hitter, GM action mix
 'Precia':dict(r={'A':2,'D':4,'F':2,'M':2},g=1,tags={'A':1,'D':1,'F':1,'M':1},hh=False,
   mix={'A':10,'D':20,'F':35,'M':35}),
 'Kossos':(dict(r={'A':2,'D':2,'F':0,'M':4},g=1,tags={'A':1,'D':1,'F':1,'M':1},hh=False,mix={'A':35,'D':20,'M':45})
            if SKIRM else
            dict(r={'A':4,'D':2,'F':0,'M':0},g=1,tags={'A':1,'D':1,'F':1,'M':1},hh=True,mix={'A':75,'D':25})),
 'Reavers':dict(r={'A':2,'D':0,'F':0,'M':-2},g=0,tags={'A':1,'D':0,'F':1,'M':0},hh=True,minion=True,mix={'A':80,'D':20}),
 'Reavers2':dict(r={'A':2,'D':0,'F':0,'M':-2},g=0,tags={'A':1,'D':0,'F':1,'M':0},hh=True,minion=True,mix={'A':80,'D':20}),
}
INTER={('A','A'):'I',('A','D'):'V',('A','F'):'Atr',('A','M'):'V',('D','D'):'I',('D','F'):'Dtr',('D','M'):'V',('F','F'):'V',('F','M'):'V',('M','M'):'I'}
def inter(p,n):
    if (p,n) in INTER: return {'I':'I','V':'V','Atr':'Ntr','Dtr':'Ptr'}[INTER[(p,n)]]
    return {'I':'I','V':'V','Atr':'Ptr','Dtr':'Ntr'}[INTER[(n,p)]]
# 'Atr' from PC perspective: PC Attack vs NPC Feint -> NPC feint trumped, PC attack independent
# returns for (pc,npc): I=both independent, V=versus, Atr=npc trumped (pc independent), Dtr=pc trumped (npc independent)
# reversed keys: Ptr = pc trumped, npc independent ; Ntr = npc trumped, pc independent

ORDER=['Nessa','Hadrek','Ketha','Yara','Maro','Aasiya']
def fight(n):
    party=[c for c in ORDER if c in ['Hadrek','Nessa','Maro','Yara','Ketha','Aasiya'][:n]] if n<6 else ORDER[:]
    if n==5: party=[c for c in ORDER if c!='Aasiya']
    if n==4: party=[c for c in ORDER if c not in('Aasiya','Maro')]
    pools={c:dict(PCS[c]['pools']) for c in party}
    lead=d12()+d12()+4+2
    pstart=max(1,lead//3+(len(party)-1)); pdisp=pstart
    if n==4 or ARGS.layout=='fixed': npc=['Precia','Kossos']; reserve='Reavers'
    else: npc=['Precia','Kossos','Reavers']; reserve='Reavers2'
    nstart=sum(5 if x in('Precia','Kossos') else 3 for x in npc); ndisp=nstart
    woe=2*n; weal=0
    st_=dict(woeSpent=Counter(),veil=set(),ketha=[0]*7,corr=0,kethaOut=False,smooth=False,alley=False,hidden=False,
             helps=Counter(),ktier=0,laststand=False,backlash=0,volleys=0,resist=0)
    pend={'pGP':0,'pImp':0,'nGP':0,'nImp':0}
    prot=[];nrot=[];plast=None;nlast=None
    def nextactor(rot,avail,last,pref):
        if not rot: rot.extend([a for a in pref if a in avail])
        for i,a in enumerate(rot):
            if a!=last or len(avail)==1: return rot.pop(i)
        a=rot.pop(0); return a
    def ktier(): 
        t=st_['ketha']; return max([i for i in range(1,7) if t[i]] or [0])
    def mark(tier):
        t=st_['ketha']
        for i in range(tier,7):
            if not t[i]: t[i]=1; break
        if t[6]: st_['kethaOut']=True
    def pay(c,pool,amt):
        if pools[c][pool]>=amt: pools[c][pool]-=amt; return True
        return False
    ex=0
    while ex<12:
        ex+=1; hh=set(); attacked=False
        for v in range(3):
            st_['volleys']+=1
            pav=[c for c in party if not (c=='Ketha' and st_['kethaOut'])]
            nav=list(npc)
            pa=nextactor(prot,pav,plast,party); plast=pa
            na=nextactor(nrot,nav,nlast,['Precia','Kossos','Reavers','Reavers2']); nlast=na
            low=pdisp<=max(2,pstart*0.4)
            # ---- PC choice (adaptive, not scripted)
            if pa=='Hadrek': pact='D' if (low and pdisp<pstart) or R.random()<0.2 else 'A'
            elif pa=='Nessa': pact='M' if R.random()<0.5 else 'F'
            elif pa=='Maro': pact='F' if R.random()<0.7 else 'M'
            elif pa=='Yara': pact='D' if low and pdisp<pstart else ('A' if R.random()<0.7 else 'M')
            elif pa=='Ketha': pact='M' if len(st_['veil'])<min(3,len(party)-1) else ('D' if R.random()<0.5 else 'M')
            else: pact='D' if pdisp<pstart and R.random()<0.6 else 'M'
            mix=dict(NPCS[na]['mix'])
            if na=='Precia' and ndisp<=nstart*0.5: mix={'A':50,'D':20,'F':20,'M':10}
            if ndisp<=3 and not st_['laststand']: mix['D']=mix.get('D',0)+40
            nact=R.choices(list(mix),list(mix.values()))[0]
            it=inter(pact,nact)
            # ---- build PC roll
            def pcroll(diff):
                nonlocal weal
                sk,tg,free,pool=PCS[pa]['act'][pact]
                spell=(pa=='Ketha' and pact=='M')
                mods=-ktier() if pa=='Ketha' else 0; cond=0
                if pact=='D':
                    vs=[x for x in st_['veil'] if x==pa]
                    cond=1 if vs else 0
                bonus=free; effortUsed=False
                if pend['pImp']: mods-=3; pend['pImp']=0
                if pend['pGP']: bonus+=1; pend['pGP']=0; opening=True
                else: opening=False
                ghost=(pa=='Nessa' and pact=='M')
                if ghost and bonus<2: bonus+=1; effortUsed=True
                # help from non-actors
                for h in [x for x in party if x!=pa and not(x=='Ketha' and st_['kethaOut'])]:
                    if bonus>=2: break
                    p=max(pools[h],key=pools[h].get)
                    if pools[h][p]>3:
                        pools[h][p]-=1; bonus+=1; st_['helps'][h]+=1
                        if h=='Hadrek' and pact=='D' and not cond and pools['Hadrek']['S']>2: pools['Hadrek']['S']-=1; cond=1; st_['helps']['Shieldwall']+=1
                cost=max(0,3-PCS[pa]['edge'][pool])
                if bonus<2 and not effortUsed and cost<=1 and pools[pa][pool]>cost+2:
                    pools[pa][pool]-=cost; bonus+=1; effortUsed=True
                if bonus<2 and weal>=1 and pact in('A','F'): weal-=1; bonus+=1
                if spell:
                    if not effortUsed: pass  # Focused Channel: 0 Pneuma
                    else: pools[pa]['N']-=1
                r=roll(sk,mods+cond,bonus)
                r.update(tg=tg,effort=effortUsed,cost=cost,pool=pool,spell=spell,opening=opening)
                return r
            def nroll():
                m=NPCS[na]; sk=m['r'][nact]+(1 if m.get('minion') and 'Precia' in npc else 0)
                if nact=='A' and m.get('minion') and attacked: sk+=1
                mods=0;bonus=0
                if pend['nImp']: mods-=3; pend['nImp']=0
                if pend['nGP']: bonus+=1; pend['nGP']=0
                r=roll(sk,mods,bonus); r['tg']=1; return r  # flat Tag Power (Adversaries)
            pres=nres=None; pwin=nwin=False; ppow=npow=0
            if it=='V':
                pres=pcroll(0); nres=nroll()
                if pres['t']>nres['t']: pwin=True; ppow=power(pres['t'],nres['t'],pres['tg'],pres['crit'])
                elif nres['t']>pres['t']: nwin=True; npow=power(nres['t'],pres['t'],nres['tg'],nres['crit'])
            else:
                if it in('I','Ntr'):
                    g=NPCS[na]['g']; pres=pcroll(0); D=15+g
                    if pres['t']>=D: pwin=True; ppow=power(pres['t'],D,pres['tg'],pres['crit'])
                    pres['D']=D
                if it in('I','Ptr'):
                    nres=nroll()
                    if nres['t']>=15: nwin=True; npow=power(nres['t'],15,nres['tg'],nres['crit'])
            # ---- PC effects
            if pres and pwin:
                if pres['opening'] and pa=='Nessa': ppow+=1
                if pa=='Nessa' and pact=='F' and st_['hidden'] and not st_['alley']: ppow+=1; st_['alley']=True
                if not pres['effort'] and pres['cost']<=1 and pools[pa][pres['pool']]>pres['cost']+2: pools[pa][pres['pool']]-=pres['cost']; ppow+=1
                if pact in('A','F'):
                    loss=ppow+1+(1 if pa=='Hadrek' and pact=='A' else 0)
                    if st_['laststand']: pass
                    ndisp-=loss
                elif pact=='D':
                    r=min(ppow,pstart-pdisp); pdisp+=r; weal=min(6,weal+ppow-r)
                else:
                    p=ppow
                    if pres['spell']:
                        tgt=[x for x in party if x not in st_['veil'] and x!='Ketha']
                        if p>=2 and tgt: st_['veil'].add(tgt[0]); p-=2
                    if p>=1 and not pend['pGP']: pend['pGP']=1; p-=1
                    if p>=1: pend['nImp']=1; p-=1
                    if pa=='Nessa': st_['hidden']=True
                    weal=min(6,weal+p); ppow=p
            elif pres and pa=='Maro' and pact=='F' and it in('I','Ntr') and not st_['smooth']:
                st_['smooth']=True; ndisp-=2  # Smooth Recovery: SwC with 1 Power
            # Ketha backlash
            if pres and pres['spell']:
                risk=d12()<=3; sev=[]
                if pres['crit'] and not pwin: sev.append(3)
                elif pres['comp']: sev.append(2)
                if risk: sev.append(R.choice([1,1,2,2,3]))
                for s in sev:
                    st_['backlash']+=1
                    if s==1 and True: woe+=1; continue  # buy off minor
                    surplus=ppow if pwin else 0
                    m=min(surplus,s); s-=m
                    if pwin: weal=max(0,weal-m)
                    if s==0: continue
                    tier=s  # winded1/drained2/spent3
                    # resist: 2 tiers, roll 2+edge(S=0) dice highest -> cost
                    hi=max(d12(),d12()); c=3 if hi<=4 else 2 if hi<=8 else 1
                    if pools['Ketha']['S']>=c: pools['Ketha']['S']-=c; tier=max(0,tier-2); st_['resist']+=1
                    st_['corr']+=1
                    if tier: mark(tier)
            # ---- NPC effects
            if nres and nwin:
                if NPCS[na]['hh'] and nact=='A' and na not in hh: npow+=1; hh.add(na)
                if nact in('A','F'): pdisp-=npow+1
                elif nact=='D':
                    if not st_['laststand']: ndisp=min(nstart,ndisp+npow) if ndisp<nstart else ndisp
                else:
                    p=npow
                    if p>=1: pend['pImp']=1; p-=1
                    if p>=1: pend['nGP']=1; p-=1
                    elif na=='Precia' and woe>=1 and not pend['nGP']: woe-=1; pend['nGP']=1; st_['woeSpent']['Covering Move']+=1
                if na=='Kossos' and nact=='M' and HR: pdisp-=1
                if na=='Kossos' and woe>=DTC and not pend['pImp'] and 'dt'+str(ex) not in st_: woe-=DTC; pend['pImp']=1; st_['dt'+str(ex)]=1; st_['woeSpent']['Dirty Trick']+=1
            if nact=='A' and NPCS[na].get('minion') or (nact=='A' and na in npc): attacked=True
            # ---- defeat checks
            if st_['laststand']:
                return dict(win=pdisp>0, mutual=pdisp<=0, ex=ex, vol=st_['volleys'],pd=pdisp,ps=pstart,st=st_,pools=pools,woe=woe,ns=nstart,last=True)
            if ndisp<=0 and pdisp<=0: return dict(win=False,mutual=True,ex=ex,vol=st_['volleys'],pd=pdisp,ps=pstart,st=st_,pools=pools,woe=woe,ns=nstart,last=False)
            if pdisp<=0: return dict(win=False,mutual=False,ex=ex,vol=st_['volleys'],pd=pdisp,ps=pstart,st=st_,pools=pools,woe=woe,ns=nstart,last=False)
            if ndisp<=0:
                if 'Precia' in npc and woe>=2 and not st_['laststand']:
                    woe-=2; st_['laststand']=True; ndisp=0; st_['woeSpent']['Last Stand']+=1; continue
                return dict(win=True,mutual=False,ex=ex,vol=st_['volleys'],pd=pdisp,ps=pstart,st=st_,pools=pools,woe=woe,ns=nstart,last=False)
        if ex==1:  # reinforcement
            npc.append(reserve); ndisp+=3
    return dict(win=False,mutual=False,ex=ex,vol=st_['volleys'],pd=pdisp,ps=pstart,st=st_,pools=pools,woe=woe,ns=nstart,last=False,timeout=True)

N=ARGS.fights
print(f"# Scene 1 simulation: layout={ARGS.layout}, kossos={ARGS.kossos}, fights={N}, seed={ARGS.seed}")
for n in [int(x) for x in ARGS.sizes.split(',')]:
    res=[fight(n) for _ in range(N)]
    w=sum(r['win'] for r in res)/N; mu=sum(r['mutual'] for r in res)/N
    to=sum(r.get('timeout',False) for r in res)/N
    vols=[r['vol'] for r in res]; exs=[r['ex'] for r in res]
    wins=[r for r in res if r['win']]
    dl=[(r['ps']-r['pd'])/r['ps'] for r in wins]
    grade=Counter('None' if x<=0 else 'Minor' if x<0.5 else 'Significant' if x<0.75 else 'Major' for x in dl)
    ko=sum(r['st']['kethaOut'] for r in res)/N
    bl=st.mean(r['st']['backlash'] for r in res); corr=st.mean(r['st']['corr'] for r in res)
    kt=Counter(max([i for i in range(1,7) if r['st']['ketha'][i]] or [0]) for r in res)
    ls=sum(r['st']['woeSpent']['Last Stand']>0 for r in res)/N
    lsw=sum(r['win'] for r in res if r['last'])/max(1,sum(r['last'] for r in res))
    ps=st.mean(r['ps'] for r in res)
    hp=Counter();[hp.update(r['st']['helps']) for r in res]
    print(f"\n== {n} PCs (N={N}) party start Disp avg {ps:.1f} vs reavers {res[0]['ns']}+3")
    print(f" party win {w:.1%}  loss {1-w-mu:.1%} (mutual {mu:.1%}, timeout {to:.1%})")
    print(f" volleys median {st.median(vols)}  mean {st.mean(vols):.1f}; exchanges mean {st.mean(exs):.2f}; ended in exch1 {sum(e==1 for e in exs)/N:.1%}")
    print(f" compromise on wins: " + ", ".join(f"{k} {v/len(wins):.0%}" for k,v in grade.most_common()))
    print(f" Last Stand used {ls:.1%} (party still won {lsw:.0%} of those)")
    print(f" Ketha: backlashes/fight {bl:.2f}, Corruption boxes {corr:.2f}, Taken Out {ko:.1%}, worst Weariness tier dist {dict(sorted(kt.items()))}")
    print(f" Dirty Trick per fight {st.mean(r['st']['woeSpent']['Dirty Trick'] for r in res):.2f}")
    print(f" helps per fight: " + ", ".join(f"{k} {v/N:.1f}" for k,v in hp.most_common()))
    end=defaultdict(list)
    for r in res:
        for c,p in r['pools'].items(): end[c].append(PCS[c]['pools']['S']-p['S'])
    print(" avg Soma spent: "+", ".join(f"{c} {st.mean(v):.1f}" for c,v in end.items()))

// Design review only. Each action button stands in for one verified gameplay event.
const course = [
  ["Site tour", "Meet Hank at the office", [
    ["wave","I’m Hank. See the crane? The striped lot beside it is yours. Let’s get you earning rent.","Find my plot"],
    ["point","Check the outline against your plot number. Ready to run this site?","Accept job"]]],
  ["Foundation","Place your foundation",[
    ["plan","This footprint carries the whole tower. Check the corners before you spend anything.","Review footprint"],
    ["point","That slab costs $80. Confirm once and wait for the crane crew to clear out.","Place • $80"]]],
  ["First business","Open your first office",[
    ["point","Open Floors and choose Office. Preview shows where it will land. Your cash stays put.","Preview office"],
    ["plan","Line up the crane with the footprint. Check the load and the $120 price before you confirm.","Build • $120"],
    ["wave","The office is open. Auto can place later floors for you. You still pay for each one.","See Auto"]]],
  ["Rent","Trace your first payment",[
    ["wave","Watch the office windows. When rent arrives, the payment floats above the floor that earned it.","Receive rent"],
    ["plan","Open Rent. Find F1 and read how much it pays and how often.","Check F1 rate"],
    ["point","That’s $12 every 10 seconds from this office. Rent can pay for your next floor.","Got it"]]],
  ["Build higher","Run three floors",[
    ["plan","Another office earns rent but adds weight. A structural floor supports the level below and earns no rent.","Choose floor 2"],
    ["wave","Your turn. Get three floors running. Check the load before you buy.","Run three floors"]]],
  ["Respect gravity","Inspect the weakest support",[
    ["point","Open Inspect and choose Weakest. Follow the load down through the posts to the ground.","Trace load"],
    ["plan","Compare load with capacity. Each floor adds weight to the posts below. Wear cuts what a post can carry.","Select socket"],
    ["stop","At 100% you’ve used all its capacity. Above that, damage can spread. Check the cause before adding weight.","Read warning"]]],
  ["Lasting rescue","Practice • Save the post",[
    ["stop","Practice tower only. F1’s southwest post is worn. Find it in Inspect. Your own tower keeps running.","Find F1 SW"],
    ["point","Brace the floor now. That buys 20 seconds. It won’t heal the post.","Brace • 20s"],
    ["plan","Compare Footing. The base gets stronger, but the post still overloads when the brace ends.","Reject footing"],
    ["point","Check Repair. The forecast must stay below 100% after the brace ends. Use the practice budget.","Repair • $30"],
    ["wave","The amber shore is gone. Check that the sleeve stayed and the tower is still below its limit.","Check expiry"]]],
  ["Recovery","Practice • Restore F3",[
    ["stop","New practice site. The third floor is giving way. Use Evacuate to get clear.","Evacuate"],
    ["plan","Read the first break report. Find the lost section and check which floors still operate.","Inspect loss"],
    ["point","F1 and F2 survived. Claim salvage once. Keep those floors working while you rebuild.","Claim salvage"],
    ["plan","Review the quote for F3. Start at the lowest break so the floor above has a path to the ground.","Restore F3"],
    ["wave","Check F3 is running again. F4 still needs work. You saved the lower floors without starting over.","Check survivors"]]]
]
const $=s=>document.querySelector(s)
const nav=$("nav"), copy=$("#copy"), panel=$("article")
let unit=0, beat=0, mode="talk", speed=0, hints=false, earned=false, timer, reveal
const current=()=>course[unit][2][beat]
function button(label,run,style="") {
  const b=document.createElement("button")
  b.textContent=label
  b.className=style
  b.onclick=run
  nav.append(b)
  return b
}
function render(next="talk"){
  clearInterval(timer)
  reveal=null
  mode=next
  const [title,task,steps]=course[unit]
  const [pose,line,action]=current()
  const closed=mode==="closed"
  const done=mode==="done"
  panel.hidden=closed
  $("#return").hidden=!closed
  $("#return").textContent=closed && earned?"Talk to Hank • Replay":"Talk to Hank"
  $("#counter").textContent=done?"GRADUATED":(unit+1)+" / 8  •  "+title
  $("#task").textContent=done?"Choose your next investment":task
  $("#fill").style.width=(done?100:(unit+beat/steps.length)*12.5)+"%"
  $("#lesson").textContent=done?"Job complete":title
  $("#prefs").hidden=mode!=="talk"
  nav.replaceChildren()
  copy.replaceChildren()
  if(closed){$("#return").focus();return}
  const label=document.createElement("b"), body=document.createElement("span")
  copy.append(label,body)
  $("#face").className=pose
  const resume=()=>render()
  if(mode==="talk"){
    label.textContent=(unit>=6?"PRACTICE  •  ":"")+"Step "+(beat+1)+" of "+steps.length
    body.textContent=line
    const back=button("Back",()=>{
      if(beat)beat--
      else if(unit){unit--;beat=course[unit][2].length-1}
      resume()
    },"muted")
    back.disabled=!unit&&!beat
    button("Skip",()=>render("skip"),"stop")
    button("Replay",()=>{beat=0;resume()})
    const more=button("Continue",()=>reveal?reveal():render("act"),"primary")
    if(speed){
      let i=0
      body.textContent=""
      more.textContent="Reveal"
      reveal=()=>{clearInterval(timer);body.textContent=line;more.textContent="Continue";reveal=null}
      timer=setInterval(()=>{body.textContent=line.slice(0,++i);if(i>=line.length)reveal()},speed)
    }
  }else if(mode==="act"){
    label.textContent="REVIEW ONLY  •  Simulate a verified action"
    body.textContent=action+(hints?"  •  Camera hint on":"")
    button("Back",resume,"muted")
    button(action,advance,"primary gold")
  }else if(mode==="prefs"){
    label.textContent="Reading options"
    body.textContent="Reveal finishes a line immediately. Camera hints are optional."
    button("Text • "+({0:"Instant",22:"Fast",46:"Slow"})[speed],()=>{
      speed=speed===0?22:speed===22?46:0
      render("prefs")
    })
    button("Hints • "+(hints?"On":"Off"),()=>{hints=!hints;render("prefs")})
    button("Back",resume,"primary")
  }else if(mode==="skip"){
    label.textContent="Leave the lesson?"
    body.textContent="Your tower keeps running. Talk to me to pick up here."
    button("Back",resume)
    button("Skip tutorial",()=>render("closed"),"stop")
  }else if(mode==="safe"){
    $("#face").className="stop"
    label.textContent="Evacuated • Lesson paused"
    body.textContent="Check the site from safety. Resume when the danger has passed."
    button("Stay outside",()=>render("closed"))
    button("Resume",resume,"primary")
  }else if(done){
    label.textContent=earned?"Already earned • Site graduate":"Site graduate • Title earned"
    earned=true
    body.textContent="Your site, your call. Check the next milestone and choose where to invest."
    button("Replay",()=>{unit=beat=0;resume()})
    button("Finish",()=>{panel.hidden=true;$("#return").hidden=false;$("#return").focus()},"primary")
  }
  const focus=nav.querySelector(".primary") || nav.querySelector("button:not(:disabled)")
  focus?.focus({preventScroll:true})
}
function advance(){
  if(beat+1<course[unit][2].length)beat++
  else if(unit<course.length-1){unit++;beat=0}
  else return render("done")
  render()
}
$("#close").onclick=()=>mode==="done"?nav.querySelector(".primary").click():render("closed")
$("#return").onclick=()=>render(mode==="done"?"done":"talk")
$("#evac").onclick=()=>unit===7&&beat===0?advance():render("safe")
$("#prefs").onclick=()=>render("prefs")
document.addEventListener("keydown",e=>{
  if(e.key==="Escape"){
    if(mode==="done")$("#close").click()
    else if(mode!=="closed")render(mode==="talk"?"closed":"talk")
  }
})
render()

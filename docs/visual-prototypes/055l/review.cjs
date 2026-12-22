// From the repository root with Playwright and Chrome available.
const {chromium}=require("playwright")
;(async()=>{
const b=await chromium.launch({channel:"chrome",headless:true})
try{
const page=await b.newPage()
const dir="docs/visual-prototypes/055l/"
await page.goto(require("url").pathToFileURL(dir+"index.html").href)
await page.evaluate(()=>document.fonts.ready)
const snap=async name=>page.screenshot({path:dir+name+".jpg",quality:90})
for(const [width,height] of [[1280,720],[844,390],[390,844],[320,568],[667,320]]){
await page.setViewportSize({width,height})
const report=await page.evaluate(()=>{
const issues=[]
for(unit=0;unit<course.length;unit++)for(beat=0;beat<course[unit][2].length;beat++)for(const state of ["talk","act","prefs","skip","safe"]){
 render(state)
 const r=panel.getBoundingClientRect()
 if(r.top<$("aside").getBoundingClientRect().bottom || r.bottom>innerHeight)issues.push([unit,beat,state,"panel"])
 for(const b of document.querySelectorAll("button")){
 const a=b.getBoundingClientRect()
 if(a.width&&(a.width<44||a.height<44||a.right>innerWidth||a.left<0||b.scrollWidth>b.clientWidth+1))issues.push([unit,beat,state,b.textContent])
 }
}
unit=beat=0;render()
return [issues.length,issues.slice(0,3)]
})
console.log(width,report)
if(report[0])throw Error("layout")
if(width===1280)await snap("Welcome")
if(width===844){await page.evaluate(()=>{unit=7;render()});await snap("Safety")}
if(width===390){await page.evaluate(()=>{unit=6;beat=2;render()});await snap("Mobile")}
}
await page.evaluate(()=>{
const click=s=>document.querySelector(s).click()
for(let i=0;i<2;i++){
for(let n=0;n<course.flatMap(c=>c[2]).length;n++){
 if(mode!=="talk"||document.activeElement.textContent!=="Continue")throw Error("focus")
 click("nav .primary")
 if(mode!=="act")throw Error("no action")
 click("nav .primary")
}
if(mode!=="done"||!earned||i===1&&!copy.textContent.includes("Already earned"))throw Error("graduation")
click("nav button")
}
click("#close");if(!panel.hidden||!$("#task").textContent)throw Error("close")
click("#return");click("nav .stop");click("nav .stop");click("#return");click("#evac")
if(mode!=="safe")throw Error("evac")
click("nav .primary");click("#prefs");click("nav button");click("nav .primary");click("nav .primary")
if(mode!=="talk"||reveal!==null)throw Error("reveal")
})
console.log('flow passed')
}finally{await b.close()}
})().catch(error=>{console.error(error);process.exitCode=1})

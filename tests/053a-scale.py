"""Run from repo root. Generate a standalone Studio massing study from 053 dimensions."""
import xml.etree.ElementTree as ET
from pathlib import Path

source = ET.parse("studio/053-industrial.rbxlx")
def dimensions(model, part):
    for item in source.iter("Item"):
        if item.get("class") == "Model" and item.findtext('Properties/string[@name="Name"]') == model:
            for p in item.iter("Properties"):
                if p.findtext('string[@name="Name"]') == part and p.find('Vector3[@name="size"]') is not None:
                    return tuple(round(float(v.text), 3) for v in p.find('Vector3[@name="size"]'))

assert dimensions("Deck", "Deck")[::2] == (14.6, 14.6)
assert dimensions("Foundation", "Slab")[::2] == (20, 20)
assert dimensions("Base", "Pad")[::2] == (7, 7)
width = dimensions("Deck", "Header")[0]
assert width == 17.4
root = ET.Element("roblox", version="4")
def obj(parent, kind, name):
    item = ET.SubElement(parent, "Item", {"class":kind, "referent":f"RBX{len(list(root.iter('Item')))}"})
    ET.SubElement(ET.SubElement(item, "Properties"), "string", name="Name").text = name
    return item

world = obj(root, "Workspace", "Workspace")
def block(name, x,y,z, w,h,d, color, opacity=1):
    p = obj(group, "Part", name).find("Properties")
    ET.SubElement(p,"bool",name="Anchored").text = "true"
    ET.SubElement(p,"Color3uint8",name="Color3uint8").text = str(0xff000000 + color)
    ET.SubElement(p,"float",name="Transparency").text = str(1-opacity)
    for tag,key,values in [("Vector3","size",(w,h,d)),("CoordinateFrame","CFrame",(origin+x,y,z,1,0,0,0,1,0,0,0,1))]:
        node = ET.SubElement(p,tag,name=key)
        for axis,val in zip("X Y Z R00 R01 R02 R10 R11 R12 R20 R21 R22".split(), values):
            ET.SubElement(node,axis).text = str(round(val,5))

steel, stone, blue, gold = 0x263848,0xc3ced3,0x458db1,0xffad29
for origin,scale in [(-72,1),(0,2),(72,2.5)]:
    group = obj(world,"Model",f"{scale}x")
    side = width*scale
    a = side/2
    block("Plot",0,-.25,4,64,.5,64,0x536373)
    block("Slab",0,.5,0,side+2.6,1,side+2.6,stone)
    for y in (1,11):
        block("Deck",0,y+.3,0,side,.6,side,stone)
        for sign in (-1,1):
            for i in range(int(6*scale)+1):
                t = (side-1.4)*(i/(6*scale)-.5)
                b = 1.4 if i%6==0 or i==6*scale else .18
                block("Post",t,y+5.3,sign*(a-.7),b,9.4,b,steel)
                if i and i<6*scale:
                    block("Return",sign*(a-.7),y+5.3,t,b,9.4,b,steel)
            block("Glass",0,y+5.3,sign*(a-.7),side-1.4,9.4,.1,blue,.32)
            block("Glass",sign*(a-.7),y+5.3,0,.1,9.4,side-1.4,blue,.32)
    # Open roof. Identical 5-stud figure and furnishing on every upper deck.
    for x in (-.5,.5):
        block("Leg",x,12.6,0,.95,2,1,steel)
        block("Arm",3*x,14.6,0,.95,2,1,gold)
    block("Torso",0,14.6,0,2,2,1,gold)
    block("Head",0,16.1,0,1,1,1,stone)
    block("Bed", -a+4,12.35,-a+5,4,1.5,6,blue)
    block("Pillow",-a+4,13.3,-a+3,3,.4,1,stone)
    block("Desk",a-4,13.5,-a+3,4,.3,2,gold)
    for x in (a-5.8,a-2.2):
        block("Support",x,12.475,-a+3,.3,1.75,2,steel)
    block("Partition",0,15.1,-a+3.5,.3,7,4,stone)
    print(scale,side,round(a-12.5,2),round(28-a-1.3,2))
ET.indent(root)
ET.ElementTree(root).write(Path("studio/053a-scale.rbxlx"),encoding="utf-8")

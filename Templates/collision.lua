local collision = {}

function collision.CheckRect(a,b) -- Rectangle collision detection
    return math.abs((a.x+a.w/2) - (b.x+b.w/2)) < math.abs(a.w/2+b.w/2) and 
    math.abs((a.y+a.h/2) - (b.y+b.h/2)) < math.abs(a.h/2+b.h/2)
end

function collision.PointRect(mx,my,b) -- Mouse collision detection with rectangles
    return math.abs(mx - (b.x+b.w/2)) < b.w/2 and
    math.abs(my - (b.y+b.h/2)) < b.h/2
end

return collision
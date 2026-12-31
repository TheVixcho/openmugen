mod = { name = "Hit particles", version = "1.0" }

function on_hit(hit)
    if hit.guarded then
        particles{ x = hit.x, y = hit.y, count = 14, speed = 3, gravity = 0.05, size = 2, life = 14,
                   red = 90, green = 160, blue = 255 }
        return
    end
    local power = math.min(3, 1 + hit.damage / 60)
    particles{ x = hit.x, y = hit.y, count = math.floor(24 * power), speed = 3 * power, gravity = 0.2,
               size = 2, life = 26, red = 255, green = 140, blue = 30 }
    particles{ x = hit.x, y = hit.y, count = math.floor(8 * power), speed = 1.5, gravity = 0,
               size = 4, life = 12, red = 255, green = 240, blue = 150 }
end

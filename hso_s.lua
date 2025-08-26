-- By Hussein Ali
-- Discord @lll5l
addEvent("hsoAttachObjects", true)
addEvent("hsoDetachAllObjects", true)
addEvent("hsoReattachObjects", true)

local hsoRecentlyDetached = {}

addEventHandler("hsoAttachObjects", resourceRoot, function(referenceObject, offsets)
    if not referenceObject or not isElement(referenceObject) then return end
    local attachedCount = 0
    for _, data in ipairs(offsets) do
        local obj, offset = data.obj, data.offset
        if obj ~= referenceObject and isElement(obj) then
            if not hsoRecentlyDetached[obj] then
                attachElements(obj, referenceObject, offset.x, offset.y, offset.z, offset.rx, offset.ry, offset.rz)
                attachedCount = attachedCount + 1
            end
        end
    end
    triggerClientEvent(client, "hsoShowMessage", client, "attachedCount", nil, attachedCount)
end)

addEventHandler("hsoDetachAllObjects", resourceRoot, function(objectsToDetach)
    local detachedCount = 0

    for _, data in ipairs(objectsToDetach) do
        if isElement(data.element) and isElementAttached(data.element) then
            detachElements(data.element)
            hsoRecentlyDetached[data.element] = true
            detachedCount = detachedCount + 1
            setElementPosition(data.element, data.x, data.y, data.z)
            setElementRotation(data.element, data.rx, data.ry, data.rz)
        end
    end

    setTimer(function() hsoRecentlyDetached = {} end, 500, 1)

    if detachedCount > 0 then
        triggerClientEvent(client, "hsoShowMessage", client, "detachedCount", {r=0, g=255, b=0}, detachedCount)
    else
        triggerClientEvent(client, "hsoShowMessage", client, "nothingToDetach", {r=255, g=150, b=0})
    end
end)

addEventHandler("hsoReattachObjects", resourceRoot, function(newReference, offsets)
    if not newReference or not isElement(newReference) then return end
    for _, data in ipairs(offsets) do
        local obj = data.obj
        if isElement(obj) and obj ~= newReference then
            if not hsoRecentlyDetached[obj] then
                detachElements(obj)
                attachElements(obj, newReference, data.offset.x, data.offset.y, data.offset.z, data.offset.rx, data.offset.ry, data.offset.rz)
            end
        end
    end
end)
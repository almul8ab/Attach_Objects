-- By Hussein Ali
-- Discord @lll5l
local hsoIsEditorMode = false
local hsoSelectedObjects = {}
local hsoReferenceObject = nil
local hsoAttachedGroups = {}
local hsoEditorResource = getResourceFromName("editor_main")

local hsoTextSettings = {
    color = tocolor(255, 255, 255, 255),
    scale = 2,
    font = "default-bold"
}

local hsoTranslations = {
    toggleEditor = {
        ar = "• اكتب /editor لتفعيل أو تعطيل وضع التحرير",
        en = "• Type /editor to enable or disable editor mode.",
        ru = "• Введите /editor, чтобы включить или отключить режим редактора.",
        pt = "• Digite /editor para ativar ou desativar o modo editor.",
        tr = "• Düzenleyici modunu etkinleştirmek veya devre dışı bırakmak için /editor yazın.",
        es = "• Escribe /editor para activar o desactivar el modo editor."
    },
    selectObject = {
        ar = "• حدد أوبجكت في الـ Editor ثم اضغط (R) لإضافته لقائمة الربط",
        en = "• Select an object in the Editor then press (R) to add it to the attach list.",
        ru = "• Выберите объект в редакторе, затем нажмите (R), чтобы добавить его в список.",
        pt = "• Selecione um objeto no Editor e pressione (R) para adicioná-lo à lista.",
        tr = "• Düzenleyicide bir nesne seçin ve ardından ekleme listesine eklemek için (R) tuşuna basın.",
        es = "• Selecciona un objeto en el Editor y presiona (R) para añadirlo a la lista."
    },
    attachObjects = {
        ar = "• اضغط (J) لربط جميع الأوبجكتات في القائمة معًا",
        en = "• Press (J) to attach all objects in the list together.",
        ru = "• Нажмите (J), чтобы соединить все объекты в списке.",
        pt = "• Pressione (J) para anexar todos os objetos da lista.",
        tr = "• Listedeki tüm nesneleri birbirine bağlamak için (J) tuşuna basın.",
        es = "• Presiona (J) para adjuntar todos los objetos de la lista."
    },
    detachObjects = {
        ar = "• اضغط (U) لإلغاء ربط جميع المجموعات التي تم ربطها",
        en = "• Press (U) to detach all attached groups.",
        ru = "• Нажмите (U), чтобы отсоединить все группы.",
        pt = "• Pressione (U) para desanexar todos os grupos anexados.",
        tr = "• Tüm bağlı grupları ayırmak için (U) tuşuna basın.",
        es = "• Presiona (U) para desadjuntar todos los grupos."
    },
    clearList = {
        ar = "• اضغط (B) لمسح قائمة التحديد الحالية والبدء من جديد",
        en = "• Press (B) to clear the current selection list and start over.",
        ru = "• Нажмите (B), чтобы очистить текущий список выделения.",
        pt = "• Pressione (B) para limpar a lista de seleção atual.",
        tr = "• Mevcut seçim listesini temizlemek için (B) tuşuna basın.",
        es = "• Presiona (B) para limpiar la lista de selección actual."
    },
    editorMode = {
        ar = "وضع التحرير: %s",
        en = "Editor Mode: %s",
        ru = "Режим редактора: %s",
        pt = "Modo Editor: %s",
        tr = "Düzenleyici Modu: %s",
        es = "Modo Editor: %s"
    },
    enabled = {
        ar = "مفعل",
        en = "Enabled",
        ru = "Включен",
        pt = "Ativado",
        tr = "Etkin",
        es = "Activado"
    },
    disabled = {
        ar = "معطل",
        en = "Disabled",
        ru = "Отключен",
        pt = "Desativado",
        tr = "Devre Dışı",
        es = "Desactivado"
    },
    enableEditorFirst = {
        ar = "يجب تفعيل وضع التحرير أولاً عبر كتابة /editor",
        en = "You must enable editor mode first by typing /editor",
        ru = "Сначала необходимо включить режим редактора, введя /editor",
        pt = "Você deve ativar o modo editor primeiro digitando /editor",
        tr = "Önce /editor yazarak düzenleyici modunu etkinleştirmelisiniz",
        es = "Debes activar el modo editor primero escribiendo /editor"
    },
    objectAdded = {
        ar = "تم إضافة الأوبجكت المحدد إلى التحديد #%d",
        en = "Added the selected object from the editor to selection #%d",
        ru = "Добавлен выбранный объект из редактора в выделение #%d",
        pt = "Objeto selecionado do editor adicionado à seleção #%d",
        tr = "Düzenleyiciden seçilen nesne, #%d numaralı seçime eklendi",
        es = "Objeto seleccionado del editor añadido a la selección #%d"
    },
    isReference = {
        ar = "هذا الأوبجكت هو الأساسي",
        en = "This object is the primary reference.",
        ru = "Этот объект является основной точкой отсчета.",
        pt = "Este objeto é a referência primária.",
        tr = "Bu nesne birincil referanstır.",
        es = "Este objeto es la referencia principal."
    },
    alreadySelected = {
        ar = "هذا الأوبجكت محدد بالفعل",
        en = "This object is already selected!",
        ru = "Этот объект уже выбран!",
        pt = "Este objeto já está selecionado!",
        tr = "Bu nesne zaten seçili!",
        es = "¡Este objeto ya está seleccionado!"
    },
    noObjectSelected = {
        ar = "لم يتم تحديد أي أوبجكت في الـ Editor",
        en = "No object selected in the Editor!",
        ru = "В редакторе не выбран ни один объект!",
        pt = "Nenhum objeto selecionado no Editor!",
        tr = "Düzenleyicide nesne seçilmedi!",
        es = "¡No hay ningún objeto seleccionado en el Editor!"
    },
    selectionsCleared = {
        ar = "تم مسح جميع التحديدات",
        en = "All selections have been cleared!",
        ru = "Все выделения очищены!",
        pt = "Todas as seleções foram limpas!",
        tr = "Tüm seçimler temizlendi!",
        es = "¡Todas las selecciones han sido borradas!"
    },
    needTwoObjects = {
        ar = "يجب تحديد أوبجكتين على الأقل للربط",
        en = "You must select at least two objects to attach!",
        ru = "Для соединения необходимо выбрать как минимум два объекта!",
        pt = "Você deve selecionar pelo menos dois objetos para anexar!",
        tr = "Bağlamak için en az iki nesne seçmelisiniz!",
        es = "¡Debes seleccionar al menos dos objetos para adjuntar!"
    },
    noReferenceObject = {
        ar = "لم يتم تحديد أوبجكت مرجعي",
        en = "No reference object has been set!",
        ru = "Не задан объект-точка отсчета!",
        pt = "Nenhum objeto de referência foi definido!",
        tr = "Referans nesnesi ayarlanmadı!",
        es = "¡No se ha establecido ningún objeto de referencia!"
    },
    attachedCount = {
        ar = "تم ربط %d أوبجكت",
        en = "Attached %d objects!",
        ru = "Соединено %d объектов!",
        pt = "Anexado(s) %d objeto(s)!",
        tr = "%d nesne bağlandı!",
        es = "¡Adjuntado(s) %d objeto(s)!"
    },
    detachedCount = {
        ar = "تم إلغاء ربط %d أوبجكت",
        en = "Detached %d objects.",
        ru = "Отсоединено %d объектов.",
        pt = "Desanexado(s) %d objeto(s).",
        tr = "%d nesne ayrıldı.",
        es = "Desadjuntado(s) %d objeto(s)."
    },
    nothingToDetach = {
        ar = "لا توجد أوبجكتات مربوطة",
        en = "There are no attached objects to detach.",
        ru = "Нет присоединенных объектов для отсоединения.",
        pt = "Não há objetos anexados para desanexar.",
        tr = "Ayrılacak bağlı nesne yok.",
        es = "No hay objetos adjuntos para desadjuntar."
    }
}

local clientLanguage = getLocalization()["code"]
function _t(key, ...)
    if hsoTranslations[key] and hsoTranslations[key][clientLanguage] then
        return string.format(hsoTranslations[key][clientLanguage], ...)
    else
        return string.format(hsoTranslations[key]["en"] or key, ...)
    end
end

function hsoShowHelpMessages()
    outputChatBox(_t("toggleEditor"), 200, 220, 255)
    outputChatBox(_t("selectObject"), 200, 220, 255)
    outputChatBox(_t("attachObjects"), 100, 255, 100)
    outputChatBox(_t("detachObjects"), 255, 100, 100)
    outputChatBox(_t("clearList"), 255, 150, 50)
end
addEventHandler("onClientResourceStart", getResourceRootElement(getThisResource()), hsoShowHelpMessages)

addEvent("hsoShowMessage", true)
addEventHandler("hsoShowMessage", root, function(messageKey, color, ...)
    local r, g, b = 255, 255, 255
    if type(color) == "table" then
        r, g, b = color.r, color.g, color.b
    end
    outputChatBox(_t(messageKey, ...), r, g, b)
end)

local function hsoTableContains(tbl, element)
    for _, value in ipairs(tbl) do
        if value == element then return true end
    end
    return false
end

local function hsoTableDeepContains(tbl, element)
    for _, value in ipairs(tbl) do
        if value.obj == element then return true end
    end
    return false
end

local function hsoMatrixInvert(m)
    local mInverse, det = {}, m[1][1] * (m[2][2] * m[3][3] - m[2][3] * m[3][2]) - m[2][1] * (m[1][2] * m[3][3] - m[1][3] * m[3][2]) + m[3][1] * (m[1][2] * m[2][3] - m[1][3] * m[2][2])
    if det == 0 then return m end
    for i = 1, 4 do mInverse[i] = {} end
    local invDet = 1 / det
    mInverse[1][1], mInverse[2][1], mInverse[3][1] = (m[2][2] * m[3][3] - m[2][3] * m[3][2]) * invDet, (m[2][3] * m[3][1] - m[2][1] * m[3][3]) * invDet, (m[2][1] * m[3][2] - m[2][2] * m[3][1]) * invDet
    mInverse[1][2], mInverse[2][2], mInverse[3][2] = (m[1][3] * m[3][2] - m[1][2] * m[3][3]) * invDet, (m[1][1] * m[3][3] - m[1][3] * m[3][1]) * invDet, (m[1][2] * m[3][1] - m[1][1] * m[3][2]) * invDet
    mInverse[1][3], mInverse[2][3], mInverse[3][3] = (m[1][2] * m[2][3] - m[1][3] * m[2][2]) * invDet, (m[1][3] * m[2][1] - m[1][1] * m[2][3]) * invDet, (m[1][1] * m[2][2] - m[1][2] * m[2][1]) * invDet
    mInverse[4][1], mInverse[4][2], mInverse[4][3], mInverse[4][4] = -(m[4][1] * mInverse[1][1] + m[4][2] * mInverse[2][1] + m[4][3] * mInverse[3][1]), -(m[4][1] * mInverse[1][2] + m[4][2] * mInverse[2][2] + m[4][3] * mInverse[3][2]), -(m[4][1] * mInverse[1][3] + m[4][2] * mInverse[2][3] + m[4][3] * mInverse[3][3]), 1
    return mInverse
end

local function hsoCalculateRelativeOffset(reference, target)
    local m = getElementMatrix(reference)
    local mInverse = hsoMatrixInvert(m)
    local tx, ty, tz = getElementPosition(target)
    local x, y, z = tx - m[4][1], ty - m[4][2], tz - m[4][3]
    local localX = x * mInverse[1][1] + y * mInverse[2][1] + z * mInverse[3][1]
    local localY = x * mInverse[1][2] + y * mInverse[2][2] + z * mInverse[3][2]
    local localZ = x * mInverse[1][3] + y * mInverse[2][3] + z * mInverse[3][3]
    local refRX, refRY, refRZ = getElementRotation(reference)
    local targetRX, targetRY, targetRZ = getElementRotation(target)
    local relativeRX = (targetRX - refRX + 540) % 360 - 180
    local relativeRY = (targetRY - refRY + 540) % 360 - 180
    local relativeRZ = (targetRZ - refRZ + 540) % 360 - 180
    return { x = localX, y = localY, z = localZ, rx = relativeRX, ry = relativeRY, rz = relativeRZ }
end

function hsoToggleEditorMode()
    hsoIsEditorMode = not hsoIsEditorMode
    local status = hsoIsEditorMode and _t("enabled") or _t("disabled")
    outputChatBox(_t("editorMode", status))
end

function hsoGetEditorSelectedObject()
    if hsoEditorResource and getResourceState(hsoEditorResource) == "running" then
        local selected = exports["editor_main"]:getSelectedElement()
        if selected and isElement(selected) and getElementType(selected) == "object" then
            return selected
        end
    end
    return nil
end

function hsoAddEditorSelectedToSelection()
    if not hsoIsEditorMode then
        outputChatBox(_t("enableEditorFirst"), 255, 0, 0)
        return
    end
    local editorSelected = hsoGetEditorSelectedObject()
    if editorSelected then
        if not hsoTableContains(hsoSelectedObjects, editorSelected) then
            table.insert(hsoSelectedObjects, editorSelected)
            local index = #hsoSelectedObjects
            outputChatBox(_t("objectAdded", index))
            if #hsoSelectedObjects == 1 then
                hsoReferenceObject = editorSelected
                outputChatBox(_t("isReference"), 0, 200, 255)
            end
        else
            outputChatBox(_t("alreadySelected"), 255, 255, 0)
        end
    else
        outputChatBox(_t("noObjectSelected"), 255, 100, 0)
    end
end

function hsoClearSelections()
    hsoSelectedObjects = {}
    hsoReferenceObject = nil
    outputChatBox(_t("selectionsCleared"))
end

function hsoAttachSelectedObjects()
    if not hsoIsEditorMode then return end
    if #hsoSelectedObjects < 2 then
        outputChatBox(_t("needTwoObjects"), 255, 0, 0)
        return
    end
    if not hsoReferenceObject then
        outputChatBox(_t("noReferenceObject"), 255, 0, 0)
        return
    end

    local group = { reference = hsoReferenceObject, objects = {} }
    local offsets = {}
    for _, obj in ipairs(hsoSelectedObjects) do
        if obj ~= hsoReferenceObject and isElement(obj) then
            local offset = hsoCalculateRelativeOffset(hsoReferenceObject, obj)
            table.insert(offsets, { obj = obj, offset = offset })
            table.insert(group.objects, { obj = obj, offset = offset })
        end
    end
    table.insert(hsoAttachedGroups, group)
    triggerServerEvent("hsoAttachObjects", resourceRoot, hsoReferenceObject, offsets)
    hsoClearSelections()
end

function hsoDetachAllObjects()
    if not hsoIsEditorMode then
        outputChatBox(_t("enableEditorFirst"), 255, 0, 0)
        return
    end

    local objectsToDetach = {}
    for _, group in ipairs(hsoAttachedGroups) do
        if isElement(group.reference) then
            local refMatrix = getElementMatrix(group.reference)
            local refX, refY, refZ = refMatrix[4][1], refMatrix[4][2], refMatrix[4][3]
            local refRX, refRY, refRZ = getElementRotation(group.reference)
            table.insert(objectsToDetach, { element = group.reference, x = refX, y = refY, z = refZ, rx = refRX, ry = refRY, rz = refRZ })

            for _, data in ipairs(group.objects) do
                if isElement(data.obj) then
                    local offset = data.offset
                    local worldX = refMatrix[1][1] * offset.x + refMatrix[2][1] * offset.y + refMatrix[3][1] * offset.z + refX
                    local worldY = refMatrix[1][2] * offset.x + refMatrix[2][2] * offset.y + refMatrix[3][2] * offset.z + refY
                    local worldZ = refMatrix[1][3] * offset.x + refMatrix[2][3] * offset.y + refMatrix[3][3] * offset.z + refZ
                    local worldRX = (refRX + offset.rx + 360) % 360
                    local worldRY = (refRY + offset.ry + 360) % 360
                    local worldRZ = (refRZ + offset.rz + 360) % 360
                    table.insert(objectsToDetach, { element = data.obj, x = worldX, y = worldY, z = worldZ, rx = worldRX, ry = worldRY, rz = worldRZ })
                end
            end
        end
    end

    hsoAttachedGroups = {}
    triggerServerEvent("hsoDetachAllObjects", resourceRoot, objectsToDetach)
end

function hsoHandleObjectMove(movedElement)
    local movedElementGroup = nil
    local groupIndex = -1

    for i, group in ipairs(hsoAttachedGroups) do
        if group.reference == movedElement or hsoTableDeepContains(group.objects, movedElement) then
            movedElementGroup = group
            groupIndex = i
            break
        end
    end

    if not movedElementGroup then return end

    local newReference = movedElement
    local allGroupMembers = { movedElementGroup.reference }
    for _, data in ipairs(movedElementGroup.objects) do table.insert(allGroupMembers, data.obj) end

    local newOffsets = {}
    for _, member in ipairs(allGroupMembers) do
        if member ~= newReference then
            local offset = hsoCalculateRelativeOffset(newReference, member)
            table.insert(newOffsets, { obj = member, offset = offset })
        end
    end

    triggerServerEvent("hsoReattachObjects", resourceRoot, newReference, newOffsets)
    hsoAttachedGroups[groupIndex] = { reference = newReference, objects = newOffsets }
end

addEventHandler("onClientRender", root, function()
    if not hsoIsEditorMode or #hsoSelectedObjects == 0 then return end

    local cx, cy, cz = getCameraMatrix()

    for i, obj in ipairs(hsoSelectedObjects) do
        if isElement(obj) then
            local x, y, z = getElementPosition(obj)
            local distance = getDistanceBetweenPoints3D(cx, cy, cz, x, y, z)

            if distance < 70 then
                local radius = getElementRadius(obj)
                local textX, textY = getScreenFromWorldPosition(x, y, z + radius + 0.2)
                if textX and textY then
                    dxDrawText(tostring(i), textX, textY, textX, textY, hsoTextSettings.color, hsoTextSettings.scale, hsoTextSettings.font, "center", "center", false, false, false, true)
                end
            end
        end
    end
end)

addCommandHandler("editor", hsoToggleEditorMode)
bindKey("r", "down", hsoAddEditorSelectedToSelection)
bindKey("j", "down", hsoAttachSelectedObjects)
bindKey("b", "down", hsoClearSelections)
bindKey("u", "down", hsoDetachAllObjects)

addEventHandler("onClientElementDataChange", root, function(dataName)
    if not hsoIsEditorMode then return end
    if getElementType(source) == "object" and (dataName == "position" or dataName == "rotation") then
        hsoHandleObjectMove(source)
    end

end)

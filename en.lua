local Translations = {
    store = {
        barber = "صالون الحلاقة",
        surgeon = "جراح التجميل",
        clothing = "محل الملابس",
        outfitchanger = "تغيير الملابس"
    },

    outfits = {
        roomOutfits = "الأطقم الجاهزة",
        myOutfits = "ملابسي",
        character = "الملابس",
        accessoires = "الإكسسوارات"
    },

    menu = {
        hair = "الشعر",
        character = "الملابس",
        accessoires = "الإكسسوارات",
        features = "ملامح الوجه"
    },

    ui = {
        select = "اختيار",
        delete = "حذف",
        select_outfit = "اختيار الطقم",
        player_model = "موديل الشخصية",
        model = "الموديل",

        mother = "الأم",
        father = "الأب",
        texture = "الخامة",
        type = "النوع",
        item = "العنصر",

        skin_color = "لون البشرة",
        parent_mixer = "مزج الوالدين",
        shape_mix = "مزج الشكل",
        skin_mix = "مزج البشرة",

        arms = "الذراعين",
        undershirt = "التيشيرت الداخلي / الأحزمة",
        color = "اللون",
        jacket = "الجاكيت / التيشيرت",
        vests = "السترات الواقية",
        decals = "الشعارات / الرسومات",
        acessory = "إكسسوارات الرقبة",
        bags = "الحقائب",
        pants = "البنطلون",
        shoes = "الحذاء",

        eye_color = "لون العين",
        moles = "الشامات / النمش",
        opacity = "الشفافية",

        nose_width = "عرض الأنف",
        width = "العرض",
        nose_peak_height = "ارتفاع مقدمة الأنف",
        height = "الارتفاع",
        nose_peak_length = "طول مقدمة الأنف",
        length = "الطول",
        nose_bone_height = "ارتفاع عظمة الأنف",
        nose_peak_lowering = "انخفاض مقدمة الأنف",
        lowering = "الانخفاض",
        nose_bone_twist = "انحناء عظمة الأنف",
        twist = "الانحناء",

        eyebrow_height = "ارتفاع الحاجب",
        eyebrow_depth = "عمق الحاجب",
        depth = "العمق",

        cheeks_height = "ارتفاع الخدود",
        cheeks_width = "عرض الخدود",
        cheeks_depth = "عمق الخدود",

        eyes_opening = "اتساع العين",
        opening = "الاتساع",

        lips_thickness = "سُمك الشفاه",
        thickness = "السُمك",

        jaw_bone_width = "عرض الفك",
        jaw_bone_length = "طول الفك",

        chin_height = "ارتفاع الذقن",
        chin_width = "عرض الذقن",
        butt_chin = "تجويف الذقن",
        size = "الحجم",

        neck_thickness = "سُمك الرقبة",
        ageing = "علامات التقدم في العمر",

        hair = "الشعر",
        eyebrow = "الحواجب",
        facial_hair = "شعر الوجه / اللحية",
        lipstick = "أحمر الشفاه",
        blush = "أحمر الخدود",
        makeup = "المكياج",

        mask = "الأقنعة",
        hat = "القبعات",
        glasses = "النظارات",
        ear_accessories = "إكسسوارات الأذن",
        watch = "الساعات",
        bracelet = "الأساور",

        btn_confirm = "تأكيد",
        btn_cancel = "إلغاء",
        btn_saveOutfit = "حفظ الطقم",
        outfit_name = "اسم الطقم"
    },

    notify = {
        error_bracelet = "لا يمكنك إزالة سوار المراقبة من قدمك...",
        info_deleteOutfit = "تم حذف طقم %{outfit} بنجاح!"
    }
}

Lang = Lang or Locale:new({
    phrases = Translations,
    warnOnMissing = true
})
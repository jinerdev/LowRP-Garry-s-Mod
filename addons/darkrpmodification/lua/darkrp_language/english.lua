--[[-----------------------------------------------------------------------
English (example) language file
---------------------------------------------------------------------------

This is the english language file. The things on the left side of the equals sign are the things you should leave alone
The parts between the quotes are the parts you should translate. You can also copy this file and create a new language.

= Warning =
Sometimes when DarkRP is updated, new phrases are added.
If you don't translate these phrases to your language, it will use the English sentence.
To fix this, join your server, open your console and enter darkp_getphrases yourlanguage
For English the command would be:
    darkrp_getphrases "en"
because "en" is the language code for English.

You can copy the missing phrases to this file and translate them.

= Note =
Make sure the language code is right at the bottom of this file

= Using a language =
Make sure the convar gmod_language is set to your language code. You can do that in a server CFG file.
---------------------------------------------------------------------------]]

local my_language = {
    -- Admin things
    need_admin = "Вам нужны права администратора, чтобы %s",
    need_sadmin = "Вам нужны права суперадминистратора, чтобы %s",
    no_privilege = "У вас нет нужных прав для выполнения этого действия",
    no_jail_pos = "Точка тюрьмы не установлена",
    invalid_x = "Неверный %s! %s",

    -- F1 menu
    f1ChatCommandTitle = "Чат-команды",
    f1Search = "Поиск...",

    -- Money things:
    price = "Цена: %s%d",
    priceTag = "Цена: %s",
    reset_money = "%s сбросил деньги всех игроков!",
    has_given = "%s дал вам %s",
    you_gave = "Вы дали %s %s",
    npc_killpay = "%s за убийство NPC!",
    profit = "прибыль",
    loss = "убыток",
    Donate = "Пожертвовать",
    you_donated = "Вы пожертвовали %s игроку %s!",
    has_donated = "%s пожертвовал %s!",

    -- backwards compatibility
    deducted_x = "Списано %s%d",
    need_x = "Нужно %s%d",

    deducted_money = "Списано %s",
    need_money = "Нужно %s",

    payday_message = "Зарплата! Вы получили %s!",
    payday_unemployed = "Вы не получили зарплату, так как вы безработный!",
    payday_missed = "Зарплата пропущена! (Вы под арестом)",

    property_tax = "Налог на имущество! %s",
    property_tax_cant_afford = "Вы не смогли заплатить налоги! Ваше имущество было конфисковано!",
    taxday = "Налоговый день! Удержано %s%% от вашего дохода!",

    found_cheque = "Вы нашли чек на сумму %s%s, выписанный вам от %s.",
    cheque_details = "Этот чек выписан на имя %s.",
    cheque_torn = "Вы порвали чек.",
    cheque_pay = "Сумма: %s",
    signed = "Подпись: %s",

    found_cash = "Вы подобрали %s%d!", -- backwards compatibility
    found_money = "Вы подобрали %s!",

    owner_poor = "Владелец %s слишком беден, чтобы субсидировать эту продажу!",

    -- Police
    Wanted_text = "В розыске!",
    wanted = "Разыскивается полицией!\nПричина: %s",
    youre_arrested = "Вы были арестованы. Осталось времени: %d сек.!",
    youre_arrested_by = "Вы были арестованы игроком %s.",
    youre_unarrested_by = "Вы были освобождены игроком %s.",
    hes_arrested = "%s был арестован на %d сек.!",
    hes_unarrested = "%s был освобожден из тюрьмы!",
    warrant_ordered = "%s выдал ордер на обыск %s. Причина: %s",
    warrant_request = "%s запрашивает ордер на обыск %s\nПричина: %s",
    warrant_request2 = "Запрос на ордер отправлен мэру %s!",
    warrant_approved = "Ордер на обыск %s одобрен!\nПричина: %s\nВыдал: %s",
    warrant_approved2 = "Теперь вы можете обыскать его дом.",
    warrant_denied = "Мэр %s отклонил ваш запрос на ордер.",
    warrant_expired = "Срок действия ордера на обыск %s истек!",
    warrant_required = "Вам нужен ордер, чтобы открыть эту дверь.",
    warrant_required_unfreeze = "Вам нужен ордер, чтобы разморозить этот проп.",
    warrant_required_unweld = "Вам нужен ордер, чтобы разварить этот проп.",
    wanted_by_police = "%s разыскивается полицией!\nПричина: %s\nОбъявил: %s",
    wanted_by_police_print = "%s объявил %s в розыск, причина: %s",
    wanted_expired = "%s больше не разыскивается полицией.",
    wanted_revoked = "%s больше не разыскивается полицией.\nСнял розыск: %s",
    cant_arrest_other_cp = "Вы не можете арестовывать других сотрудников ГО!",
    must_be_wanted_for_arrest = "Игрок должен быть в розыске, чтобы его можно было арестовать.",
    cant_arrest_fadmin_jailed = "Вы не можете арестовать игрока, посаженного в тюрьму администратором.",
    cant_arrest_no_jail_pos = "Вы не можете арестовывать людей, так как не установлены точки тюрьмы!",
    cant_arrest_spawning_players = "Вы не можете арестовывать игроков, которые только возрождаются.",

    suspect_doesnt_exist = "Подозреваемый не существует.",
    actor_doesnt_exist = "Исполнитель не существует.",
    get_a_warrant = "получить ордер",
    remove_a_warrant = "отозвать ордер",
    make_someone_wanted = "объявить в розыск",
    remove_wanted_status = "снять розыск",
    already_a_warrant = "На этого подозреваемого уже выдан ордер на обыск.",
    not_warranted = "На этого человека нет ордера на обыск.",
    already_wanted = "Подозреваемый уже в розыске.",
    not_wanted = "Подозреваемый не в розыске.",
    need_to_be_cp = "Вы должны состоять в рядах полиции.",
    suspect_must_be_alive_to_do_x = "Подозреваемый должен быть жив, чтобы %s.",
    suspect_already_arrested = "Подозреваемый уже в тюрьме.",

    -- Players
    health = "Здоровье: %s",
    job = "Работа: %s",
    salary = "Зарплата: %s%s",
    wallet = "Кошелек: %s%s",
    weapon = "Оружие: %s",
    kills = "Убийств: %s",
    deaths = "Смертей: %s",
    rpname_changed = "%s сменил своё RP-имя на: %s",
    disconnected_player = "Отключившийся игрок",
    player = "игрок",

    -- Teams
    need_to_be_before = "Сначала вы должны быть %s, чтобы стать %s",
    need_to_make_vote = "Вам нужно провести голосование, чтобы стать %s!",
    team_limit_reached = "Невозможно стать %s, так как достигнут лимит",
    wants_to_be = "%s\nхочет стать\n%s",
    has_not_been_made_team = "%s не стал %s!",
    job_has_become = "%s стал %s!",

    -- Disasters
    meteor_approaching = "ВНИМАНИЕ: Приближается метеоритный дождь!",
    meteor_passing = "Метеоритный дождь проходит.",
    meteor_enabled = "Метеоритные дожди теперь включены.",
    meteor_disabled = "Метеоритные дожди теперь отключены.",
    earthquake_report = "Зафиксировано землетрясение магнитудой %sMw",
    earthtremor_report = "Зафиксированы подземные толчки магнитудой %sMw",

    -- Keys, vehicles and doors
    keys_allowed_to_coown = "Вам разрешено совладение этим\n(Нажмите Перезарядку с ключами или F2 для совладения)\n",
    keys_other_allowed = "Совладельцы:",
    keys_allow_ownership = "(Нажмите Перезарядку с ключами или F2, чтобы разрешить владение)",
    keys_disallow_ownership = "(Нажмите Перезарядку с ключами или F2, чтобы запретить владение)",
    keys_owned_by = "Владелец:",
    keys_unowned = "Свободно\n(Нажмите Перезарядку с ключами или F2, чтобы купить)",
    keys_everyone = "(Нажмите Перезарядку с ключами или F2, чтобы открыть доступ всем)",
    door_unown_arrested = "Вы не можете покупать или продавать имущество под арестом!",
    door_unownable = "Эту дверь нельзя купить или продать!",
    door_sold = "Вы продали это за %s",
    door_already_owned = "Эта дверь уже кому-то принадлежит!",
    door_cannot_afford = "Вы не можете позволить себе эту дверь!",
    door_hobo_unable = "Вы не можете купить дверь, будучи бродягой!",
    vehicle_cannot_afford = "Вы не можете позволить себе этот транспорт!",
    door_bought = "Вы купили эту дверь за %s%s",
    vehicle_bought = "Вы купили этот транспорт за %s%s",
    door_need_to_own = "Вы должны владеть этой дверью, чтобы %s",
    door_rem_owners_unownable = "Вы не можете удалять владельцев у двери, которой нельзя владеть!",
    door_add_owners_unownable = "Вы не можете добавлять владельцев к двери, которой нельзя владеть!",
    rp_addowner_already_owns_door = "%s уже владеет (или имеет право владеть) этой дверью!",
    add_owner = "Добавить владельца",
    remove_owner = "Удалить владельца",
    coown_x = "Совладеть %s",
    allow_ownership = "Разрешить владение",
    disallow_ownership = "Запретить владение",
    edit_door_group = "Изменить группу дверей",
    door_groups = "Группы дверей",
    door_group_doesnt_exist = "Группа дверей не существует!",
    door_group_set = "Группа дверей успешно установлена.",
    sold_x_doors_for_y = "Вы продали %d дв. за %s%d!", -- backwards compatibility
    sold_x_doors = "Вы продали %d дв. за %s!",
    no_doors_owned = "У вас нет купленных дверей!",

    -- Entities
    drugs = "наркотики",
    Drugs = "Наркотики",
    drug_lab = "Нарколаборатория",
    gun_lab = "Оружейная лаборатория",
    any_lab = "любая лаборатория",
    gun = "оружие",
    microwave = "Микроволновка",
    food = "еда",
    Food = "Еда",
    money_printer = "Денежный принтер",
    tip_jar = "Банка для чаевых",

    sign_this_letter = "Подписать это письмо",
    signed_yours = "С уважением,",

    money_printer_exploded = "Ваш денежный принтер взорвался!",
    money_printer_overheating = "Ваш денежный принтер перегревается!",

    contents = "Содержимое: ",
    amount = "Количество: ",

    picking_lock = "Взлом замка",

    cannot_pocket_x = "Вы не можете положить это в карман!",
    cannot_pocket_gravgunned = "Вы не можете положить это в карман: предмет удерживается грави-пушкой.",
    object_too_heavy = "Этот предмет слишком тяжелый.",
    pocket_full = "Ваш карман полон!",
    pocket_no_items = "В вашем кармане нет предметов.",
    drop_item = "Выбросить предмет",

    bonus_destroying_entity = "уничтожение этого нелегального объекта.",

    switched_burst = "Переключено на режим стрельбы очередями.",
    switched_fully_auto = "Переключено на автоматический режим стрельбы.",
    switched_semi_auto = "Переключено на полуавтоматический режим стрельбы.",

    keypad_checker_shoot_keypad = "Выстрелите в кейпад, чтобы увидеть, чем он управляет.",
    keypad_checker_shoot_entity = "Выстрелите в объект, чтобы увидеть подключенные к нему кейпады",
    keypad_checker_click_to_clear = "ПКМ для очистки.",
    keypad_checker_entering_right_pass = "Ввод верного пароля",
    keypad_checker_entering_wrong_pass = "Ввод неверного пароля",
    keypad_checker_after_right_pass = "после ввода верного пароля",
    keypad_checker_after_wrong_pass = "после ввода неверного пароля",
    keypad_checker_right_pass_entered = "Введен верный пароль",
    keypad_checker_wrong_pass_entered = "Введен неверный пароль",
    keypad_checker_controls_x_entities = "Этот кейпад управляет объектами (%d шт.)",
    keypad_checker_controlled_by_x_keypads = "Этот объект управляется кейпадами (%d шт.)",
    keypad_on = "ВКЛ",
    keypad_off = "ВЫКЛ",
    seconds = "сек.",

    persons_weapons = "Оружие игрока %s:",
    returned_persons_weapons = "Возвращено конфискованное оружие игрока %s.",
    no_weapons_confiscated = "У %s не было конфисковано оружие!",
    no_illegal_weapons = "У %s не было оружия.",
    confiscated_these_weapons = "Конфисковано следующее оружие:",
    checking_weapons = "Конфискация оружия",

    shipment_antispam_wait = "Пожалуйста, подождите перед созданием следующей коробки.",
    createshipment = "Создать коробку",
    splitshipment = "Разделить эту коробку",
    shipment_cannot_split = "Невозможно разделить эту коробку.",

    -- Talking
    hear_noone = "Никто не слышит ваш %s!",
    hear_everyone = "Все слышат вас!",
    hear_certain_persons = "Игроки, которые слышат ваш %s: ",

    whisper = "шепот",
    yell = "крик",
    broadcast = "[Трансляция!]",
    radio = "радио",
    request = "(ЗАПРОС!)",
    group = "(группа)",
    demote = "(УВОЛЬНЕНИЕ)",
    ooc = "OOC",
    radio_x = "Радио %d",

    talk = "разговор",
    speak = "речь",

    speak_in_ooc = "говорить в OOC",
    perform_your_action = "выполнить свое действие",
    talk_to_your_group = "говорить со своей группой",

    channel_set_to_x = "Канал установлен на %s!",
    channel = "канал",

    -- Notifies
    disabled = "%s было отключено! %s",
    gm_spawnvehicle = "создавать транспорт",
    gm_spawnsent = "создавать скриптовые объекты (SENTs)",
    gm_spawnnpc = "создавать NPC",
    see_settings = "Пожалуйста, проверьте настройки DarkRP.",
    limit = "Вы достигли лимита %s!",
    have_to_wait = "Вам нужно подождать еще %d сек. перед использованием %s!",
    must_be_looking_at = "Вы должны смотреть на %s!",
    incorrect_job = "У вас неподходящая работа для того, чтобы %s",
    unavailable = "Этот %s недоступен",
    unable = "Вы не можете %s. %s",
    cant_afford = "Вы не можете позволить себе %s",
    created_x = "%s создал %s",
    cleaned_up = "Ваши %s были удалены.",
    you_bought_x = "Вы купили %s за %s%d.", -- backwards compatibility
    you_bought = "Вы купили %s за %s.",
    you_got_yourself = "Вы взяли себе %s.",
    you_received_x = "Вы получили %s за %s.",

    created_first_jailpos = "Вы создали первую точку тюрьмы!",
    added_jailpos = "Вы добавили одну дополнительную точку тюрьмы!",
    reset_add_jailpos = "Вы удалили все точки тюрьмы и добавили новую здесь.",
    created_spawnpos = "Вы добавили точку возрождения для %s.",
    updated_spawnpos = "Вы удалили все точки возрождения для %s и добавили новую здесь.",
    remove_spawnpos = "Вы удалили все точки возрождения для %s.",
    do_not_own_ent = "Вы не владеете этим объектом!",
    cannot_drop_weapon = "Нельзя выбросить это оружие!",
    job_switch = "Обмен работами прошел успешно!",
    job_switch_question = "Поменяться работами с %s?",
    job_switch_requested = "Запрос на обмен работами отправлен.",
    switch_jobs = "поменяться работами",

    cooks_only = "Только для поваров.",

    -- Misc
    unknown = "Неизвестно",
    arguments = "аргументы",
    no_one = "никто",
    door = "дверь",
    vehicle = "транспорт",
    door_or_vehicle = "дверь/транспорт",
    driver = "Водитель: %s",
    name = "Имя: %s",
    locked = "Закрыто.",
    unlocked = "Открыто.",
    player_doesnt_exist = "Игрок не существует.",
    job_doesnt_exist = "Работа не существует!",
    must_be_alive_to_do_x = "Вы должны быть живы, чтобы %s.",
    banned_or_demoted = "Забанен/уволен",
    wait_with_that = "Подождите с этим.",
    could_not_find = "Не удалось найти %s",
    f3tovote = "Нажмите F3 для голосования",
    listen_up = "Внимание:", -- In rp_tell or rp_tellall
    nlr = "Правило Новой Жизни (NLR): Не мстите арестом или убийством.",
    reset_settings = "Вы сбросили все настройки!",
    must_be_x = "Вы должны быть %s, чтобы %s.",
    agenda = "повестка дня",
    agenda_updated = "Повестка дня была обновлена",
    job_set = "%s сменил свою работу на '%s'",
    demote_vote = "увольнение",
    demoted = "%s был уволен",
    demoted_not = "%s не был уволен",
    demote_vote_started = "%s начал голосование за увольнение %s",
    demote_vote_text = "Кандидат на увольнение:\n%s", -- '%s' is the reason here
    cant_demote_self = "Вы не можете уволить самого себя.",
    i_want_to_demote_you = "Я хочу уволить вас. Причина: %s",
    tried_to_avoid_demotion = "Вы пытались избежать увольнения. У вас ничего не вышло, и вы были уволены.", -- naughty boy!
    lockdown_started = "Мэр объявил комендантский час, пожалуйста, вернитесь по домам!",
    lockdown_ended = "Комендантский час окончен",
    gunlicense_requested = "%s запросил у %s лицензию на оружие",
    gunlicense_granted = "%s выдал %s лицензию на оружие",
    gunlicense_denied = "%s отказал %s в выдаче лицензии на оружие",
    gunlicense_question_text = "Выдать %s лицензию на оружие?",
    gunlicense_remove_vote_text = "%s начал голосование за лишение лицензии на оружие у %s",
    gunlicense_remove_vote_text2 = "Аннулировать лицензию на оружие:\n%s", -- Where %s is the reason
    gunlicense_removed = "Лицензия %s была аннулирована!",
    gunlicense_not_removed = "Лицензия %s не была аннулирована!",
    vote_specify_reason = "Вы должны указать причину!",
    vote_started = "Голосование создано",
    vote_alone = "Вы выиграли голосование, так как находитесь на сервере в одиночестве.",
    you_cannot_vote = "Вы не можете голосовать!",
    x_cancelled_vote = "%s отменил последнее голосование.",
    cant_cancel_vote = "Не удалось отменить последнее голосование, так как отменять нечего!",
    jail_punishment = "Наказание за выход с сервера! В тюрьме на: %d сек.",
    admin_only = "Только для администраторов!", -- When doing /addjailpos
    chief_or = "Шеф полиции или ",-- When doing /addjailpos
    frozen = "Заморожено.",
    recipient = "получатель",
    forbidden_name = "Запрещенное имя.",
    illegal_characters = "Недопустимые символы.",
    too_long = "Слишком длинное.",
    too_short = "Слишком короткое.",

    dead_in_jail = "Вы мертвы, пока не закончится ваш срок в тюрьме!",
    died_in_jail = "%s умер в тюрьме!",

    credits_for = "БЛАГОДАРНОСТИ ДЛЯ %s\n",
    credits_see_console = "Благодарности DarkRP выведены в консоль.",

    rp_getvehicles = "Доступный транспорт для кастомных машин:",

    data_not_loaded_one = "Ваши данные еще не загружены. Пожалуйста, подождите.",
    data_not_loaded_two = "Если проблема сохраняется, попробуйте перезайти или обратитесь к администратору.",

    cant_spawn_weapons = "Вы не можете создавать оружие.",
    drive_disabled = "Вождение пока отключено.",
    property_disabled = "Свойства объектов пока отключены.",

    not_allowed_to_purchase = "Вам не разрешено покупать этот предмет.",

    rp_teamban_hint = "rp_teamban [имя/ID игрока] [название/id профессии]. Используйте, чтобы запретить игроку брать определенную профессию.",
    rp_teamunban_hint = "rp_teamunban [имя/ID игрока] [название/id профессии]. Используйте, чтобы снять запрет на профессию.",
    x_teambanned_y_for_z = "%s запретил %s брать профессию %s на %s мин.",
    x_teamunbanned_y = "%s снял запрет для %s на профессию %s.",

    -- Backwards compatibility:
    you_set_x_salary_to_y = "Вы установили зарплату %s на %s%d.",
    x_set_your_salary_to_y = "%s установил вашу зарплату на %s%d.",
    you_set_x_money_to_y = "Вы установили баланс %s на %s%d.",
    x_set_your_money_to_y = "%s установил ваш баланс на %s%d.",

    you_set_x_salary = "Вы установили зарплату %s на %s.",
    x_set_your_salary = "%s установил вашу зарплату на %s.",
    you_set_x_money = "Вы установили баланс %s на %s.",
    x_set_your_money = "%s установил ваш баланс на %s.",
    you_set_x_name = "Вы изменили имя %s на %s",
    x_set_your_name = "%s изменил ваше имя на %s",

    someone_stole_steam_name = "Кто-то уже использует ваш ник Steam как своё RP-имя, поэтому мы добавили '1' в конец вашего имени.", -- Uh oh
    already_taken = "Уже занято.",

    job_doesnt_require_vote_currently = "Эта работа в данный момент не требует голосования!",

    x_made_you_a_y = "%s назначил вас %s!",

    cmd_cant_be_run_server_console = "Эту команду нельзя выполнить через консоль сервера.",

    -- The lottery
    lottery_started = "Началась лотерея! Участвовать за %s%d?", -- backwards compatibility
    lottery_has_started = "Началась лотерея! Участвовать за %s?",
    lottery_entered = "Вы купили лотерейный билет за %s",
    lottery_not_entered = "%s не стал участвовать в лотерее",
    lottery_noone_entered = "Никто не принял участие в лотерее",
    lottery_won = "%s победил в лотерее! Выигрыш составил %s",
    lottery = "лотерея",
    lottery_please_specify_an_entry_cost = "Пожалуйста, укажите стоимость участия (%s-%s)",
    too_few_players_for_lottery = "Слишком мало игроков для начала лотереи. Нужно как минимум %d чел.",
    lottery_ongoing = "Невозможно начать лотерею, так как одна уже проводится",

    -- Animations
    custom_animation = "Анимации!",
    bow = "Поклон",
    sexy_dance = "Сексуальный танец",
    follow_me = "За мной!",
    laugh = "Смех",
    lion_pose = "Поза льва",
    nonverbal_no = "Жест «Нет»",
    thumbs_up = "Палец вверх",
    wave = "Помахать рукой",
    dance = "Танец",

    -- Hungermod
    starving = "Голодание!",

    -- AFK
    afk_mode = "Режим AFK",
    unable_afk_spam_prevention = "Пожалуйста, подождите перед повторным переходом в AFK.",
    salary_frozen = "Ваша зарплата была заморожена.",
    salary_restored = "С возвращением, ваша зарплата теперь восстановлена.",
    no_auto_demote = "Вы не будете уволены автоматически.",
    youre_afk_demoted = "Вы были уволены за слишком долгое нахождение в AFK. В следующий раз используйте /afk.",
    hes_afk_demoted = "%s был уволен за слишком долгое нахождение в AFK.",
    afk_cmd_to_exit = "Напишите /afk, чтобы выйти из режима AFK.",
    player_now_afk = "%s ушел в AFK.",
    player_no_longer_afk = "%s вышел из AFK.",

    -- Hitmenu
    hit = "заказ",
    hitman = "Наемный убийца",
    current_hit = "Заказ: %s",
    cannot_request_hit = "Невозможно сделать заказ! %s",
    hitmenu_request = "Заказать",
    player_not_hitman = "Этот игрок не является наемным убийцей!",
    distance_too_big = "Слишком большое расстояние.",
    hitman_no_suicide = "Наемный убийца не станет убивать сам себя.",
    hitman_no_self_order = "Наемный убийца не может заказать сам себя.",
    hitman_already_has_hit = "У наемного убийцы уже есть активный заказ.",
    price_too_low = "Слишком низкая цена!",
    hit_target_recently_killed_by_hit = "Цель недавно уже была убита по заказу,",
    customer_recently_bought_hit = "Заказчик недавно уже запрашивал убийство.",
    accept_hit_question = "Принять заказ от %s\nна убийство %s за %s%d?", -- backwards compatibility
    accept_hit_request = "Принять заказ от %s\nна убийство %s за %s?",
    hit_requested = "Заказ отправлен!",
    hit_aborted = "Заказ прерван! %s",
    hit_accepted = "Заказ принят!",
    hit_declined = "Наемный убийца отклонил заказ!",
    hitman_left_server = "Наемный убийца покинул сервер!",
    customer_left_server = "Заказчик покинул сервер!",
    target_left_server = "Цель покинула сервер!",
    hit_price_set_to_x = "Цена за заказ установлена на %s%d.", -- backwards compatibility
    hit_price_set = "Цена за заказ установлена на %s.",
    hit_complete = "Заказ от %s выполнен!",
    hitman_died = "Наемный убийца погиб!",
    target_died = "Цель погибла!",
    hitman_arrested = "Наемный убийца был арестован!",
    hitman_changed_team = "Наемный убийца сменил профессию!",
    x_had_hit_ordered_by_y = "На %s был активный заказ от %s",
    place_a_hit = "сделать заказ!",
    hit_cancel = "отмена заказа!",
    hit_cancelled = "Заказ был отменен!",
    no_active_hit = "У вас нет активного заказа!",

    -- Vote Restrictions
    hobos_no_rights = "У бродяг нет права голоса!",
    gangsters_cant_vote_for_government = "Бандиты не могут голосовать по вопросам правительства!",
    government_cant_vote_for_gangsters = "Госслужащие не могут голосовать по вопросам бандитов!",

    -- VGUI and some more doors/vehicles
    vote = "Голосование",
    time = "Время: %d",
    yes = "Да",
    no = "Нет",
    ok = "ОК",
    cancel = "Отмена",
    add = "Добавить",
    remove = "Удалить",
    none = "Нет",

    x_options = "Опции %s",
    sell_x = "Продать %s",
    set_x_title = "Установить название %s",
    set_x_title_long = "Установить название для %s, на который вы смотрите.",
    jobs = "Профессии",
    buy_x = "Купить %s",

    -- F4menu
    ammo = "патроны",
    weapon_ = "оружие",
    no_extra_weapons = "У этой профессии нет дополнительного оружия.",
    become_job = "Выбрать профессию",
    create_vote_for_job = "Создать голосование",
    shipment = "коробка",
    Shipments = "Коробки с оружием",
    shipments = "коробки",
    F4guns = "Оружие",
    F4entities = "Разное",
    F4ammo = "Патроны",
    F4vehicles = "Транспорт",

    -- Tab 1
    give_money = "Передать деньги игроку, на которого вы смотрите",
    drop_money = "Выбросить деньги",
    change_name = "Изменить ваше RP-имя",
    go_to_sleep = "Лечь спать / проснуться",
    drop_weapon = "Выбросить текущее оружие",
    buy_health = "Купить здоровье (%s)",
    request_gunlicense = "Запросить лицензию на оружие",
    demote_player_menu = "Уволить игрока",

    searchwarrantbutton = "Объявить игрока в розыск",
    unwarrantbutton = "Снять розыск с игрока",
    noone_available = "Никого нет",
    request_warrant = "Запросить ордер на обыск игрока",
    make_wanted = "Объявить кого-то в розыск",
    make_unwanted = "Снять с кого-то розыск",
    set_jailpos = "Установить точку тюрьмы",
    add_jailpos = "Добавить точку тюрьмы",

    set_custom_job = "Установить свою профессию (нажмите Enter для активации)",

    set_agenda = "Установить повестку дня (нажмите Enter для активации)",

    initiate_lockdown = "Объявить комендантский час",
    stop_lockdown = "Отменить комендантский час",
    start_lottery = "Запустить лотерею",
    give_license_lookingat = "Выдать <lookingat> лицензию на оружие",

    laws_of_the_land = "ЗАКОНЫ ГОРОДА",
    law_added = "Закон добавлен.",
    law_removed = "Закон удален.",
    law_reset = "Законы сброшены.",
    law_too_short = "Закон слишком короткий.",
    laws_full = "Список законов полон.",
    default_law_change_denied = "Вам не разрешено изменять стандартные законы.",

    -- Second tab
    job_name = "Название: ",
    job_description = "Описание: ",
    job_weapons = "Оружие: ",

    -- Entities tab
    buy_a = "Купить %s: %s",

    -- Licenseweaponstab
    license_tab = [[Лицензионное оружие

    Отметьте оружие, которое люди должны иметь возможность получать БЕЗ лицензии!
    ]],
    license_tab_other_weapons = "Другое оружие:",
}

-- The language code is usually (but not always) a two-letter code. The default language is "en".
-- Other examples are "nl" (Dutch), "de" (German)
-- If you want to know what your language code is, open GMod, select a language at the bottom right
-- then enter gmod_language in console. It will show you the code.
-- Make sure language code is a valid entry for the convar gmod_language.
DarkRP.addLanguage("en", my_language)
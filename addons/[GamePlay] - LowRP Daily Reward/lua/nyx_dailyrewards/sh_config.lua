

NyxDailyRewards = NyxDailyRewards or {}

NyxDailyRewards.Config = {
    Database = {
        Table = "nyx_daily_rewards"
    },
    Reset = {
        UseUTC = false
    },
    Playtime = {
        HourRewardSeconds = 3600,
        SaveInterval = 60
    },
    Commands = {
        Open = "daily",
        TestNotify = "nyxrewardnotify"
    },
    Notify = {
        HourReady = "Награда за час игры доступна. Откройте меню командой /daily.",
        Claimed = "Награда получена!",
        AlreadyClaimed = "Вы уже получили эту награду сегодня.",
        NotReady = "Эта награда пока недоступна.",
        DarkRPRequired = "Для выдачи награды требуется DarkRP."
    },
    RewardGroups = {
        login = {
            title = "Награда за вход",
            subtitle = "Доступна один раз в день.",
            rewards = {
                { type = "money", min = 750, max = 1250, label = "Деньги" }
            }
        },
        hour = {
            title = "Награда за час игры",
            subtitle = "Сыграйте не менее часа за день.",
            rewards = {
                { type = "money", min = 1500, max = 2500, label = "Деньги" }
            }
        }
    },
    Ui = {
        HeaderLabel = "Jiner",
        ShowHeaderLabel = true,
        Title = "Ежедневные награды",
        Accent = Color(38, 255, 209)
    }
}

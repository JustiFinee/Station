-create-3rd-person =
    { $chance ->
        [1] Создаёт
        *[other] создают
    }

-cause-3rd-person =
    { $chance ->
        [1] Вызывает
        *[other] вызывают
    }

-satiate-3rd-person =
    { $chance ->
        [1] Утоляет
        *[other] утоляют
    }

reagent-effect-guidebook-create-entity-reaction-effect =
    { $chance ->
        [1] Создаёт
        *[other] создают
    } { $amount ->
        [1] {$entname}
        *[other] {$amount} {MAKEPLURAL($entname)}
    }

reagent-effect-guidebook-explosion-reaction-effect =
    { $chance ->
        [1] Вызывает
        *[other] вызывают
    } взрыв

reagent-effect-guidebook-emp-reaction-effect =
    { $chance ->
        [1] Вызывает
        *[other] вызывают
    } электромагнитный импульс

reagent-effect-guidebook-flash-reaction-effect =
    { $chance ->
        [1] Вызывает
        *[other] вызывают
    } ослепляющую вспышку

reagent-effect-guidebook-foam-area-reaction-effect =
    { $chance ->
        [1] Создаёт
        *[other] создают
    } большое количество пены

reagent-effect-guidebook-smoke-area-reaction-effect =
    { $chance ->
        [1] Создаёт
        *[other] создают
    } большое количество дыма

reagent-effect-guidebook-satiate-thirst =
    { $chance ->
        [1] Утоляет
        *[other] утоляют
    } { $relative ->
        [1] жажду в среднем объёме
        *[other] жажду со скоростью {NATURALFIXED($relative, 3)}x от средней
    }

reagent-effect-guidebook-satiate-hunger =
    { $chance ->
        [1] Утоляет
        *[other] утоляют
    } { $relative ->
        [1] голод в среднем объёме
        *[other] голод со скоростью {NATURALFIXED($relative, 3)}x от средней
    }

reagent-effect-guidebook-health-change =
    { $chance ->
        [1] { $healsordeals ->
                [heals] Лечит
                [deals] Наносит
                *[both] Изменяет здоровье на
             }
        *[other] { $healsordeals ->
                    [heals] лечат
                    [deals] наносят
                    *[both] изменяют здоровье на
                 }
    } { $changes }

reagent-effect-guidebook-even-health-change =
    { $chance ->
        [1] { $healsordeals ->
            [heals] Равномерно лечит
            [deals] Равномерно наносит
            *[both] Равномерно изменяет здоровье на
        }
        *[other] { $healsordeals ->
            [heals] равномерно лечат
            [deals] равномерно наносят
            *[both] равномерно изменяют здоровье на
        }
    } { $changes }


reagent-effect-guidebook-status-effect =
    { $type ->
        [add]   { $chance ->
                    [1] Вызывает
                    *[other] вызывают
                } «{LOC($key)}» минимум на {NATURALFIXED($time, 3)} {MANY("second", $time)} с накоплением
        *[set]  { $chance ->
                    [1] Вызывает
                    *[other] вызывают
                } «{LOC($key)}» минимум на {NATURALFIXED($time, 3)} {MANY("second", $time)} без накопления
        [remove]{ $chance ->
                    [1] Снимает
                    *[other] снимают
                } {NATURALFIXED($time, 3)} {MANY("second", $time)} эффекта «{LOC($key)}»
    }

reagent-effect-guidebook-activate-artifact =
    { $chance ->
        [1] Пытается
        *[other] пытаются
    } активировать артефакт

reagent-effect-guidebook-set-solution-temperature-effect =
    { $chance ->
        [1] Устанавливает
        *[other] устанавливают
    } температуру раствора ровно на {NATURALFIXED($temperature, 2)}K

reagent-effect-guidebook-adjust-solution-temperature-effect =
    { $chance ->
        [1] { $deltasign ->
                [1] Добавляет
                *[-1] Забирает
            }
        *[other]
            { $deltasign ->
                [1] добавляют
                *[-1] забирают
            }
    } тепло из раствора, пока оно не достигнет { $deltasign ->
                [1] не более {NATURALFIXED($maxtemp, 2)}K
                *[-1] не менее {NATURALFIXED($mintemp, 2)}K
            }

reagent-effect-guidebook-adjust-reagent-reagent =
    { $chance ->
        [1] { $deltasign ->
                [1] Добавляет
                *[-1] Убирает
            }
        *[other]
            { $deltasign ->
                [1] добавляют
                *[-1] убирают
            }
    } {NATURALFIXED($amount, 2)} ед. {$reagent} { $deltasign ->
        [1] в
        *[-1] из
    } раствор

reagent-effect-guidebook-adjust-reagent-group =
    { $chance ->
        [1] { $deltasign ->
                [1] Добавляет
                *[-1] Убирает
            }
        *[other]
            { $deltasign ->
                [1] добавляют
                *[-1] убирают
            }
    } {NATURALFIXED($amount, 2)} ед. реагентов из группы {$group} { $deltasign ->
            [1] в
            *[-1] из
        } раствор

reagent-effect-guidebook-adjust-temperature =
    { $chance ->
        [1] { $deltasign ->
                [1] Добавляет
                *[-1] Отводит
            }
        *[other]
            { $deltasign ->
                [1] добавляют
                *[-1] отводят
            }
    } {POWERJOULES($amount)} тепла { $deltasign ->
            [1] в тело носителя
            *[-1] из тела носителя
        }

reagent-effect-guidebook-chem-cause-disease =
    { $chance ->
        [1] Вызывает
        *[other] вызывают
    } болезнь { $disease }

reagent-effect-guidebook-chem-cause-random-disease =
    { $chance ->
        [1] Вызывает
        *[other] вызывают
    } болезни { $diseases }

reagent-effect-guidebook-jittering =
    { $chance ->
        [1] Вызывает
        *[other] вызывают
    } дрожь

reagent-effect-guidebook-chem-clean-bloodstream =
    { $chance ->
        [1] Очищает
        *[other] очищают
    } кровоток от других химикатов

reagent-effect-guidebook-cure-disease =
    { $chance ->
        [1] Излечивает
        *[other] излечивают
    } болезни

reagent-effect-guidebook-cure-eye-damage =
    { $chance ->
        [1] { $deltasign ->
                [1] Наносит
                *[-1] Лечит
            }
        *[other]
            { $deltasign ->
                [1] наносят
                *[-1] лечат
            }
    } урон глазам

reagent-effect-guidebook-chem-vomit =
    { $chance ->
        [1] Вызывает
        *[other] вызывают
    } рвоту

reagent-effect-guidebook-create-gas =
    { $chance ->
        [1] Создаёт
        *[other] создают
    } { $moles } { $moles ->
        [1] моль
        *[other] моль
    } { $gas }

reagent-effect-guidebook-drunk =
    { $chance ->
        [1] Вызывает
        *[other] вызывают
    } опьянение

reagent-effect-guidebook-electrocute =
    { $chance ->
        [1] Бьёт током
        *[other] бьют током
    } носителя в течение {NATURALFIXED($time, 3)} {MANY("second", $time)}

reagent-effect-guidebook-extinguish-reaction =
    { $chance ->
        [1] Тушит
        *[other] тушат
    } огонь

reagent-effect-guidebook-flammable-reaction =
    { $chance ->
        [1] Повышает
        *[other] повышают
    } горючесть

reagent-effect-guidebook-ignite =
    { $chance ->
        [1] Поджигает
        *[other] поджигают
    } носителя

reagent-effect-guidebook-make-sentient =
    { $chance ->
        [1] Наделяет
        *[other] наделяют
    } носителя разумом

reagent-effect-guidebook-make-polymorph =
    { $chance ->
        [1] Превращает
        *[other] превращают
    } носителя в существо { $entityname }

reagent-effect-guidebook-revert-polymorph =
    { $chance ->
        [1] Возвращает
        *[other] возвращают
    } носителя из облика { $entityname }

reagent-effect-guidebook-modify-bleed-amount =
    { $chance ->
        [1] { $deltasign ->
                [1] Вызывает
                *[-1] Снижает
            }
        *[other] { $deltasign ->
                    [1] вызывают
                    *[-1] снижают
                 }
    } кровотечение

reagent-effect-guidebook-modify-blood-level =
    { $chance ->
        [1] { $deltasign ->
                [1] Повышает
                *[-1] Снижает
            }
        *[other] { $deltasign ->
                    [1] повышают
                    *[-1] снижают
                 }
    } уровень крови

reagent-effect-guidebook-paralyze =
    { $chance ->
        [1] Парализует
        *[other] парализуют
    } носителя минимум на {NATURALFIXED($time, 3)} {MANY("second", $time)}

reagent-effect-guidebook-movespeed-modifier =
    { $chance ->
        [1] Изменяет
        *[other] изменяют
    } скорость передвижения на {NATURALFIXED($walkspeed, 3)}x минимум на {NATURALFIXED($time, 3)} {MANY("second", $time)}

reagent-effect-guidebook-reset-narcolepsy =
    { $chance ->
        [1] Временно сдерживает
        *[other] временно сдерживают
    } нарколепсию

reagent-effect-guidebook-wash-cream-pie-reaction =
    { $chance ->
        [1] Смывает
        *[other] смывают
    } кремовый пирог с лица

reagent-effect-guidebook-cure-zombie-infection =
    { $chance ->
        [1] Излечивает
        *[other] излечивают
    } текущую зомби-инфекцию

reagent-effect-guidebook-cause-zombie-infection =
    { $chance ->
        [1] Заражает
        *[other] заражают
    } зомби-инфекцией

reagent-effect-guidebook-innoculate-zombie-infection =
    { $chance ->
        [1] Излечивает
        *[other] излечивают
    } текущую зомби-инфекцию и даёт иммунитет к будущим заражениям

reagent-effect-guidebook-reduce-rotting =
    { $chance ->
        [1] Восстанавливает
        *[other] восстанавливают
    } {NATURALFIXED($time, 3)} {MANY("second", $time)} гниения

reagent-effect-guidebook-area-reaction =
    { $chance ->
        [1] Вызывает
        *[other] вызывают
    } дымовую или пенную реакцию на {NATURALFIXED($duration, 3)} {MANY("second", $duration)}

reagent-effect-guidebook-add-to-solution-reaction =
    { $chance ->
        [1] Заставляет
        *[other] заставляют
    } применённые к объекту химикаты попадать в его внутренний контейнер с раствором

reagent-effect-guidebook-plant-attribute =
    { $chance ->
        [1] Изменяет
        *[other] изменяют
    } {$attribute} на [color={$colorName}]{$amount}[/color]

reagent-effect-guidebook-plant-cryoxadone =
    { $chance ->
        [1] Омолаживает
        *[other] омолаживают
    } растение в зависимости от его возраста и времени роста

reagent-effect-guidebook-plant-phalanximine =
    { $chance ->
        [1] Восстанавливает
        *[other] восстанавливают
    } жизнеспособность растения, утраченную из-за мутации

reagent-effect-guidebook-plant-diethylamine =
    { $chance ->
        [1] Увеличивает
        *[other] увеличивают
    } срок жизни и/или базовое здоровье растения с шансом 10% для каждого

reagent-effect-guidebook-plant-robust-harvest =
    { $chance ->
        [1] Увеличивает
        *[other] увеличивают
    } силу растения на {$increase} вплоть до максимума {$limit}. Растение теряет семена при достижении силы {$seedlesstreshold}. Попытка поднять силу выше {$limit} может снизить урожайность с шансом 10%

reagent-effect-guidebook-plant-seeds-add =
    { $chance ->
        [1] Восстанавливает
        *[other] восстанавливают
    } семена растения

reagent-effect-guidebook-plant-seeds-remove =
    { $chance ->
        [1] Удаляет
        *[other] удаляют
    } семена растения

reagent-effect-guidebook-add-to-chemicals =
    { $chance ->
        [1] { $deltasign ->
                [1] Добавляет
                *[-1] Убирает
            }
        *[other]
            { $deltasign ->
                [1] добавляют
                *[-1] убирают
            }
    } {NATURALFIXED($amount, 2)} ед. {$reagent} { $deltasign ->
        [1] в
        *[-1] из
    } раствор
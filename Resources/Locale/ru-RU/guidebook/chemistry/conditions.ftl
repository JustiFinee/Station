reagent-effect-condition-guidebook-total-damage =
    { $max ->
        [2147483648] получено не менее {NATURALFIXED($min, 2)} ед. общего урона
        *[other] { $min ->
                    [0] получено не более {NATURALFIXED($max, 2)} ед. общего урона
                    *[other] получено от {NATURALFIXED($min, 2)} до {NATURALFIXED($max, 2)} ед. общего урона
                 }
    }

reagent-effect-condition-guidebook-total-hunger =
    { $max ->
        [2147483648] у цели не менее {NATURALFIXED($min, 2)} ед. общего голода
        *[other] { $min ->
                    [0] у цели не более {NATURALFIXED($max, 2)} ед. общего голода
                    *[other] у цели от {NATURALFIXED($min, 2)} до {NATURALFIXED($max, 2)} ед. общего голода
                 }
    }

reagent-effect-condition-guidebook-reagent-threshold =
    { $max ->
        [2147483648] в наличии не менее {NATURALFIXED($min, 2)} ед. {$reagent}
        *[other] { $min ->
                    [0] в наличии не более {NATURALFIXED($max, 2)} ед. {$reagent}
                    *[other] в наличии от {NATURALFIXED($min, 2)} до {NATURALFIXED($max, 2)} ед. {$reagent}
                 }
    }

reagent-effect-condition-guidebook-mob-state-condition =
    существо находится в состоянии: { $state }

reagent-effect-condition-guidebook-job-condition =
    должность цели — { $job }

reagent-effect-condition-guidebook-solution-temperature =
    температура раствора { $max ->
            [2147483648] не ниже {NATURALFIXED($min, 2)}K
            *[other] { $min ->
                        [0] не выше {NATURALFIXED($max, 2)}K
                        *[other] от {NATURALFIXED($min, 2)}K до {NATURALFIXED($max, 2)}K
                     }
    }

reagent-effect-condition-guidebook-body-temperature =
    температура тела { $max ->
            [2147483648] не ниже {NATURALFIXED($min, 2)}K
            *[other] { $min ->
                        [0] не выше {NATURALFIXED($max, 2)}K
                        *[other] от {NATURALFIXED($min, 2)}K до {NATURALFIXED($max, 2)}K
                     }
    }

reagent-effect-condition-guidebook-organ-type =
    метаболизирующий орган { $shouldhave ->
                                [true] является органом типа
                                *[false] не является органом типа
                           } {$name}

reagent-effect-condition-guidebook-has-tag =
    у цели { $invert ->
                 [true] отсутствует тег
                 *[false] есть тег
                } {$tag}

reagent-effect-condition-guidebook-blood-reagent-threshold =
    { $max ->
        [2147483648] в крови не менее {NATURALFIXED($min, 2)} ед. {$reagent}
        *[other] { $min ->
                    [0] в крови не более {NATURALFIXED($max, 2)} ед. {$reagent}
                    *[other] в крови от {NATURALFIXED($min, 2)} до {NATURALFIXED($max, 2)} ед. {$reagent}
                 }
    }

reagent-effect-condition-guidebook-this-reagent = этот реагент
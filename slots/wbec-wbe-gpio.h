#define __gpio_pin __arg1

#define SLOT_GPIO_PORT_ALIAS(x) &wbec_gpio
#define SLOT_GPIO_SPEC(x) SLOT_GPIO_PIN(x)

#define WBE_INPUT(name, pin, index) \
    __cat4(MOD, MOD_SLOT_NUM, _, name) {\
        io-gpios = <SLOT_GPIO(pin)>;\
        input;\
        sort-order = <__cat(MOD_SLOT_NUM, index)>;\
    }

#define WBE_OUTPUT_HIGH(name, pin, index) \
    __cat4(MOD, MOD_SLOT_NUM, _, name) {\
        io-gpios = <SLOT_GPIO(pin)>;\
        sort-order = <__cat(MOD_SLOT_NUM, index)>;\
    }

#ifdef FROM_SHELL
// Line offsets in the wbec-gpio chip, its base is known only at runtime
#define SLOT_FOR_PIN(x) local WBEC_GPIO_##x=SLOT_GPIO_PIN(x);
SLOT_FOR_PIN(TX)
SLOT_FOR_PIN(RX)
SLOT_FOR_PIN(RTS)
#undef SLOT_FOR_PIN
#endif

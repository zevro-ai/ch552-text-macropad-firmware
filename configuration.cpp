#include "configuration.h"
#include "src/userUsbHidKeyboardMouse/USBHIDKeyboardMouse.h"

const keyboard_configuration_t configurations[NUM_CONFIGURATION] = {
    {
        .button = {
            [BTN_1] = {
                .type = BUTTON_SEQUENCE,
                .function.sequence = {
                    .sequence = {'T', 'a', 'k'},
                    .length = 3,
                    .delay = 20
                }
            },
            [BTN_2] = {
                .type = BUTTON_SEQUENCE,
                .function.sequence = {
                    .sequence = {'N', 'i', 'e'},
                    .length = 3,
                    .delay = 20
                }
            },
            [BTN_3] = {
                .type = BUTTON_SEQUENCE,
                .function.sequence = {
                    .sequence = {'M', 'a', 'k', 'e', ' ', 'n', 'o', ' ', 'm', 'i', 's', 't', 'a', 'k', 'e', 's'},
                    .length = 16,
                    .delay = 20
                }
            },
            [ENC_CW] = {
                .type = BUTTON_FUNCTION,
                .function.functionPointer = keyboard_volume_up,
            },
            [ENC_CCW] = {
                .type = BUTTON_FUNCTION,
                .function.functionPointer = keyboard_volume_down,
            },
            [BTN_ENC] = {
                .type = BUTTON_FUNCTION,
                .function.functionPointer = keyboard_mute,
            },
        }
    },
};

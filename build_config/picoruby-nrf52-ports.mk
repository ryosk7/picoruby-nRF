# PicoRuby nRF52 port sources and include paths.
# Included by R2P2-nRF/Makefile and components/picoruby-nRF/Makefile.
# PICORUBY_DIR and SDK_ROOT must be defined before these variables are used.

# Defines for the sources compiled outside rake. Must match
# build_config/nrf52.rb: there PICORB_INT64 makes lib/picoruby/build.rb add
# MRBC_INT64, and a translation unit without it sees a 32-bit mrbc_int_t
# where libmruby.a has a 64-bit one. PICORB_PLATFORM_NRF52 selects the
# nRF52 arms of the shared headers, such as UART_UNIT_MAX.
PICORUBY_NRF52_CPPFLAGS = -DMRBC_INT64 -DPICORB_PLATFORM_NRF52

PICORUBY_NRF52_PORT_SRCS = \
	$(PICORUBY_DIR)/mrbgems/picoruby-gpio/ports/nrf52/gpio.c \
	$(PICORUBY_DIR)/mrbgems/picoruby-watchdog/ports/nrf52/watchdog.c \
	$(PICORUBY_DIR)/mrbgems/picoruby-env/ports/nrf52/env.c \
	$(PICORUBY_DIR)/mrbgems/picoruby-io-console/ports/nrf52/io-console.c \
	$(PICORUBY_DIR)/mrbgems/picoruby-littlefs/ports/nrf52/flash_hal.c \
	$(PICORUBY_DIR)/mrbgems/picoruby-irq/ports/nrf52/irq.c \
	$(PICORUBY_DIR)/mrbgems/picoruby-random/ports/nrf52/random.c \
	$(PICORUBY_DIR)/mrbgems/picoruby-adc/ports/nrf52/adc.c \
	$(PICORUBY_DIR)/mrbgems/picoruby-pwm/ports/nrf52/pwm.c \
	$(PICORUBY_DIR)/mrbgems/picoruby-i2c/ports/nrf52/i2c.c \
	$(PICORUBY_DIR)/mrbgems/picoruby-spi/ports/nrf52/spi.c \
	$(PICORUBY_DIR)/mrbgems/picoruby-uart/ports/nrf52/uart.c \
	$(PICORUBY_DIR)/mrbgems/picoruby-require/ports/nrf52/platform.c \
	$(PICORUBY_DIR)/mrbgems/picoruby-machine/ports/nrf52/machine.c \
	$(PICORUBY_DIR)/mrbgems/picoruby-machine/ports/common/machine.c

# The OpenThread port is the only translation unit in the tree that
# includes OpenThread's headers, which is why it is built here rather
# than by rake: this file is where the OpenThread include paths are known.
ifeq ($(NRF52_THREAD),1)
PICORUBY_NRF52_PORT_SRCS += \
	$(PICORUBY_DIR)/mrbgems/picoruby-openthread/ports/nrf52/openthread.c
endif

PICORUBY_NRF52_PORT_INCS = \
	$(PICORUBY_DIR)/mrbgems/picoruby-machine/include \
	$(PICORUBY_DIR)/mrbgems/mruby-compiler/include \
	$(PICORUBY_DIR)/build/prism/include \
	$(PICORUBY_DIR)/mrbgems/mruby-compiler/lib/prism/include \
	$(PICORUBY_DIR)/mrbgems/picoruby-random/include \
	$(PICORUBY_DIR)/mrbgems/picoruby-littlefs/include \
	$(PICORUBY_DIR)/mrbgems/picoruby-littlefs/lib/littlefs \
	$(SDK_ROOT)/components/libraries/fstorage

ifeq ($(NRF52_THREAD),1)
PICORUBY_NRF52_PORT_INCS += \
	$(PICORUBY_DIR)/mrbgems/picoruby-openthread/include \
	$(OPENTHREAD_INCS)
endif

# This Source Code Form is subject to the terms of the Mozilla Public
# License, v. 2.0. If a copy of the MPL was not distributed with this file,
# You can obtain one at http://mozilla.org/MPL/2.0/.

ifndef INCLUDED_RULES_MK
include $(topsrcdir)/config/rules.mk
endif

include $(MOZILLA_DIR)/config/recurse.mk

ifeq (.,$(DEPTH))
ifeq ($(CURRENT_TIER),libs)
# mail/app/libs requires toolkit/xre/libs for dist/bin/platform.ini.
mail/app/libs: toolkit/xre/libs
ifdef MOZ_CALENDAR
# calendar/lightning/libs requires toolkit/xre/libs for dist/bin/platform.ini
# and mail/app/libs for dist/bin/application.ini.
calendar/lightning/libs: toolkit/xre/libs mail/app/libs
endif
endif
endif

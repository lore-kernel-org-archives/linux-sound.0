Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.126
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798590110;
	b=ZQVvQjreGSTho7fO3t/Or/ygiY9HOmCrKCr9pf4laPEHvAUHKX4c6htUnGJjfxb4OIiQ
	 oU0vKvbxC19b4Rririp8wb/xgtCRgyudYt07InhtTgxXAOz8UfEapuXLqXMvLt2kHtMAV
	 3oM6ZKvFyRf6U7GVK9nZlo+4PKYJJYIbUr6+q/yjes1uKntShkrElAP1An7b9b0gHdWq2
	 1HJFDtPTrkIA7hPsVfG9gdk/Sg7EZqwNwbTxYK4Rqfh+8VP8Xx61L87d9LyPtb/hY/FkL
	 AAtgJm+gnH7GRl0pO5jRGFSsucI5Fv7MfgowZ3sLObXXT8mS5ysyWeXfe0ODe8qo8ww==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798590110;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=S1p0wWGsXYNoP780GQRE+RmnAYtaVjww+DkXBScmnN0=;
	b=N9S1ln+tJs/RZ2/dE8KVGm6dEUILoRl5ZSLYjBF3MB8im9GeYD4qUmtFu/RShIo6op+H
	 Nki5yiXQ01fHLYnlJIQJ0vQh2jSCCTbI6Y7LfaQZPwARROxTQhtXLxhkPHfyMjJ6deKZ7
	 UARKQHrd3KnSjCCS0n7A/UVQ9VuEyDR31cAiA+arimBc/EnPoQ9g2DOa+Z1IsMfQYDrPo
	 z1qTUKKM1sass/lDIlSNCUowil0btk9lYDrmYYeuMnNqNJUSM2HHBmYizFkLHMjB3T7vI
	 mHCXj+/Q2tzE8k7qmKaAWXiqvCniSb2IuK5Du5ntHvIBQ04MMCciRzBZyyVfJ+y6n/Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=iNgyE4k0;
	arc=none smtp.remote-ip=95.215.58.126
Received: from out-126.mta1.migadu.com (out-126.mta1.migadu.com [95.215.58.126])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 533CF606A31F
	for <linux-sound@vger.kernel.org>; Wed, 30 Dec 2026 00:21:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 533CF606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=iNgyE4k0
X-Envelope-To: linux-sound@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=UZncNlwgxKdeu+EQ5y+LiKY8JrpiC6u15m/IAke5lUs=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1798590106; v=1; x=1799194906;
 b=iNgyE4k02qpta9H6a8NX2ap08OZ2oqsp/37tkvwaZKXckkkVV0ZhnKFU8IjJQBS/HRvGBSas
 +vb5uvzbFLPD9aiSowv9qL9ldX169nw5ji/43olh5y9dEJVcT4liJyu1BOwpVgCzQpP8/nZAwo4
 0bOirXhVUKxsVDrz55VICt4s=
X-Envelope-To: linux-sound@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 058908eb0a56883b;
	Wed, 30 Dec 2026 00:21:46 +0000
X-Mizu-Trace-ID: 058908eb0a56883b
X-Migadu-Flow: FLOW_OUT
From: Marco Giunta <marco.giunta@linux.dev>
To: Mark Brown <broonie@kernel.org>
Cc: Liam Girdwood <lgirdwood@gmail.com>,
	Jaroslav Kysela <perex@perex.cz>,
	Takashi Iwai <tiwai@suse.com>,
	Tao Xiao <guanlan@awinic.com>,
	Qianhui Xu <xiaqinghuan@mail.ustc.edu.cn>,
	Marco Giunta <marco.giunta@linux.dev>,
	linux-sound@vger.kernel.org
Subject: [PATCH 0/5] ASoC: codecs: extract common Awinic base and firmware libraries
Date: Wed, 30 Dec 2026 01:21:28 +0100
Message-ID: <20261230002133.21595-1-marco.giunta@linux.dev>
X-Mailer: git-send-email 2.98.0
X-Mailing-List: linux-sound@vger.kernel.org
List-Id: <linux-sound.vger.kernel.org>
List-Post: <mailto:linux-sound@vger.kernel.org>
List-Help: <mailto:linux-sound+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sound+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sound+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sound+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Currently, almost all Awinic drivers depend on aw88395, whose present
status is that of a "meta-driver" of sorts. aw88395 is an outlier also
in that it's the only Awinic driver whose code is scattered across
multiple files (apart from aw88399, whose library is shared with the HDA
side-codec driver), and in that it's the only driver in sound/soc/codecs/
with its own, dedicated directory.
However, this dependency is arbitrary and not strictly necessary.
Indeed, all the aw88395 includes in the other Awinic drivers boil down to
just a handful of functions (two for DSP R/W, two for firmware
validation/parsing), the foundational struct aw_device and a few others,
as well as some constants.

This series reworks the Awinic codebase to extract two new shared
libraries, aw-amp-lib.c (following the cs-amp-lib.c precedent) and
aw-fw-lib.c (following tas2781-fmwlib.c and the original aw88395 split
between a base and a firmware library), finally bringing the aw88395
driver in line with the others.
The double-library design keeps the ACF validation and parsing, which
doesn't touch the hardware, separate from the device access code, while
abstracting either away from aw88395 in particular.

The series is as follows:

* Patch 1 is a preparatory commit that narrows the DSP mutex in
  aw88395's aw_dev_check_sram() to the direct DSP address register
  accesses, and converts the raw aw_dev_dsp_{read,write}_16bit() calls
  to the general aw_dev_dsp_{read,write}(). This serves a double
  purpose: on one hand, the DSP memory tests now clear the chip select
  state, like the equivalent checks in aw88166, aw88399 and the vendor
  driver aw883xx; on the other, it allows for the aw_dev_*16bit()
  functions to become truly private to the base common library, only
  keeping the general ones as exported.
* Patch 2 is another preparatory commit, which makes aw88461 look up its
  default Music profile through the profile name list built by the ACF
  library, as aw88395 already does, instead of interpreting the ACF header
  by itself. This allows the ACF format definitions to become private to
  the firmware library.
* Patch 3 introduces aw-amp-lib.{c,h} and its Kconfig symbol/GPL export
  namespace SND_SOC_AW_AMP_LIB; this library gets the
  aw_dev_dsp_{read,write}() functions (renamed to
  aw_amp_dsp_{read,write}()) and their dependencies, as well as the
  enums and structs that are shared across drivers (these get renamed
  in order to remove references to aw88395 in particular).
* Patch 4 does the same for the firmware parsing and validation functions,
  with aw-fw-lib.{c,h} and SND_SOC_AW_FW_LIB. This patch also removes all
  dependencies on aw88395 in the other drivers, and does some clean-up.
  Most notably, to improve clarity, the two functions exported from the fw
  library, aw88395_dev_load_acf_check() and aw88395_dev_cfg_load(), get
  renamed respectively to aw_fw_validate() and aw_fw_parse() (neither
  of them loads any firmware, as each driver internally does
  request_firmware() + memcpy()).
  Furthermore, this patch moves all firmware-private macros, enums, and
  structs to aw-fw-lib.c, so that aw-fw-lib.h only exposes the library's
  interface and the drivers no longer depend on the ACF format layout.
* Finally, patch 5 collects all the remaining aw88395-private code in
  a single aw88395.{c,h} pair, parallel to the other drivers, and removes
  the no longer needed SND_SOC_AW88395_LIB Kconfig symbol.

This series has been tested in the following ways:

* By compiling after each commit all Awinic drivers as .ko modules with
  W=1 on x86_64 (gcc) and arm64 (clang), and checking that the output was
  free of errors;
* By compiling the entire kernel with all patches applied and running it
  on a Lenovo Legion Pro 7 16AFR10H laptop (aw88399 + HDA), and testing
  that audio output worked as expected and that modinfo reported the
  expected metadata for the loaded modules.

Additionally, an LLM agent has been used to review the series after it was
written to catch some typos and bugs.

Still, it's possible I missed something. More generally, feedback on
this series (and in particular, if there's a better way to perform the
library extraction) is appreciated.
Once this mechanical refactoring is taken care of, I will move to
modernizing the internals of each Awinic driver, starting with a partial
rework of logging and with replacing the manual bitmask arithmetic with
more modern and readable macros, such as BIT(), GENMASK() and FIELD_*().

As a final comment: the usefulness of the aw-amp-lib.c library can extend
beyond the mechanical refactoring from this series. For example, several
Awinic drivers have functions that are almost identical apart from
a few hardcoded registers (and some of these even already have a generic
aw_*() name, not tied to the specific driver); a later series could target
code duplication and move these to a unified "archetype" implementation
in the base common library.
Likewise, a later series could introduce KUnit tests for the ACF binary
parsing logic in the separate firmware library - see e.g.
commit 161e0e2061bc ("ASoC: aw88395: Fix firmware bin header array
overflow").

Best regards,
Marco

Marco Giunta (5):
  ASoC: aw88395: use the generic DSP accessors in aw_dev_check_sram()
  ASoC: aw88461: look up the Music profile through the profile name list
  ASoC: codecs: extract common Awinic base library from aw88395
  ASoC: codecs: extract common Awinic firmware library from aw88395
  ASoC: codecs: flatten aw88395/ directory into unified aw88395 driver

 sound/soc/codecs/Kconfig                      |  38 +-
 sound/soc/codecs/Makefile                     |  19 +-
 sound/soc/codecs/aw-amp-lib.c                 | 192 ++++
 sound/soc/codecs/aw-amp-lib.h                 | 156 +++
 .../{aw88395/aw88395_lib.c => aw-fw-lib.c}    | 324 +++++--
 sound/soc/codecs/aw-fw-lib.h                  |  23 +
 sound/soc/codecs/aw87390.c                    |  16 +-
 sound/soc/codecs/aw88081.c                    |  15 +-
 sound/soc/codecs/aw88166.c                    |  35 +-
 sound/soc/codecs/aw88261.c                    |  16 +-
 .../{aw88395/aw88395_device.c => aw88395.c}   | 886 +++++++++++++-----
 .../{aw88395/aw88395_reg.h => aw88395.h}      | 158 +++-
 sound/soc/codecs/aw88395/aw88395.c            | 572 -----------
 sound/soc/codecs/aw88395/aw88395.h            |  58 --
 sound/soc/codecs/aw88395/aw88395_data_type.h  | 142 ---
 sound/soc/codecs/aw88395/aw88395_device.h     | 218 -----
 sound/soc/codecs/aw88395/aw88395_lib.h        |  92 --
 sound/soc/codecs/aw88399-lib.c                |  35 +-
 sound/soc/codecs/aw88399.c                    |  27 +-
 sound/soc/codecs/aw88461.c                    |  43 +-
 20 files changed, 1526 insertions(+), 1539 deletions(-)
 create mode 100644 sound/soc/codecs/aw-amp-lib.c
 create mode 100644 sound/soc/codecs/aw-amp-lib.h
 rename sound/soc/codecs/{aw88395/aw88395_lib.c => aw-fw-lib.c} (81%)
 create mode 100644 sound/soc/codecs/aw-fw-lib.h
 rename sound/soc/codecs/{aw88395/aw88395_device.c => aw88395.c} (65%)
 rename sound/soc/codecs/{aw88395/aw88395_reg.h => aw88395.h} (79%)
 delete mode 100644 sound/soc/codecs/aw88395/aw88395.c
 delete mode 100644 sound/soc/codecs/aw88395/aw88395.h
 delete mode 100644 sound/soc/codecs/aw88395/aw88395_data_type.h
 delete mode 100644 sound/soc/codecs/aw88395/aw88395_device.h
 delete mode 100644 sound/soc/codecs/aw88395/aw88395_lib.h


base-commit: d496a20e49f7b4fe3c376e9364d70e107600b9a4
-- 
2.98.0


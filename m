Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797429928;
	b=dRAsalMH0VzVflxPX12bA0nXF9mHy8nVBFwjE35Ty159O9ePWNgctBDT9kTHOL1QK47K
	 iFnw6AvNe2ODsIs2qH7gc72IBAJ5hylO53xEqnXmfg+ypDlsZLWeRvH+GD4MFzsbtGAy8
	 jcQiSJMfnqAdn1r1A9Or0QXmMwvR45mwEhRps/4mD2yl4fvw6YO4jDZPTby/xm6LPZarn
	 bpHsov7Uk+I0fpwhgBMoadz0Nji51REw5VdphtSJN6k1m5byB4Xeuo6r+xDxy8fNEQ/vo
	 8O3+a1Tl9VA1DSiLqHrHj0OwEqaBKbwlrXJOl0udsKw4AyWn8uo9PdM7cvzbNod2wbg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797429928;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=4t07oHHq3s1YPvDqpR+mjkHvpuT8+jdalnUoCDsVgEw=;
	b=Pp7l8OgV1rFpQL/uaDHUzq/cW1cMgtPx3z7biAZGifQ2OgWa6Y3zVQmAB5EW93exvyvA
	 OwZfcGGLuGo4j0ycqZsTNz9TXa30VJwZZodPKA6d2r70tjRtVPE7u373yXOZOyYo/RZAd
	 KIxSxG9dv/nUveNbHC2ukf/pm8ZaEk0bFAXJ7iJW9GR8WtKJSiWN5FOdL9Ce0Zpz/J/Ax
	 tCdA+ne8MmtYl2KX2vWJrUM5p54CmYVwRp8/omMEcXRZxOEV4doht/B3svDI5PL12JnP1
	 0JMihtfwmUsev8Nu918kVZZO8FutFSpkwfijsasyB8lT/O5Bij8AxzrcE/Fuj9zlJ5Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=v28nz9E0;
	arc=none smtp.remote-ip=209.85.210.49
Received: from mail-ot1-f49.google.com (mail-ot1-f49.google.com [209.85.210.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C8B72606A320
	for <linux-sound@vger.kernel.org>; Wed, 16 Dec 2026 14:05:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C8B72606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=v28nz9E0
Received: by mail-ot1-f49.google.com with SMTP id 46e09a7af769-86288992de5so36439a34.1
        for <linux-sound@vger.kernel.org>; Wed, 16 Dec 2026 06:05:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797429926; x=1798034726; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=4t07oHHq3s1YPvDqpR+mjkHvpuT8+jdalnUoCDsVgEw=;
        b=v28nz9E0V1b2uMxOu+TFVAaRFGj54IlIyaC1VuHVKpGuCaOP2g00HZF+SHf+WCeCz8
         musGGPpjcLismMqo+xdvXoXTbtLGEx1z0KTbQ8+WbyXKUgapjNT0vJsukH/dDb3G1Axt
         qmvRfwuHLZ2VyWfmlops10/8RgU3HzkT2qWhlccFMaAD0hbPWv/0r2Orj7cQztlE0Wq8
         aVz5iVLMioadYsFYzG82Nq7GFrPmRtPBTkhE7VYii5WwxJm/MIKI4gZPr/VX7yYVEd2M
         xaUCKK+/vjbqWvMaDqnl2tL0bHrSnWzZAtKwdcxcTksgzMe8EOHHvFdBXJ9J7A8HqZJX
         VrPQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797429926; x=1798034726;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4t07oHHq3s1YPvDqpR+mjkHvpuT8+jdalnUoCDsVgEw=;
        b=EWm7fKteZIeVXLIluskoVYhd0cTpOsEpMA2TCmbjVbA9LRNXCvRNCrjOYpst9neTV4
         g61JqKpMN5yhy8yh08M8Z7WsLbJcFN5Oq5EBUhGTRNz5sIXU5usxVcb6mCOWeJZEazR9
         0dyKZoyfDlhIOblRelC5b5CnPc2/HvLNB+FB3ud039Hee+WG3NhVOuN7Xl+WnBjiB3qE
         tbdCidnQq46wwjAJjeZT2lVix+HWf/4tHImzV43iGk7lEqdMX1FkMe4hzOmgDH+W2aw/
         /SwOfLA+ZMGCfOh580yk8zRQpoOS5eFBC84OQtGa9dGSUxCnxWIaiSATPqm6GOsOz8/F
         DeCg==
X-Forwarded-Encrypted: i=1; AL+hErHM+vRs+qi02SK2zYmy7rlG4UDUMg8USHxJMCOnpuMSPFYtR+a7XR0DGLMdkNU/4WhQDoIipQ//jqOFhw==@vger.kernel.org
X-Gm-Message-State: AB4q+uG2oRoNyYxk8oLc/ZrPQrJZ+2vw7ifPoRmrwYK6xGI3nY17i8qi
	fPiRX0XaIgUsP6ez57KK+bKTv/KpneNOqUPXctyFj++B75zwnvyTvfmcnJnhcVjt8wQ=
X-Gm-Gg: AZFdTZfd0NxQtH6XfM/wUfFXHLVo0IgdkpghifbQs1T1eY3hHC1MZ8kEV/WN8/+3Vyv
	GUEoMYUZl2DwE66WA7wRCIpP3AxX6fKTeoWoXk+TKHI5QY2VkhKAmdvYtBs6rWj8OcQkCcgk4BM
	Q3DLniHZBUcxh6GniKImXfaH1yH22T47R0sm0hEMwJgGXKz5vM5MvZdOJhYAb2mkTZAXZh0kq3b
	fpEBnaiRksfoLrzaAIr7ue7aawO3kqSOsmyZVJ7OyF+MwwxnsEP5bykHGOfgDj1kRFqgEVsqtro
	KBKmbQKp5KSPqVwBvgGhNqAcKA+dzXbebkvPiFdkrVrWF+7gagrl0T72GYYi6EhycKionPo+r6r
	VkQq4bG6pqP7XumG0OKxBq9tbACVl8XOkA+u5H+kjZvBY2/G6cX3jAoWjo9CDs2Ng2+zdmGyWfS
	5WXwtAUrufBhogKyRqDbVMH5jujGS7TGcDPu5a0qugAUX48/lwRlInLWOPM66323vZ9Qah8IwxH
	36CYpgHunTFgrmXbr52DEea/a92go93HC/UYIsGVSVJzK5pmAG1bP75NXMzorVFVW3JbFd1EeQc
	3FkVULto5RO2+09DMTVKLQ8wvD8b09DxIf4JmPBF0/IFrQ0UbBJFxM7TzkhvFp5c6gE=
X-Received: by 2002:a05:6830:90c:b0:863:43a6:244d with SMTP id 46e09a7af769-86627fe8428mr59042a34.5.1797429926294;
        Wed, 16 Dec 2026 06:05:26 -0800 (PST)
Received: from localhost.localdomain ([2600:1702:4ff0:baa0:5054:ff:fe3d:4ddb])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-86596142c8csm5593319a34.7.2026.12.16.06.05.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 06:05:25 -0800 (PST)
From: Will Porter <mrwillporter@gmail.com>
To: Takashi Iwai <tiwai@suse.com>,
	Jaroslav Kysela <perex@perex.cz>
Cc: Christian Ruppert <arc@gmx.li>,
	linux-sound@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Neil Andrews <neil@androos.io>,
	Nikita Tarasov <nik@tarasov.top>,
	Etienne Robert <etiennerobert33@gmail.com>
Subject: [PATCH v5 00/22] ALSA: usb-audio: Audient driver and iD14 MkI support
Date: Wed, 16 Dec 2026 08:04:47 -0600
Message-ID: <20261216140510.908450-1-mrwillporter@gmail.com>
X-Mailer: git-send-email 2.47.3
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

This series makes mixer_evo, the EVO4 driver, the shared driver for
Audient USB devices, and adds the Audient iD14 MkI (2708:0002) to it.

Changes since v4:
- Patch 22: remove the private lock that v4 added. The Audient get and
  put now take mixer->lock before the PM reference, as the generic
  feature unit controls do. A failed restore write ends the restore of
  that control only, as in restore_mixer_value(); v4 skipped all later
  Audient restore writes. A readable channel that was not written drops
  its cached value, and a write-only channel keeps it. This fixes the
  loss of a cached write-only value after a failed restore write, and
  the two lifetime bugs of the private lock, all found by sashiko-bot on
  v4. Christian reviewed this version in the v4 thread [1].
- Rebased on the current for-next, without conflicts. Patches 1 to
  21 have the same diffs as in v4.

Not changed, also raised by sashiko-bot on v4:
- Patch 21: the firmware ignores the Main L level of FU 12 but applies
  the Main R level, so "Monitor Mix Playback Volume" accepts 0 to 127
  for Main L/R but holds both at 0 dB. The write test of the ALSA
  mixer-test fails on these two channels. I kept the four-channel
  layout for compatibility with saved ALSA states. An error for Main
  levels below 0 dB would also reject the Cue values in such a state.
- Patch 10: channels 3 and 4 of the EVO4 "Mic Playback Switch" are
  placeholders. Christian will handle them in a follow-up.
- Patches 14 and 19: the race between the status interrupt and the
  value cache. Other USB mixer drivers have the same pattern, so it
  gets its own RFC.

Overview:
- Patches 1 to 4: Christian's four pending mixer_evo fixes
  (Patchwork series 1193966), with small changes agreed with him.
  They are not in for-next yet, so I carry them here.
- Patches 5 to 15: rename mixer_evo to mixer_audient and extend its
  control types. Patch 5 adds me as a second maintainer.
- Patches 16 to 19: add step sizes, enumerated controls and the
  iD14 MkI tables. The MkII keeps its generic controls.
- Patches 20 and 21: merge the get and put functions, and replace
  the generic FU 12 control of the iD14 MkI.
- Patch 22: restore the cached controls on resume.

Tests: Christian tested v3 on an EVO4 with 7.3.8, 7.4-rc5 and
sound/master. I tested patch 22 on an iD14 MkI with Linux 7.3.6:
- System suspend that keeps the card: the driver sends all 69 cached
  values, and no control value changes.
- Injected write failure: the restore of that control ends, the other
  controls are restored, and no control value changes.
- Runtime resume (usbhid unbound, so that the device can suspend)
  while one process reads all controls and another writes one of
  them, five cycles with and five without an injected write failure:
  no deadlock, and no get or put failed. The test did not cover a
  PCM open during the restore.
Patch 22 is not tested on an EVO4 yet. Each patch builds on its own
with clang, and with gcc and W=1, without warnings.

Tool use: I wrote the iD14 MkI patches and my changes to Christian's
patches with an LLM coding assistant (Claude). I read and reviewed
all of it, and I tested the series on the iD14 MkI.

v4: https://lore.kernel.org/r/20261213050334.4145299-1-mrwillporter@gmail.com
v3: https://lore.kernel.org/r/20261206164605.3509988-1-mrwillporter@gmail.com
v2: https://lore.kernel.org/r/20261130164428.2930348-1-mrwillporter@gmail.com
v1: https://lore.kernel.org/r/20261019230159.834954-1-mrwillporter@gmail.com
    (a separate driver for the iD14 MkI only)

[1] https://lore.kernel.org/r/ayGYjq47yb2rs4lu@khmer.arcnet

Christian Ruppert (16):
  ALSA: mixer_evo: Remove double end marker device list
  ALSA: mixer_evo: Fix endianness of boolean inversion
  ALSA: mixer_evo: Add tlv for mixer channels
  ALSA: mixer_evo: Add missing snd_usb_lock calls
  ALSA: rename mixer_evo to mixer_audient
  ALSA: mixer_audient: explicitly define full control names
  ALSA: mixer_audient: clarify USB control message definition
  ALSA: mixer_audient: Add length check to USB transfer
  ALSA: mixer_audient: make USB control transfer size configurable
  ALSA: mixer_audient: Allow arbitrary boolean control values
  ALSA: mixer_audient: Add integer range checks
  ALSA: mixer_audient: Add control initialization at probe
  ALSA: mixer_audient: Add readback-free parameter set
  ALSA: mixer_audient: add control value caching
  ALSA: mixer_audient: Create matrix programmatically
  ALSA: mixer_audient: Unify snd_audient_*_set/get functions for
    different types

Will Porter (6):
  ALSA: mixer_audient: Add a step size to integer controls
  ALSA: mixer_audient: Add enumerated controls
  ALSA: usb-audio: Give the Audient iD14 MkI its own mixer map
  ALSA: mixer_audient: Add Audient iD14 MkI controls
  ALSA: mixer_audient: Replace the Audient iD14 MkI FU 12 control
  ALSA: mixer_audient: Restore cached controls on resume

 MAINTAINERS               |    7 +-
 sound/usb/Makefile        |    2 +-
 sound/usb/mixer_audient.c | 1185 +++++++++++++++++++++++++++++++++++++
 sound/usb/mixer_audient.h |   13 +
 sound/usb/mixer_evo.c     |  505 ----------------
 sound/usb/mixer_evo.h     |   12 -
 sound/usb/mixer_maps.c    |   10 +-
 sound/usb/mixer_quirks.c  |    5 +-
 8 files changed, 1215 insertions(+), 524 deletions(-)
 create mode 100644 sound/usb/mixer_audient.c
 create mode 100644 sound/usb/mixer_audient.h
 delete mode 100644 sound/usb/mixer_evo.c
 delete mode 100644 sound/usb/mixer_evo.h


base-commit: 3498158bea39f59984938bc3a64f9012ab8e79de
-- 
2.47.3


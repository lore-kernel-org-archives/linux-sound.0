Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797138236;
	b=FcnVVxqXOe2ALsLhKkpykiVUtFtXbbra70maY8gkb3LdrZoKihgo9+3CCUQQmUQhpbow
	 fmrkBhdVkyDtfVR3t1cf0h/Y7P0cxCF9DqT9G1+7rvcR3S3JeEXM6+o9gq5yKB/uybd/C
	 c+ZLD2DL4V+jHrKcO9YLHcXTKR9kYMG1pSp+lAROy3s0/VmozNrvH4AnpknVW7hyWPekd
	 BGn5ICy+4wz6rSia1I2PaTx0Po0Jli/s4LpqzE2nvhuGgt7T2X84SONsqCf89k/h2VwVL
	 x0baj2VpIGldyXqQpQAmDxcqX9FZWMbgd52eo8kATcAJG2/bf3YseYDie40d9CggMzg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797138236;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=zRZwCKEARULniHn0cgLtaKVzAGqKsXKOeoWPoAS24eQ=;
	b=SnGuakkP3uC2jDm7K89dKGMwoCGpSbfFSk+EEu6wMuyKMX+FYg8ofgFSUuNfhDjqOE4c
	 aJakBrk4JGTRtg177wQtXusZwu8gM3R3ZXFXuFLoHb1WveXl0jPaK+7dfyfjvBTgynuEJ
	 2l+5Ln4BziPmTdRfpPRUom/rCME9N/Vn3Re9I9hHK4nwKHRgJlgnWo3PN9r5RmS4BHA8m
	 5cb3uicynzF/Aa8Zyde7IeHHJI5EidCoRLWZgaye6+ToJh8hsfKMN7FEv6lvu/nfh4kIl
	 BfqYsAzi8X/R9iypUNlSoxRtHR/2Z1PNNnvbazXPs7hL4kjfc2ZxiPkkFLguQZmSo6w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="Jqt/ynK4";
	arc=none smtp.remote-ip=209.85.210.53
Received: from mail-ot1-f53.google.com (mail-ot1-f53.google.com [209.85.210.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3D571606A327
	for <linux-sound@vger.kernel.org>; Sun, 13 Dec 2026 05:03:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3D571606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Jqt/ynK4
Received: by mail-ot1-f53.google.com with SMTP id 46e09a7af769-843cf077f10so3060480a34.1
        for <linux-sound@vger.kernel.org>; Sat, 12 Dec 2026 21:03:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797138234; x=1797743034; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=zRZwCKEARULniHn0cgLtaKVzAGqKsXKOeoWPoAS24eQ=;
        b=Jqt/ynK4Phz8VRkyC99+CREX0koxsKcAiFuR4dMx69MxZtf/yd5dqrBNtQK5RIf0Rv
         UA6BnqiNUi8z7abInfQNeVWalDiprOUJtvsMpBgiI2d6iF/GdglcDad0t1j9Xym2e4rk
         PjtoLF91Wwbj/iTRLjvzrQWbs5FXcpYhZwPtgt9yO5c+VO0lQ8GwIwrx+Hfz6FUsb0Mm
         xQqddJpHMGIfMF9DYkPhxevM76PictplzFQSC4so0KNJMKv9aAWOcJqvlYenj9n4GKoG
         1FyoWGlDK9Kqwm2qAGCRiPfbcPRuTBm9+9yQO8/kCuqXw9nWJZhac/+M6zK9M/lLIMKG
         3WXQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797138234; x=1797743034;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=zRZwCKEARULniHn0cgLtaKVzAGqKsXKOeoWPoAS24eQ=;
        b=khUX39yLc85WRk/c1FDZ2SMXNWDqAEJpIvKxzQOOHmy0wPexn92NZdGqfQsHTOfrUY
         xjlFm6XDEfQkQb8dAzBbD7a1x3Mh+aH6dlpW40ACKCfqFmTBAUyjy/tqzj1E5gMSHYyb
         Dx/CM+BvGRcCYLyubLAV9C6ML0W5FLOWYSYz7AagD/O5kfpQf607F+5FS7JBl5PMqnlW
         LmX4DZIZ6G0vake28r6aZXNLOAoZ5OBqryqfSxPRxW8S6vayR24mjeLVtjluGbOOcuHW
         QVMtFR4/m3jGyk1wVdMBbY/cUpfdoHwkq8NP4L/0OgTvZ8mMDdE+MAoWGNqEq/X4LOaV
         Ubeg==
X-Forwarded-Encrypted: i=1; AL+hErEoxXCJ8oKZHveieJkHSedFkTHfHQZNWwSAak2iBV2V45yJL1WwmaOI0M+rC6lS9kBgBRx/LKOIOtZrRQ==@vger.kernel.org
X-Gm-Message-State: APuU4Z+mvvYiuf4RoXK9r2Gw0ES18lWRwS4FZKMCVmKHSamMyJlKxma3
	tCK9KcMh09rSJDDh+R/N/69hlAhy284SayvHZV374+fVTzinhDAsbta8
X-Gm-Gg: AZFdTZds7vciEjSZLoiOhgmoKsPMuAMwEDsqZWSnTr1UBgnAKrDiSQO7W13WVEDqDU6
	aNMYtwwWlo69sEpekMJrQpNUg61HZJWwOY5zWyOvmdmmaYNvcm1pplTc3c8gnIOrTLZP+QWQqCT
	wfjOV3LrKQQsnpf75964iHbGGWtV96ILlYmg9aPMf0S3zpIxmc94wUshEYit+VQVECz2rqjc6Uj
	45bvlPcR76750ZJQcLkvQI+uD7PdPiYdtKpaM/GrBt1STgc2Wb4VzTeJkzh6851SVQyGuWuSD0M
	XU5ZOusq5hiy5qGCLeH0y1TI3rVeXc4w9jwE3fHYQzow6H5nRYDuKZsj0SvGAmVW652hx61O7v3
	1tVevE1NhyvxOpPZbRYCZz33aVSHdoyJe73UBR3BYaAXi2rBlVrMTlwf0IJDhEDOKygpaGuEBsz
	1AaKI55SrkdfKUo6bksNTK80hbEKJpMk5umhjn8YkBwXhDyRVgRJXF1aKAxwfGo7Bx5F23dqKhp
	TWPxk15kU2W9YgVW9zthxzJ6ppqQIy6MmmyJ7c5f0GsnKQD2WezYOmENcoFrG8KLm2LgQv/KvMN
	hUJmqY3E9E8ZqK+Yolbwc0Ld+/R3xlEC/Tj+Y0XLynry6w==
X-Received: by 2002:a05:6820:c91:b0:71a:fd4d:d61b with SMTP id 006d021491bc7-71c623a45f3mr2420267eaf.46.1797138234011;
        Sat, 12 Dec 2026 21:03:54 -0800 (PST)
Received: from localhost.localdomain ([2600:1702:4ff0:baa0:5054:ff:fe3d:4ddb])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-71c5daa0a88sm3766640eaf.3.2026.12.12.21.03.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 21:03:52 -0800 (PST)
From: Will Porter <mrwillporter@gmail.com>
To: Takashi Iwai <tiwai@suse.com>,
	Jaroslav Kysela <perex@perex.cz>
Cc: Christian Ruppert <arc@gmx.li>,
	linux-sound@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Neil Andrews <neil@androos.io>,
	Nikita Tarasov <nik@tarasov.top>,
	Etienne Robert <etiennerobert33@gmail.com>
Subject: [PATCH v4 00/22] ALSA: usb-audio: Audient driver and iD14 MkI support
Date: Sat, 12 Dec 2026 23:03:12 -0600
Message-ID: <20261213050334.4145299-1-mrwillporter@gmail.com>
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

Changes since v3 (sashiko-bot findings, agreed with Christian [1]):
- New patch 22: restore the cached controls on resume. This also
  brings back the FU 12 restore that patch 21 drops.
- Patch 16: correct a comment. This is the only source change in
  patches 1 to 21.
- Patches 3, 8, 14 and 19: clarify the commit messages.
- Patches 3 and 8: add Fixes tags.
- Patches 1 to 21: add Christian's Tested-by and Acked-by, which he
  gave for the whole of v3. Patch 22 is new, so it has neither.
- Rebased on sound for-next 443056e0eb0c.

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

Tests: Christian tested v3 on an EVO4 with 7.3.8, 7.4-rc5 and
sound/master. I tested this version on an iD14 MkI with Linux 7.3.6.
After a system suspend that keeps the card, the driver sends all 69
cached values and no control value changes. With an injected write
failure it stops after the failed write, as intended (tested before the
last rebase, which did not change mixer_audient.c). Patch 22 is not
tested on an EVO4 yet. Each patch builds on its own with clang, and with
gcc and W=1, without warnings.

To follow later: a fix for the race between the status interrupt and
the value cache (see patch 14). Other USB mixer drivers have the same
pattern, so it gets its own RFC.

Tool use: I wrote the iD14 MkI patches and my changes to Christian's
patches with an LLM coding assistant (Claude). I read and reviewed
all of it, and I tested the series on the iD14 MkI.

v3: https://lore.kernel.org/r/20261206164605.3509988-1-mrwillporter@gmail.com
v2: https://lore.kernel.org/r/20261130164428.2930348-1-mrwillporter@gmail.com
v1: https://lore.kernel.org/r/20261019230159.834954-1-mrwillporter@gmail.com
    (a separate driver for the iD14 MkI only)

[1] https://lore.kernel.org/r/20261208030042.3750404-1-mrwillporter@gmail.com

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
 sound/usb/mixer_audient.c | 1218 +++++++++++++++++++++++++++++++++++++
 sound/usb/mixer_audient.h |   13 +
 sound/usb/mixer_evo.c     |  505 ---------------
 sound/usb/mixer_evo.h     |   12 -
 sound/usb/mixer_maps.c    |   10 +-
 sound/usb/mixer_quirks.c  |    5 +-
 8 files changed, 1248 insertions(+), 524 deletions(-)
 create mode 100644 sound/usb/mixer_audient.c
 create mode 100644 sound/usb/mixer_audient.h
 delete mode 100644 sound/usb/mixer_evo.c
 delete mode 100644 sound/usb/mixer_evo.h


base-commit: 443056e0eb0c52be46f7a54fc0e436d6cbbde09a
-- 
2.47.3


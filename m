Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796575581;
	b=zjbp/u/fBESzrrOm7DYH7VY3Xk5m4jE/jpQ3ezowf7FgFI+jEgYkBaUvkn8vVZQsn3SB
	 sIXh1+UfzLZayUTD+t6rhll05vDXBUt3oJDBnrVXLdrlc+H8y/i/xmcpoJ6o3QWisaG6G
	 M2P4hdS70lQo+5eV1egIXyzxVszBs3Syb/9Yg84y0P0M25avaqDyWhAlsEPJon9BIsPMi
	 HqyidlF1HDw6t0ADKQsjDCYwYDuesKY8Mssiuez2QGg7UW9KMuM04GGaSITfqsiLgpXI/
	 96SZjsNHcF4oLDm5D1PY6ozzoOklq9lhfmpUzEx60XHIg+aw2ppY2zKfubjyPrLHHKA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796575581;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=auQMQiv1eoH8MWygQpNd/Kj8TPqSRDZ8Akgbc/M+w3A=;
	b=r0BNq+ZQrS7gj8OPHCiUIG8YYifjmnc55YtGsBAG2DaMC7egyvXx3owH/a3s6tasbCEr
	 t2oRrYRn8gxdg/hyK0e64f3T9WvxkyKtqTbDiHcAPlzaoalbDmUVx5IynGN6ePUjwZrqb
	 UB+eLO8kneqiLkUFRZI6tlSj6SqMIcnX+EwXi9CzSU7p1bMgFkJ5gN8MCAps1w2CpWAuU
	 Fp2kwxFQlKeTznIAse1bDyb3xmoXuyfW9Fh/TRA8gL4fkw2y+fvWBmXY7dbYMgL2aROnT
	 /OM4MO24Oh1/0UsTps158l2lHKdTeKAYtP67cozUxaLGlh6npyxVJSfUPsoB7RbCuPw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KFXUay9M;
	arc=none smtp.remote-ip=209.85.210.44
Received: from mail-ot1-f44.google.com (mail-ot1-f44.google.com [209.85.210.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 51589606A324
	for <linux-sound@vger.kernel.org>; Sun,  6 Dec 2026 16:46:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 51589606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KFXUay9M
Received: by mail-ot1-f44.google.com with SMTP id 46e09a7af769-844a8bf7e25so1457034a34.1
        for <linux-sound@vger.kernel.org>; Sun, 06 Dec 2026 08:46:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796575580; x=1797180380; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=auQMQiv1eoH8MWygQpNd/Kj8TPqSRDZ8Akgbc/M+w3A=;
        b=KFXUay9MvuRsWWlujuoWzrVnoGKHsnDTBysPOECpElK9FuebM+04FKtWxPhDf8d/L8
         DQ4+uPfDvQqOwjrYKFP8sUsgzXCe0QxCg4wU3EaqJRKe/iFxgBFZRatuA4bmHvyOJGAt
         DV3CFZumemY1kLCb8oiCWdLV3K/IqE2p3mwkEjAZ0Q/p4bHZZ9/ORlfu4SaFmRgaxbb6
         e8duYoZfIhEMyLmtvLn3CsRAZLjo0r3btPdAzMpgutmbaIdU141wpfZGwSiAGqwI7tbZ
         ZCk5K9h/nG/ke5CMIFZBUKSrHOtlxT4QGRTq/VFNr3hwzkDYMd0eUgbP6WbGagLfKM+M
         xe4Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796575580; x=1797180380;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=auQMQiv1eoH8MWygQpNd/Kj8TPqSRDZ8Akgbc/M+w3A=;
        b=KZHFQYSHq7bRojOY5I2RZ/3wFsrFtniVyaqxX2bAXL8PoXzcrPzzLypnj92wF3iQCB
         NriYt/Yc+sxmTExamMqQD1fMxcH/HOM7wzaobXmO8hpSVb0EbY200U+clpiNhcPg1dYC
         GdTQR/GyzWKs7v9MEJ6FbCYaR1q6+CMbAa9LhSWacteRRW1NBjvuIgQywtjrdsLByjn/
         hidpbciaFG4Nz9ol7zuEjXr7zsRtwYCH8kywN3dl6mY+1OprkAxJidzWEDG9Ibne9PcS
         FP34n70bL7EFQEdfGBs1O98n72HwyEdn4Dd/wGk1uD+rhnIsArkAKPS1au9mXVBt9ldu
         2l4w==
X-Forwarded-Encrypted: i=1; AL+hErHHX2YcM8fFeeH35ZsfrEl/VxS2X0Ros9GZbw2Z6vaEKA3XITkLmPVnsO5aflVlPvuuz0a0ewRjCVt9xw==@vger.kernel.org
X-Gm-Message-State: APuU4Z8Vr4/v5h/WcGrcGvidxx7Pt/dGO1TXbEpe511VhCwh+yQub+Mk
	xqxrpwxRkebMdZs0fiSFSbyE6vd9h0cS3z6a57K9sUjQPrzhhzKbDkf/
X-Gm-Gg: AZFdTZcKCdAVbfD9hdqv0o+mvOylVTREOxFSuPlzuyM0YZndFOh36ApmVO4gNx78QSn
	OlIxBuRYHtqtFznxWvOdwcQe3kgnMmQs+3R2xs/V8CTNkyjdwqEmfMUwMxEmWXRFbVE8wDKxSJy
	lK7dsD/flV7fK2ZK5w9me4Z2/GRnlOeXsYO+a8HtMRMsu6+VY67ag76v2W2Vh+umlOAIdAGjrs7
	E5yc1wQwgWHJVl7gCW9ZQz9LzhjVr1Y2z3aEY5iTPsONznkuEuoAwh950bnVEvc+D+2ixlm0i43
	nKOrEnYiLDqtoPPcUoFXL+chtHGZZBiWoGsfDA3lTjRoaAE54cJiy65d/Gvs6GWKSdUTCg4JHMO
	sFpRhKwFhvLO7IPDMu1LMSqwkQVoGk2KSH06JybjaKv68gWMCkGLpe0oJAxZ8nVvFU/JR5yo9ed
	ZF/ntQSaQL03IAL23ZxgGGpFTjfcfsrSLUxQmqJiPvgtrB13d0V0RM7OzjclxjQn2asuOSRnlg2
	E3Xg+G1hKV6xQ6SoSSm46+51xsj1EJt7HmjS/dbsJROgPYWp6IdPkaDaprqacAhQ6kw+hjxIads
	0/G1IO9lsUgOg7jsMMBQvasCCrjV9/jIALehxE4qpus7eg==
X-Received: by 2002:a05:6830:2641:b0:834:b015:ae9e with SMTP id 46e09a7af769-863f89bf58emr8165603a34.12.1796575580185;
        Sun, 06 Dec 2026 08:46:20 -0800 (PST)
Received: from localhost.localdomain ([2600:1702:4ff0:baa0:5054:ff:fe3d:4ddb])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-863f81fc6d4sm7949782a34.11.2026.12.06.08.46.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 08:46:19 -0800 (PST)
From: Will Porter <mrwillporter@gmail.com>
To: Takashi Iwai <tiwai@suse.com>,
	Jaroslav Kysela <perex@perex.cz>
Cc: Christian Ruppert <arc@gmx.li>,
	linux-sound@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Neil Andrews <neil@androos.io>,
	Nikita Tarasov <nik@tarasov.top>
Subject: [PATCH v3 00/21] ALSA: usb-audio: Audient driver and iD14 MkI support
Date: Sun,  6 Dec 2026 10:45:44 -0600
Message-ID: <20261206164605.3509988-1-mrwillporter@gmail.com>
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

- Patches 1 to 4 (Christian) are his four pending mixer_evo fixes
  (see "Base" below).
- Patches 5 to 15 (Christian) rename mixer_evo to mixer_audient and
  extend its control types. They add integer range checks, init at
  probe, write-only controls, a value cache in usb_mixer_elem_info
  and a matrix built from a name list. Patch 5 also renames the
  MAINTAINERS entry and adds me as a second maintainer.
- Patches 16 and 17 (Will) add a step size for integer controls and
  add enumerated controls.
- Patch 18 gives the iD14 MkI its own mixer map. The MkII keeps the
  shared one.
- Patch 19 adds the iD14 MkI tables: monitor section, routing, mixer
  matrix and the write-only controls.
- Patch 20 (Christian) merges the type-specific get and put into one
  get and one put.
- Patch 21 replaces the generic FU 12 control of the iD14 MkI. GET
  CUR on that unit returns a reply buffer that the device shares
  with other units, so the control is a new type with GET_BROKEN.

Changes since v2 (sashiko-bot findings, agreed with Christian in
the v2 thread):
- Patch 2: the commit message names the changed function,
  snd_ctl_evo_boolean_set(). Patches 2 and 4: add Fixes tags.
- Patch 20: the put conversion switch has a default case that
  returns -EINVAL. No current control type reaches it; gcc 15 with
  W=2 warned that val may be used uninitialized. Patch 21 adds its
  FU 12 case above the default.
- Rebased on the current sound for-next. No other changes.

v2 thread on these changes:
https://lore.kernel.org/r/20261130180828.2995520-1-mrwillporter@gmail.com

v2: https://lore.kernel.org/r/20261130164428.2930348-1-mrwillporter@gmail.com

v1 was a separate driver for the iD14 MkI only:
https://lore.kernel.org/r/20261019230159.834954-1-mrwillporter@gmail.com
Christian and I then agreed to share one driver, and worked it out
in RFC rounds on linux-sound. RFC V4:
https://lore.kernel.org/r/20261115214336.17917-1-arc@gmx.li

Patch 21 has my authorship and Christian's Co-developed-by and
Signed-off-by: most of its code is from his RFC V4 patch 19.

Tests: Christian tested v2 on 7.3.7 and 7.4-rc5. I tested this
version on an iD14 MkI, with the sound/usb directory of this series
built for Linux 7.2.15: every control reads and writes as expected,
and change events arrive as expected. Each patch builds on its own
with clang, and with gcc and W=1, without warnings.

Base: sound for-next b68ca538670e. Patches 1 to 4 are Christian's
four mixer_evo fixes (Patchwork series 1193966, "ALSA: mixer_evo:
minor fixes and tlv addition"), with the changes above. They are
not in for-next yet, so I carry them here and the series applies
on its own.

Not in this series (agreed with Christian, to follow later):
- FU 12 as a plain integer control, with a mask of the channels
  that the driver must not write.
- The EVO4 channels that are marked software-only are in fact
  read-only. The driver does not handle them as read-only yet.
- A variable 0 to 10 dB mic boost on the iD14 MkI. This series
  keeps it a switch, because the iD14 documentation describes a
  fixed +10 dB boost.

Tool use: I wrote the iD14 MkI patches and my changes to Christian's
patches with an LLM coding assistant (Claude). I read and reviewed
all of it, and I tested the series on the iD14 MkI. Earlier revisions
carried Assisted-by tags; I removed them after commit 1e035297ffda
("docs: remove Assisted-by references").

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

Will Porter (5):
  ALSA: mixer_audient: Add a step size to integer controls
  ALSA: mixer_audient: Add enumerated controls
  ALSA: usb-audio: Give the Audient iD14 MkI its own mixer map
  ALSA: mixer_audient: Add Audient iD14 MkI controls
  ALSA: mixer_audient: Replace the Audient iD14 MkI FU 12 control

 MAINTAINERS               |    7 +-
 sound/usb/Makefile        |    2 +-
 sound/usb/mixer_audient.c | 1124 +++++++++++++++++++++++++++++++++++++
 sound/usb/mixer_audient.h |   13 +
 sound/usb/mixer_evo.c     |  505 -----------------
 sound/usb/mixer_evo.h     |   12 -
 sound/usb/mixer_maps.c    |   10 +-
 sound/usb/mixer_quirks.c  |    5 +-
 8 files changed, 1154 insertions(+), 524 deletions(-)
 create mode 100644 sound/usb/mixer_audient.c
 create mode 100644 sound/usb/mixer_audient.h
 delete mode 100644 sound/usb/mixer_evo.c
 delete mode 100644 sound/usb/mixer_evo.h


base-commit: b68ca538670e6fc7c4cf0d58d20be98c7b449da2
-- 
2.47.3


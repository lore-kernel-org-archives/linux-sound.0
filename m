Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796908992;
	b=vlM8+R9YjLcqWTsw+5k/bn1azAiP6q8o0mmfhQu3Na53GsieuU7P/V1AxeI/envOe4Pi
	 EnTLTbUftbm6WMj1DzwYUfHlcK63qSL0R0/YEal3XO/EsxJF6Y0l97fdHb3KHdntiw/KF
	 t95vHH5niwL4vT2AFZJCVsG9mjUF7ZOOV7FfS+QxCBvz+dqmAJEoDA5vjmcI+evfMvG9N
	 yAPmuboptZuXE7pDTgAVvwcN2O4eb5QyONHwJBxYhO7AGElLu0k4KISQnoAtINp2M6HIr
	 g34G2FsxgKehpRQRMKQnXwmuqCwrMDZ21SK37s9RAAqtZVkmlZlJV/wS34+Ol/tzu9w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796908992;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=kOHfDJ9Gqt7MesGqtAXrcSSenVIHaSOAbohZ9FNaIj4=;
	b=z9sx0xVWaAZNDlN6qG+rWt2DYl6Pz/yvP3JSPDmVrMlGGZjDE0987TfsDzz5mVkZi802
	 ET3L+sieiJNyeomFZIyjsJ34u3jyKAQGhr8bvEyPB2Lxhq1aJZYRwhsZyxJ9D8M3qQQU1
	 9J2lTLXz7Nx5ZNaIYhZ2AV+4H0Ab1ecKdZjJflcB9ej8XrJNCcwxB9SHLuHWM90ZgFZC2
	 ND7A/ZhTfAuZPEX/t8+xp5jBod8SfyZKuq8cYhkCfVOGEoALU8woVOoJJErMewPEUZLSJ
	 IV6spLA4Ds+IyJulzEP162WSTUkF6RXkCrKNYRVoUhjPjmdbskYBfLVDyUHfHCj9wCw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Utk3LYf6;
	arc=none smtp.remote-ip=209.85.161.43
Received: from mail-oo1-f43.google.com (mail-oo1-f43.google.com [209.85.161.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 73F58606A31D
	for <linux-sound@vger.kernel.org>; Thu, 10 Dec 2026 13:23:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 73F58606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Utk3LYf6
Received: by mail-oo1-f43.google.com with SMTP id 006d021491bc7-71c180e6d00so1214324eaf.0
        for <linux-sound@vger.kernel.org>; Thu, 10 Dec 2026 05:23:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796908991; x=1797513791; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=kOHfDJ9Gqt7MesGqtAXrcSSenVIHaSOAbohZ9FNaIj4=;
        b=Utk3LYf6MqiFWcKQpTNgv+s7fOuwEBECaOpIZ/NyNXT8CQKby1+4+CiHnERry+LZx1
         pucb+t5s3xNntQVaeyzGejWfYYnM2k0ER3dwqf6hu7GOMz2M4v4PpiFB14RQH/Yzfup5
         n63j1z6d8NWo54d+b5MeiKLE3L3Ble/7Azjgfz0lLjpD7NLSIkPEU9kpG+5D/zqxUW9U
         8XW91MLzPTReUmmbnvsZ606E82vtfxmB609vPVlWJxmsvYZr2gXqhuqUGIcS/MeBEEyq
         tIbxvCzHU7BuOSQ3nILupdsg8lG8iq/WJECtBP2ZM4WHV1dAGps/bX/QfnocQbZbbjx2
         xKIw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796908991; x=1797513791;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=kOHfDJ9Gqt7MesGqtAXrcSSenVIHaSOAbohZ9FNaIj4=;
        b=reks6HpSwtgwIMxU9RCgbkO0/Grx5oaeceSPAyXiqcfggp6KWKHF+lmSWi1IHlvPPl
         n8Zu8K6c0jCENBUea6wrLLrt6gCJG2TtXU9x1MpT/6xobSTOxELi93HVAR7wZna2y3wG
         KIiAf4zpEmoMGVsIyCwMjBSOrLCWm8Ewq6qtYVfpsEOn2AHCPd8SQ2O5GaG2MNOdEXCG
         nSO6DPy1/Vp4NV7NOZG85SfgEr+Uh2kaSDkS6NxjFlPjt1Nrpvr3PFMzp06KXKvM38iV
         kwin89H/O0mUx5Ko6TOnxiH3WCaEmBgDJLq0m3Ihb23bYiei/Ms4Hskt4fWPW1qBGcej
         0Atg==
X-Forwarded-Encrypted: i=1; AL+hErEBBsMuFtcVnWVf8pOvii2hVZets1nJSWBOD2LvO1AnpNPQ/nILHJFeM3BdquKrBeHb7ooLh6aMNaj6Mw==@vger.kernel.org
X-Gm-Message-State: APuU4Z8y2u9YBTvuDedgowX6ynBcGRBVu6b3pGJVt7fEfwyuZrd5u0LR
	Tc+6Bid01BOzkiPRa8c1RjW7HxKSZRM8iYvnziGq3uk0/XziI8H1WrhqL8l7oo+R
X-Gm-Gg: AZFdTZefS8uKiJO1lat9d7rFCzu/P4sM+dPvT51XOEpIrHBCI04TsNL/y2TJAWvJSmf
	Oxg40dsqYdVFwMU4eU3JY/wUh5kKSHTCYgMs57sokbwWB/soJA1Ql7ulOZYs0xX7l3RifG4zYu2
	4jDv+iI/x8/pf+qpPZtLA5sAj4rHHkO3YkU+HIMuDtRlJiv3Zxh8VsZTqX+Nr5BfaiIoUdx3g4s
	ePGSUTLYYOMUs8Z3xtESF+AvUlpRqyLtAQHoGtIoFLPLBhdcwsXms7TB1jC3LHJr6lHu6cUmr70
	ms+bzFdlDAePNcMB7hAHBxU8Uirqh4OHZI/mz0eTK4QU39IXa9fRFXRaLFdaXihvGgMD4njCUHF
	+XWYKGgZ6zODvEmPPP5awQa9JKCJtHzC1l4DjoM0R7jCWP2DyCtYROax/xJ2vTsmCkoy0Kilvf/
	LNzIc5p4xNlhHt36EPCbXSYualj1KwjXq4p9oFZvJ45IhI4s9wjD5+piwYcvQQ1aExRWITax4m7
	/8xpzMNHMWmoAq/1ZVoFmb2hOgFfJUmLLHXWHmX2mB6O2leqGcFUxu37g2fo4njECanjnSW6X1f
	wtSHjQmkeO3DRZU2DRsj7cetEHVVLT+m9d75xQw3QBeb9sAFP3Tpe1X83OtgmRLmB+hH/oyyp7z
	OPTU=
X-Received: by 2002:a05:6820:828:b0:71a:facc:5a37 with SMTP id 006d021491bc7-71c29be3db3mr4939825eaf.63.1796908991468;
        Thu, 10 Dec 2026 05:23:11 -0800 (PST)
Received: from MichaelVanPro.localdomain ([66.217.228.142])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-71c2acdb6adsm5336627eaf.13.2026.12.10.05.23.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 05:23:11 -0800 (PST)
From: Michael Green <michaelgreen22890@gmail.com>
To: Takashi Iwai <tiwai@suse.de>
Cc: Jaroslav Kysela <perex@perex.cz>,
	linux-sound@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Michael Green <michaelgreen22890@gmail.com>
Subject: [PATCH] ALSA: hda/hdmi: Add force-connect quirk for HP EliteDesk 800 G6 DM
Date: Thu, 10 Dec 2026 07:23:05 -0600
Message-ID: <20261210132305.8391-1-michaelgreen22890@gmail.com>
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

The BIOS on the HP EliteDesk 800 G6 Desktop Mini (subsystem 103c:8710)
marks the Intel HDMI/DP codec pins as not connected. As a result no
HDMI audio PCM is created and the codec only logs
"HDMI: pin NID 0x6 not registered" when a monitor is attached.

Booting with snd_hda_codec_hdmi.enable_all_pins=1 makes HDMI audio work
on this machine, so add it to force_connect_list as was done for other
HP desktops (103c:870f, 103c:8711, ...).

Signed-off-by: Michael Green <michaelgreen22890@gmail.com>
---
 sound/hda/codecs/hdmi/hdmi.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/sound/hda/codecs/hdmi/hdmi.c b/sound/hda/codecs/hdmi/hdmi.c
index 355fd3e73..b9a832cde 100644
--- a/sound/hda/codecs/hdmi/hdmi.c
+++ b/sound/hda/codecs/hdmi/hdmi.c
@@ -1553,6 +1553,7 @@ static const struct snd_pci_quirk force_connect_list[] = {
 	SND_PCI_QUIRK(0x103c, 0x8595, "HP EliteDesk 800 G5 Mini", 1),
 	SND_PCI_QUIRK(0x103c, 0x83f3, "HP ProDesk 400", 1),
 	SND_PCI_QUIRK(0x103c, 0x870f, "HP", 1),
+	SND_PCI_QUIRK(0x103c, 0x8710, "HP EliteDesk 800 G6 DM", 1),
 	SND_PCI_QUIRK(0x103c, 0x871a, "HP", 1),
 	SND_PCI_QUIRK(0x103c, 0x8711, "HP", 1),
 	SND_PCI_QUIRK(0x103c, 0x8715, "HP", 1),
-- 
2.47.3


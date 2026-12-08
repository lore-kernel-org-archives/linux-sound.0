Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796772493;
	b=Uj2bCAMA+otfJUcqBmL4Mu/R7Xu43lsdUa7La3vSnBMZLfptQdElXzGr2z3DlBzBFniE
	 gNy7WLmhTHmAZfUL/U1i/ahQ+BGuQxbtGaYb7Qx8P72KU5PBtAaALj/wSZCvLDD63p7yv
	 x3y+lzHAYVUM1q7D+wwXp6h/lp7fBDQLkXUq81WST3zNJDV8joojaF24Ic/sPK8iPL0+X
	 libCzjQbMCZv5IXvudp/MoYetJiKFk11uDYA5d3JQfx+hZyIv4YhNXlSH7cyzozAmk77+
	 yXV4UMn4mzZjPm50/01YNcwEFvlbN5+vK9OQ+8ciUCVVSPGNQowfwwFpBK8R4AE7neQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796772493;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=OEmrUzc1oSltZk5Cl9/VF09ziOyCQX9WpIH6pCcRA+w=;
	b=A4snn1WacN4CaorfuL2gxI/j42xdLAj7Uc0ipnhRgsitFVAS3ozM/dkuPKGUZIW1QFzp
	 PeDjefUE7Tywnxs67cuRSi7F2WGGkcRUkE9D71N1IkKQ6XcBG3+48z4BtcmwU7pTvZUzS
	 JDmMyImLm57VHMSRSj1aG/omSLabcYV/lj5OQzfMv1aq/OmlPwOyQyCdHl2bLH6Hfzfxz
	 ZEs0YmOHwU+nNQsQDLYYO32Elfi5mQ7zPmg+ffnHhfLiQJETEYduAsYQrSC2RWJLsWXQV
	 Ct/UDHCyysVG3MI2voYPFA6dOGrLTlpZ5gpaN1y3M+/Tt6J+pRvvx3Ychgl4giolZ3A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RbEOpoGv;
	arc=none smtp.remote-ip=74.125.82.47
Received: from mail-dl1-f47.google.com (mail-dl1-f47.google.com [74.125.82.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C6732606A32F
	for <linux-sound@vger.kernel.org>; Tue,  8 Dec 2026 23:28:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C6732606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RbEOpoGv
Received: by mail-dl1-f47.google.com with SMTP id a92af1059eb24-1b5ade5e0c1so470830c88.1
        for <linux-sound@vger.kernel.org>; Tue, 08 Dec 2026 15:28:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796772492; x=1797377292; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=OEmrUzc1oSltZk5Cl9/VF09ziOyCQX9WpIH6pCcRA+w=;
        b=RbEOpoGv2SCHKOFJsZ/T95thFxEc3AfnZlGySRwRZV4DeQ154DrI7z97rzw+O5oFsc
         3cy7vIwSBOuNykalREom/HjuFXLtEuntJbjMrw+t+OGAcuk3r9HZq5ckdY9As3Yvvd3Y
         kHfOROU69Xgn8DeeEtrMUt8TJ1U/2bUsnlGONSMAjWe2+hwkwpi+ncCVeMX+KkzZK8Md
         /bcSTqwcCSZZvGbAe0qJp3D5eSM65ilKpjZ8mPNem9buBpzCPbayUijeFDESAdoZpZPD
         x11w+gYOYv8bZlp8g/9SeeJOR/HdbW4tpQBsdF9UWls+od9Er76VbPSnAJ963wHQULJK
         pDLg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796772492; x=1797377292;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=OEmrUzc1oSltZk5Cl9/VF09ziOyCQX9WpIH6pCcRA+w=;
        b=zvIf3IwxbiHkF2sKppdwQjfFwEwmUm5KRl/6VmJ8GNyTWarJuYn37FLeXEqlRfnpv9
         wO5O59aZAFLzjqUFxu0DD8pb8rWnver9UniYH2vOwctulZS64/dKUiOnkpZH07Q7OCql
         xeTf5Pp5pWIwg9y+AKjFpASBUtjT29IoOTq+X5DqhlNJs7eOKfkXxtTLpt68qZv80Ejv
         ZpS6Ng8ycMh14xXOCob/cYQspon0IkozcarP8yv24QKWK7LTjAmIaP+2bkzT2mlKoEf5
         B24A98v1WaWR+HIVmvQcCvxYnb9yx3Isr8d+qriQYLGuNgRtlSstzh3eWoHX67tT38gc
         J0Vg==
X-Forwarded-Encrypted: i=1; AL+hErGz5nAXV4KwCkezw+iW4DPPRily7mDahEUp8bfs1Rig2fUP2ayBg3VpZH3uB/nWMfGXBGRSRpwS1CHCjQ==@vger.kernel.org
X-Gm-Message-State: APuU4Z8FQnirEzPe8U3H1FeMnyCH8hFIuAEeQxoQEAfk/nGlebYEsO/N
	i0fqa+83IM/1RaK5saJvOk0dr+A26xYRd+6w2gp9KGR0ze4meg9SDj98
X-Gm-Gg: AZFdTZexo4yg6pVu9y57ajnZbUh79z6iDts05nUnOcRSYfFMEf0hUMTyVzH1nZbbIcA
	4m6I5xg7MPeRP+9JRm/lBXfbeRdtj0559r3fKboxzkOc+VeBGKBme2Bbs80H71/YYd8rDMg5wuT
	HyP3Hbff5gvOnQm8Zwrra2/vyZcCxi4uhQvtk6XryU607mM9+r+1jkd3tm9JQZLVhWx63JyCdO1
	L0fwlDnM0p4B1Uwk3eUVHa4vA3wi8VX8G0hnDkgKXHgAea5tVMu4w9or8TvBcxjiCoMaY6xgD78
	JKHM/oFBa1fxKZckUPDHfRE1KbIcfRsl9+VS2yTHjXmHP5ku0QKtw+52J1yxiQkVWi3FAP6P7cZ
	I3rrqkbAnYROiYVlRmRT61xQExNDf5rKOtHUDe5/67XHH++YcORwMILddunOlonWKIw5APwC2pr
	S+N+ah4GHvcYEWGMxg7dC0xL64CpGBsd5sOi1lk71mw1jF082Fy2cZMOmjJdog3EHYxwl9++qiG
	lVT/4+bB+BVUDRllmb9Wk1xszqMji3znx8X4VqplvoB75JZ+NlpFU/mrMX2K9tWDy6/nivU9JhT
	SgAm23dw1rb4gTmYVjn6O9DTm75wFT1eBE9Gt/Q/S/QgByJmlEVQSg==
X-Received: by 2002:a05:701b:2403:b0:1b5:49da:b969 with SMTP id a92af1059eb24-1b5fe8a0a41mr604032c88.36.1796772491553;
        Tue, 08 Dec 2026 15:28:11 -0800 (PST)
Received: from fedora ([103.169.241.122])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5fe6581e9sm1785156c88.4.2026.12.08.15.28.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 15:28:11 -0800 (PST)
From: Bharat Dev Burman <bharat.singh7924@gmail.com>
To: Takashi Iwai <tiwai@suse.de>,
	Zhang Heng <zhangheng@kylinos.cn>,
	Damien Dagorn <damien.dagorn29@gmail.com>,
	Kailang Yang <kailang@realtek.com>,
	Eric Naim <dnaim@cachyos.org>,
	Matej Sochan <matej.sochan@gmail.com>,
	Nguyen Thanh Nhat <nguyenthanhnhat397@gmail.com>
Cc: stable@vger.kernel.org,
	Bharat Dev Burman <bharat.singh7924@gmail.com>,
	Jaroslav Kysela <perex@perex.cz>,
	Takashi Iwai <tiwai@suse.com>,
	Denis Yakovlev <mfthesun@vivaldi.net>,
	linux-sound@vger.kernel.org
Subject: [PATCH v2] ALSA: hda/realtek: Enable mute LED on HP Pavilion Gaming 15 dk-2xxx
Date: Wed,  9 Dec 2026 04:56:41 +0530
Message-ID: <20261208232657.19592-2-bharat.singh7924@gmail.com>
X-Mailer: git-send-email 2.56.1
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

The mute LED on the HP Pavilion Gaming 15 dk-2xxx (PCI SSID 103c:88e5)
does not work out of the box.

Add a quirk entry to map this device to ALC245_FIXUP_HP_MUTE_LED_COEFBIT,
which was verified to control the mute LED properly by a laptop owner
via hda-verb testing.

Signed-off-by: Bharat Dev Burman <bharat.singh7924@gmail.com>
---
 sound/hda/codecs/realtek/alc269.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/sound/hda/codecs/realtek/alc269.c b/sound/hda/codecs/realtek/alc269.c
index 768dc5b4bff5..a8b718c969b5 100644
--- a/sound/hda/codecs/realtek/alc269.c
+++ b/sound/hda/codecs/realtek/alc269.c
@@ -8082,6 +8082,8 @@ static const struct hda_quirk alc269_fixup_tbl[] = {
 	SND_PCI_QUIRK(0x103c, 0x88d0, "HP Pavilion 15-eh1xxx (mainboard 88D0)", ALC287_FIXUP_HP_GPIO_LED),
 	SND_PCI_QUIRK(0x103c, 0x88d1, "HP Pavilion 15-eh1xxx (mainboard 88D1)", ALC245_FIXUP_HP_MUTE_LED_V1_COEFBIT),
 	SND_PCI_QUIRK(0x103c, 0x88dd, "HP Pavilion 15z-ec200", ALC285_FIXUP_HP_MUTE_LED),
+	SND_PCI_QUIRK(0x103c, 0x88e5, "HP Pavilion Gaming 15 dk-2xxx",
+		      ALC245_FIXUP_HP_MUTE_LED_COEFBIT),
 	SND_PCI_QUIRK(0x103c, 0x88eb, "HP Victus 16-e0xxx", ALC245_FIXUP_HP_MUTE_LED_V2_COEFBIT),
 	SND_PCI_QUIRK(0x103c, 0x88ed, "HP Victus 16-e0xxx (MB 88ED)",
 		      ALC245_FIXUP_HP_MUTE_LED_V2_COEFBIT),
-- 
2.56.1


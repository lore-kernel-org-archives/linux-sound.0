Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.229.136
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797102125;
	b=JbCjmGwVXxkwSQ84+xUIGyeBhLN1RTqfHsSyRZMNbFxP1d/2u+zoQQQ01M4lZd4LEgxp
	 kZAxyRt12PXjBuG+h6xUIcJO2tXBtONNIfmBWXStB09PN22kO43c6mymX62GbpB1/HJ5+
	 m7Bn7YPu5JzUBx15XDioF5/ci/WOAVwiD/iiXX5oHvRTSojXVAsH4bi376+VqLgTia19N
	 GU66z8HpBlzWg/xO8Rh9PgOSGv0D072e9mgy3ZA2fIHUMn7CAzJXsn/7YuIv8prduvRBH
	 BRc2N+H1nO74w70pIdxRC0UVWEqA420NORiUKWoR3ZvkOn+KvV/sQwzT3TuQ/yLcKGQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797102125;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=MUpXfMIiLju0HP4cD3PiSdHgydQJVpFlKEQx8PM0xdc=;
	b=RcC2CirFSInYTKdvzD1HNDZ7TTE7DG5BthSjrHFCEF+qxCXpDVT3AxGRfTzCBcHXXoK0
	 6e4Rd5tyZaI0skzdOgh34/36c8L8vF6osar5sAFB3cVGwnIKE2UR3s8loG0z0BTRQVo5v
	 NvEsR5KMhC0ZTsOxi4gjAEceFgvzbIu7bQRI1rucK5HG3UPBt85qTFbAt+D8416jDLcgL
	 S4xY6rpifLibXQEbQLZfpFWBCGl+72x1fts8OlS3do84ugXHAOnsIMKrdkXPM8QVHRAGN
	 LfvDjRWUlVcfqMEqajUvYveyTrKuMyHx+cq6YKXVQU9quYqNfHmlabZQsKH9MpbbJ+w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Q3RfST6D;
	arc=none smtp.remote-ip=74.125.229.136
Received: from mail-dl2-f8.google.com (mail-dl2-f8.google.com [74.125.229.136])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 99DC5606A31A
	for <linux-sound@vger.kernel.org>; Sat, 12 Dec 2026 19:02:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 99DC5606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Q3RfST6D
Received: by mail-dl2-f8.google.com with SMTP id a92af1059eb24-1b623183791so51662c88.0
        for <linux-sound@vger.kernel.org>; Sat, 12 Dec 2026 11:02:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797102123; x=1797706923; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=MUpXfMIiLju0HP4cD3PiSdHgydQJVpFlKEQx8PM0xdc=;
        b=Q3RfST6DjBGYdfuxBsW2qqOYPB2Bwaiu81x9qerHnYsE9Y/Mm5A4ODAXRoxthGkRrP
         ToL+CwPaaOdooaQzG5sZ5SKvQ7BQBUv2I0qRgjOatq53HWIm0Ji5j5oVzpHEru0NCS4i
         xSez9RpnD4BxxMjFgSjhFJsmwrI+zYq1jAERdqrmWe2xM2+OV2spq+5KwFh6Ry/W7dEd
         DMMTMsE9IDORneqbaScIPx5vyZn8mZ7A6uyoixMoHgNeknKkcCDjcotM1R7LWpuLhWvn
         zQa9gDp89mxwCVOH68MTY5ft93bOPh2padbDn3tNZYlZLdUKsBc1RVqOWdQo3xUIRcgM
         GS0g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797102123; x=1797706923;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=MUpXfMIiLju0HP4cD3PiSdHgydQJVpFlKEQx8PM0xdc=;
        b=VXAL+g8hRW6RBnNL+QRljc3YW/t72g9JjA3uR+LM+VQB175vdMnBLbhnSVrc5hWzGy
         x9jvtRlA+qHqQmdW1ZikMK6lMCqcU52ySpUseVI9tzuYQXll1zn2XdtlN6l9BiX7zHHB
         rH4mSkz5XNHIfxo/WUgHN/Vd3wkV+Glw+5GxBTk5QFnFBktkkdG0DuytF00v09ryBeh5
         uR1wY0ysnXXu+Jm3eJgeTpiy+vftMvORkBNr38d854fxAkXjJAAlEWrvyRA9AAfAgzev
         XA9rnUFgcbrkRsTGjPW3YgrrOhzUOq/BG4Sy3dOrvclJ4v0Ju8l9f+jRblSJPqPzDk7t
         zlWg==
X-Forwarded-Encrypted: i=1; AL+hErFEOWNJYow2SqDMqNHydXKgAlp8y2waSLU+kmXr5tnyZR3UI5A3LEZFcRRXse/2E/zO7FaVz7xK2DKxoQ==@vger.kernel.org
X-Gm-Message-State: APuU4Z879Fuf+WpSobIRQjYctyJcT9dFY0yn1mhLhMCHlWaQuEkoLlww
	BWhH++PNe8Bz+8L92Av73k5z4O3rWrsQ79USmDt36K5ZMA7ptqr4VnxE
X-Gm-Gg: AZFdTZcU9RIuOmWiqFhFeL7RgwmeoABTFn+OfEHsRGVtoF9uvKaaKGGzlFh7JGH67Rg
	lE5gvzw3Op8XqwcP0O+4nzfUdu1yANe8RPQLfFcF50/J1GPM96kz4JqIe9ToT6We1V/r3RijDkw
	9B2BIXGy9+KRg3I38tPfRgZIE9O2/+KCbikStCN5Uinnodu7nNDjwratPmWz2Q/Iq21ZWqcm4OJ
	gK96ipJaaiS4QulxghGQjzYJeq+3JLduwuPfiMb8DEZ7S2SMw2oB/PS5LmJUWWAEhGZLZANP3TA
	BYD5LOV0OL689SR83qxcuRsoT5WJs7QkdzXAUoGM4/inkixGSs/ELosI4CaQNcyPLeUq3Hgm9jn
	3rX4oUY3daCa0Yj5eVEUp/74JembRW3nKASGzYpIc1NuWxARhIyBavdQZ2xqT/rjARdLVXwe/dD
	kvhiDWlt8IEhBapZF/ZZWsK0Y91PHZA10SyvL/ISXS72XNXcTAhaqpBAHmmPW/IMLcGBWU6RC01
	8pQqXSqLRREZcnBZmrsYvQS/ifGhLYN/pNLsyDiHO6sE3xllYjCcyezVFfC5stpXxJPMhyfN5Ml
	+1H0EsHf+1faYrhEPbDFbk8uqrpqBaEA+tw8IiRLmWukbN5UqnOf
X-Received: by 2002:a05:701a:cc8c:20b0:1b5:1a41:f3b6 with SMTP id a92af1059eb24-1b6250e493fmr933805c88.4.1797102123452;
        Sat, 12 Dec 2026 11:02:03 -0800 (PST)
Received: from linux-x0rzavi ([2407:cb00:200:a800:ccd5:d0d1:aa32:5b35])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b6221366c9sm9302533c88.6.2026.12.12.11.02.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 11:02:03 -0800 (PST)
From: Avishek Sen <x0rzavi@gmail.com>
To: Takashi Iwai <tiwai@suse.com>
Cc: Jaroslav Kysela <perex@perex.cz>,
	Kailang Yang <kailang@realtek.com>,
	linux-sound@vger.kernel.org,
	Avishek Sen <x0rzavi@gmail.com>
Subject: [PATCH] ALSA: hda/realtek: Add mute LED quirk for HP Laptop 15s-gr0xxx
Date: Sun, 13 Dec 2026 00:31:57 +0530
Message-ID: <20261212190157.14579-1-x0rzavi@gmail.com>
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

The mute LED on HP Laptop 15s-gr0xxx (SSID 103c:87d1, ALC236 codec)
does not work. It is driven by bit 0 of COEF 0x07, like on other HP
15s models, so apply ALC236_FIXUP_HP_MUTE_LED_COEFBIT2.

Confirmed on an HP 15s-gr0009au by toggling the COEF bit with
hda-verb, then tested with the quirk applied on the same machine.

Signed-off-by: Avishek Sen <x0rzavi@gmail.com>
Cc: stable@vger.kernel.org
---
 sound/hda/codecs/realtek/alc269.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/sound/hda/codecs/realtek/alc269.c b/sound/hda/codecs/realtek/alc269.c
index 8524543e007..0fe908df691 100644
--- a/sound/hda/codecs/realtek/alc269.c
+++ b/sound/hda/codecs/realtek/alc269.c
@@ -8041,6 +8041,7 @@ static const struct hda_quirk alc269_fixup_tbl[] = {
 	SND_PCI_QUIRK(0x103c, 0x87c9, "HP Pavilion 14-dv0xxx", ALC287_FIXUP_HP_GPIO_LED),
 	SND_PCI_QUIRK(0x103c, 0x87cb, "HP Pavilion 15-eg0xxx", ALC287_FIXUP_HP_GPIO_LED),
 	SND_PCI_QUIRK(0x103c, 0x87cc, "HP Pavilion 15-eg0xxx", ALC287_FIXUP_HP_GPIO_LED),
+	SND_PCI_QUIRK(0x103c, 0x87d1, "HP Laptop 15s-gr0xxx", ALC236_FIXUP_HP_MUTE_LED_COEFBIT2),
 	SND_PCI_QUIRK(0x103c, 0x87d3, "HP Laptop 15-gw0xxx", ALC236_FIXUP_HP_MUTE_LED_COEFBIT2),
 	SND_PCI_QUIRK(0x103c, 0x87df, "HP ProBook 430 G8 Notebook PC", ALC236_FIXUP_HP_GPIO_LED),
 	SND_PCI_QUIRK(0x103c, 0x87e5, "HP ProBook 440 G8 Notebook PC", ALC236_FIXUP_HP_GPIO_LED),

base-commit: 443056e0eb0c52be46f7a54fc0e436d6cbbde09a
-- 
2.56.1


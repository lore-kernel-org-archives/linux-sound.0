Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797630482;
	b=mHslOw6dJJmlL1RRjPJkJ5W1LmX1gWmKMvtlltKJOGQK06Pz8tcuyiYtNjTY6Ez2mJ4U
	 2Mu9OT7Lk6b7p44Vg8DiQQ4KWHpnkncM5xCe9qW+8RopN/BdJ7M28VzaEyi6zcCF3O504
	 jV69fbJU67RvHUGM6qdGgUzTzeopWPUGAqst/NkcJF/1+riE/Aoc61LY/6qylvrS8KAyy
	 i+IayYsYsg716LSTY9PgmENNtnHl+5oCE0LNiS6viYC+au5yVLGvPbA0sRbIgUToT0nKC
	 10asIfLgGVovp3xt2Gk/rozQckbohL8TC6hhEo8LGNffiI5ZCLZlHgz7Pz23Zm1ftkQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797630482;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=/ZHKOQmXsLP2KoElQl2o9GfxUH1AKAblOCdG/68IEWg=;
	b=ElMAE2FK9tDH5zXqlv17o+JX5Auy1sJ4+wYwGRarCxCZmhD18sDn2TOgjaShx4fIK88+
	 cMQJBH8xsNiCexXvPBoeAkjlRyC8CyHL61GnuKA/WvdL2pj4gFPFZ0T9arzUXkixmUV0d
	 YExSyHXIzfwxvY/YrdpsXocrMhQV5P9s+Kmc1XNmR+7uZI9WXR0RR2X085UIsT62lrXAG
	 tXoSZZgI1D7SLCYVjU149bcpQCNIyzJluXmdXX9AhfZ/+cnNtr1MQ9RvxLefLs78eNHMT
	 Qh8znT3iYW3n31k0Xtf+qL8CelPySx2vaRS4MtFM48xaik5RqBgkWFjJlzDLeXcDuNg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JyAilcUw;
	arc=none smtp.remote-ip=74.125.82.172
Received: from mail-dy1-f172.google.com (mail-dy1-f172.google.com [74.125.82.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E05DA606A32E
	for <linux-sound@vger.kernel.org>; Fri, 18 Dec 2026 21:48:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E05DA606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JyAilcUw
Received: by mail-dy1-f172.google.com with SMTP id 5a478bee46e88-33bf40b0c8bso5907033eec.0
        for <linux-sound@vger.kernel.org>; Fri, 18 Dec 2026 13:48:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797630481; x=1798235281; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=/ZHKOQmXsLP2KoElQl2o9GfxUH1AKAblOCdG/68IEWg=;
        b=JyAilcUwJKaABurd2KzVQixzD7+x12Hh1Y2EktSLrM5NIvk4DiwdGDLSwW/Qp1vrzk
         ru1nHKhg+Lq6yKZ1xIEwxWb2PkDWS/QL9YsSC4W5XrKkswootC624+LYYe23jhDGlMzD
         rrXEMN9aRr4JjSj8wuga8gRCtBBHEnQUXxP9F3rYzHxFcaMfsnq0/WGQT6FX6L8dUMHQ
         mzqCf5ckfF+6LI+bcTyTKoQrdapcm7uc8tKlVhW/jxoxzeN1/fK+sTDk8rbVfsViy1+1
         cvIDwPvCuzN2ajhURGYi9dinJI2bEbMxefylRXqbPP/x5wZKXHTCg+M+xHdJiVqp0ERI
         bsdA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797630481; x=1798235281;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/ZHKOQmXsLP2KoElQl2o9GfxUH1AKAblOCdG/68IEWg=;
        b=qoWfhjzd4qCSQSnGP9jX4NxoSBzUxLC4Gntw/LzsyIcdq7Aah/r9tlBHJ15Ufj4TSK
         c7xmzVVBOcJMYDxcWkZU9a7MPpFdG10YC6zX2sgkd8uDkMcN62/eL6yCzAllbucpFIdb
         r+Z+f2r74+giJWueFPpHfqE6X+0ajcwcv5WYoc3Ze9tojBzVihOm/n7gDXEQ6Ah9Bcfh
         fU1szAY/tMb2yJcf8bVtKJ4Ht4/n2c09WfHXCSKwSLNXiInaEbv+pu6GjgR8N7+YIxVS
         AhA0BAlkzENgyeqPWQBGWnx4Jb5yxHJco2Mt7wCr1UD8locsqgjDx+k6VMVtD4Z0dykR
         wUDw==
X-Gm-Message-State: AB4q+uGB+R/sWc4glH+kIcBfUAbynzX+cLisEHPaIULEXHgclDiLmMQr
	OxrB21GSDYJkTCDlWSw76+Dd4ixCfJIzS6mKWgGmLfMPlUsdMCViSO1C7IpELvnK
X-Gm-Gg: AZFdTZfMe4lUVybJAlEJEp8AsmKgx98BNl7TUgxB4JjKQv7bt5zOHoqcgZKehs5ItuH
	YOTVhDHDfVUsA2VtcautL9I+9lzJkAWvXwvlqh2TyJJr9RiR03MUQ5nWJ+uh/ldEm6X8JNrIAmB
	L+cnQU6Cr7xFpBzSqdkakJvEtfMlHKyndSggrVZkd4o15y9T5XZ/n9sib9B4aexfMEf2jwVxBd6
	sTm+aIs/Zq+9+crE2Rpn7GJeRlspvtuvdCeHA/dccR+DYOKlmFc8+wRgbIPfZLZjeGOBGb+f44k
	sSgAEjoUmyC6ENdQAoLoIFIe2xwCphILGkRI9a79UtBTTND5X4OdF215LJZzfPvOxDdIYXmbA56
	mNXOm3jarKJJkVs+AAHwpe56vBZB5JF7jSQzROHNgThepJH5d0kMJSmoDCxTl5w6g+qKXbMqYfj
	QfbjWd5AA/SkREBouEhdfSBDdx5Lu4beE/6+rODlbSDCRgjDD+ZsURDVAxFbTsZ4Nz3u6iIuMXf
	to1xD2qmEUjO7GT6IVqy4G8qzL2JmoqXL13j5mfHp3mqjkyG15WSlrWt4GwzGlQXXLDfUowd+pj
	EabCCZREQzw038temKWq0aQXMMVxhtA0YQH06nHE3nMcgDAvMlSpYekK5dhw59yf
X-Received: by 2002:a05:7300:23cb:b0:386:da66:671f with SMTP id 5a478bee46e88-38a7264ee2bmr9092177eec.28.1797630480804;
        Fri, 18 Dec 2026 13:48:00 -0800 (PST)
Received: from Anon.bbrouter ([116.73.79.178])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a619ea61esm32192996eec.2.2026.12.18.13.47.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 13:48:00 -0800 (PST)
From: Tech-Fear <ajeet.personal.mail@gmail.com>
To: linux-sound@vger.kernel.org
Cc: tiwai@suse.com,
	perex@perex.cz,
	Tech-Fear <ajeet.personal.mail@gmail.com>
Subject: [PATCH] ALSA: hda/realtek: Enable mic mute LED on Acer Aspire A715-51G
Date: Sat, 19 Dec 2026 03:17:47 +0530
Message-ID: <20261218214747.9783-1-ajeet.personal.mail@gmail.com>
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

The Acer Aspire A715-51G has a microphone mute LED on Realtek ALC256
GPIO2. The F4 key changes the capture mute state, but the LED stays
dark because this subsystem ID has no LED quirk.

Select the existing Acer GPIO2 mic mute LED quirk for subsystem
1025:1608. On this laptop, driving GPIO2 lights the LED; with the quirk
loaded, the LED follows the capture mute state across F4 presses.

Signed-off-by: Tech-Fear <ajeet.personal.mail@gmail.com>
---
 sound/hda/codecs/realtek/alc269.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/sound/hda/codecs/realtek/alc269.c b/sound/hda/codecs/realtek/alc269.c
index 2cc76b2..cbbb8f6 100644
--- a/sound/hda/codecs/realtek/alc269.c
+++ b/sound/hda/codecs/realtek/alc269.c
@@ -7571,6 +7571,7 @@ static const struct hda_quirk alc269_fixup_tbl[] = {
 	SND_PCI_QUIRK(0x1025, 0x159c, "Acer Nitro 5 AN515-58", ALC287_FIXUP_ACER_MICMUTE_LED),
 	SND_PCI_QUIRK(0x1025, 0x1597, "Acer Nitro 5 AN517-55", ALC2XX_FIXUP_HEADSET_MIC),
 	SND_PCI_QUIRK(0x1025, 0x159e, "Acer Nitro 5 AN515-46", ALC2XX_FIXUP_HEADSET_MIC),
+	SND_PCI_QUIRK(0x1025, 0x1608, "Acer Aspire A715-51G", ALC256_FIXUP_ACER_SFG16_MICMUTE_LED),
 	SND_PCI_QUIRK(0x1025, 0x160e, "Acer PT316-51S", ALC2XX_FIXUP_HEADSET_MIC),
 	SND_PCI_QUIRK(0x1025, 0x1616, "Acer Aspire A515-57", ALC256_FIXUP_ACER_COLDBOOT),
 	SND_PCI_QUIRK(0x1025, 0x161f, "Acer S40-54", ALC256_FIXUP_ACER_MIC_NO_PRESENCE),
-- 
2.56.1


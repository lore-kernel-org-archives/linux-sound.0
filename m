Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798150811;
	b=HQR0+7wXQz4LAeVM+oZfhkT11QLdP6J1nF8Ev8cSuFRlW+D3aU1PM5v/mTPo3XBjkR6j
	 LO9JfJfI4mbTf0wrmuGrA8gtQmFtIbxn0udkxegPagzMMj1fC+/4P8JgqKLrT8R5ee7dI
	 9MaP1WhZXUANOf9y3eDRx+KjQYem6xfnmn3oXLGXyN1JB15f5m1estM1GtKKYft5qrmfv
	 oNtdCZUtvu+BE8J1hifpxs1KuPlDgkzjUuM69EGKkvy7t6R6NhmeRBrn1UBzoHKe74kdD
	 N9BTUQ9+FUj3a7pMhMRZx+GfbZbkNvYwR7KIr6pQJ9oYaEMxuXp+A8f+UFfZj6aGDbQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798150811;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Subject:Cc:Date:Message-ID:In-Reply-To:References:
	 Content-Type:Content-Transfer-Encoding:MIME-Version;
	bh=HXpwWtXO3dgTynIMvHX62dkLfw/+DZY5rjVLH52qHVo=;
	b=1BEbkUZlUB54h+IxyGxDWQigf5tQKarhl1/enKMe5wOq8f8Qzv6jw/EcPoaSmg5EE2JV
	 T2RCdcliwjyQ3crlkEQwUhk/7m6ndKlIiY5bq1GXRE7s4VuPQwGSWQgkMRXz0Z3MWTPga
	 BG7YkfmAALXOhKwjrcSya6vpoSMSHos+3kSqR49xjWCP9noxZn/0HWKu7gHX8CdUMWK19
	 uUtkI5JlidY9LS8UClTdm5Fzdbg7huHBtB+E/MdeUeEiwhrcyENhzp1sMyd4PMCV7ohuB
	 Txt5uoQ5m7pU9+Vmu98KvnpVFx4Tt0gqUYJQmRpA2H67chMQmVROBtSDma1uAVidFbQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LVV71ONg;
	arc=none smtp.remote-ip=209.85.208.176
Received: from mail-lj1-f176.google.com (mail-lj1-f176.google.com [209.85.208.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 05C82606A31A
	for <linux-sound@vger.kernel.org>; Thu, 24 Dec 2026 22:20:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 05C82606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LVV71ONg
Received: by mail-lj1-f176.google.com with SMTP id 38308e7fff4ca-3bed8664bbcso26073521fa.1
        for <linux-sound@vger.kernel.org>; Thu, 24 Dec 2026 14:20:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798150809; x=1798755609; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:message-id:date:cc:subject:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=HXpwWtXO3dgTynIMvHX62dkLfw/+DZY5rjVLH52qHVo=;
        b=LVV71ONg93KY1W8QT+XfT9feRro7cQzw37EaBnXg0VPs8Okpk4rcPE7YB9q66PkuEh
         8bNALAbVmievRrt4201WTBBDNBOwwQt8wNAZ8F6rMyqzrQrtP0E1U14Hm0vi7EsiPp4J
         uzwZQTssXAnRou5LLhV0Mb/dTDtP5soGfY4KvD1BiXtHUgoP6x9GJPAD+2U9/jDDzaYg
         3xxvPTffVpc5CgMl7MXXXJWKeg9wqcJebajqm//Acv8rQ0/HZ/6lUI4yRl/bK9aQfedM
         Z2lKPcQg0wYvrvtTkqWCrjiolcFBayMT06XktYPim4D/aVQiqfJ2Qv1FqYIBfe++Epbm
         2t9A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798150809; x=1798755609;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:message-id:date:cc:subject:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=HXpwWtXO3dgTynIMvHX62dkLfw/+DZY5rjVLH52qHVo=;
        b=rPPS/k3F8SVhR59yuo+SmUD2WDo1mbOAfoDBd487sL66HdVofmaTR/W2dumc+2xGAk
         /S8BDhJButmnIXqO/OlAbgnUd0764WPkM0EY9rRx/F4EA4stVNCXLpCECLI6rLr9zhq3
         GBGxz0d8aSD7lkt84B6lE/rBhvruWPziLdp81OQtQsFzFRCB0PBgPk5FfBlrUiO3keVm
         vZVkWvt541fBDneAISNPlczHMa8yAO8Dijy6ftBonqvSntcXtiMRwWu5N0ost+C0DIQB
         6jasiGLUdUxt0sF6rWB156b3QcCedj0M6bVAdX7h0isvaXdmu84haSW/xbZ6CDmYZ1sA
         om1Q==
X-Forwarded-Encrypted: i=1; AL+hErF390FE0kUfwkp7a5SaBBa7aK7EhEHkU2pouwYZyEbvA0WaX+ZIrUzLuG6XT3vEefw3hmzDkHGJCwjC1A==@vger.kernel.org
X-Gm-Message-State: AB4q+uEfb+9wVr7HGH7axFXCbc05zbkzdXzVeWob0f9Q39BhX4mQTK2U
	LQdTep2wnCdPCecq9FhQ/YwQ/G8O7s8eR9sG425ymbaavd8r/3/JIUSB
X-Gm-Gg: AZFdTZfU02qKhESA2yFN6QKU8FsZb+blBLcnXiCKLSLDlT0U6/1bTHU12PS6UDMBwHp
	s2voL+0Y91OmsDv2rn2UHAZCHlqCGk2rQDUrk//iuCq9wDqXFUTbDsMVmJmFXBO218wUMbMKngV
	TkPM+VaZPqLSHRSU8v7PGBQrKzS5N+wzOYzrkHLunlshqzbbReA6xzwbeRV8s0Y6JFFX/dmZpdh
	u+aHGdJqup87UHa3Tsa/WnokiQyWH4SVpuWxp+hfNBYf878qTKbC2FTO0S0wDyfE1+9OXoDjSx1
	3rPmFdBLonM9DeD6cnNbLoLHdt0s/kjBnfUtFGft4oEfPbSLE4lB5aiUMhHtomt1gb6Wl64+2yd
	DxhaYSyZ1y3fmHVVwT6XZtKzm4IQdrLm7XzLW64mVy8hSZ/IJCdGWPe8xpTm1jYdcq5+liBb5K4
	myz4qQmbgfkkvDE3SglUB/u8oFLsSsW/fQlv9NMD4HxLRcoKjS5Fhidu8Q4bBGd8fYYQxAwL7e8
	BCLa9Gry1XF4EB/GbHPMzhdR5z8cMBC1kY0CEuNAlmNYitcBYxPbCN1GWyr5gNofx3YMpmKDrBF
	yC+gIZ5/uYzqxK+eai0ks277aPejuOVvXbWNL/x61bTBiVZCjsP1p5DS4lkoOoiOoXLYdRQ694g
	nv+dsKw==
X-Received: by 2002:a05:651c:984:b0:3b0:4980:a116 with SMTP id 38308e7fff4ca-3c254b1f03dmr23382911fa.22.1798150808866;
        Thu, 24 Dec 2026 14:20:08 -0800 (PST)
Received: from [127.0.1.1] (177-35-53-37.pool.ukrtel.net. [37.53.35.177])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3bf722cbe44sm37457311fa.1.2026.12.24.14.20.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 14:20:08 -0800 (PST)
From: Oleksii Voronov <alex0plays007@gmail.com>
To: Takashi Iwai <tiwai@suse.de>
Subject: [PATCH] ALSA: hda/realtek: Restore mute LED on HP 250 G6
Cc: Jaroslav Kysela <perex@perex.cz>, linux-sound@vger.kernel.org, linux-kernel@vger.kernel.org, Zhang Heng <zhangheng@kylinos.cn>, Sasha Levin <sashal@kernel.org>, stable@vger.kernel.org
Date: Fri, 25 Dec 2026 00:19:43 +0200
Message-ID: <179815078385.17714.12568326150446907586@gmail.com>
In-Reply-To: <2026-12-24-1-daily-reply-0007@kernel.org>
References: <20261221171316.1184659-1-sashal@kernel.org> <20261221171316.1184659-200-sashal@kernel.org> <CADv=UDdSxi0YCUSkA0dnF_xQeE3K21GQ_HKPM39t+HygqS6SEg@mail.gmail.com> <2026-12-24-1-daily-reply-0007@kernel.org>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
X-Mailing-List: linux-sound@vger.kernel.org
List-Id: <linux-sound.vger.kernel.org>
List-Post: <mailto:linux-sound@vger.kernel.org>
List-Help: <mailto:linux-sound+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sound+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sound+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sound+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

Commit c7096486dc64 ("ALSA: hda/realtek: Fix quiet speakers on HP 250
G6") added a PCI SSID quirk for 103c:832e. Before that, this machine
got ALC269_FIXUP_HP_MUTE_LED_MIC1 from the pin quirk table. The SSID
match now takes precedence, so the mute LED fixup is no longer applied
and the hda::mute LED device is not created.

Chain the speaker fixup to ALC269_FIXUP_HP_MUTE_LED_MIC1.

Tested on the HP 250 G6 (103c:832e): with this change the speaker
coefficients are still applied and the mute LED follows Master mute
again.

The regression was spotted by the LLM-assisted AUTOSEL review of the
stable backport. This patch was prepared with the help of an AI
assistant (Claude Code); the testing was done by hand.

Fixes: c7096486dc64 ("ALSA: hda/realtek: Fix quiet speakers on HP 250 G6")
Reported-by: Sasha Levin <sashal@kernel.org>
Link: https://lore.kernel.org/r/20261221171316.1184659-200-sashal@kernel.org
Cc: stable@vger.kernel.org
Signed-off-by: Oleksii Voronov <alex0plays007@gmail.com>
---
 sound/hda/codecs/realtek/alc269.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/sound/hda/codecs/realtek/alc269.c b/sound/hda/codecs/realtek/alc269.c
index 2cc76b251..7ee8fa4fb 100644
--- a/sound/hda/codecs/realtek/alc269.c
+++ b/sound/hda/codecs/realtek/alc269.c
@@ -5226,6 +5226,8 @@ static const struct hda_fixup alc269_fixups[] = {
 	[ALC282_FIXUP_HP_250G6_EQ] = {
 		.type = HDA_FIXUP_FUNC,
 		.v.func = alc282_fixup_hp_250g6,
+		.chained = true,
+		.chain_id = ALC269_FIXUP_HP_MUTE_LED_MIC1,
 	},
 	[ALC282_FIXUP_ASUS_TX300] = {
 		.type = HDA_FIXUP_FUNC,
-- 
2.98.0


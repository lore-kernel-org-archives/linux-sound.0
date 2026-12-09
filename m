Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=188.134.67.152
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796825759;
	b=tpnw8kIPZ+d9j2ghD88RZ/oIf2SAHJ5nFv8M6MAH+3Io510eluZVdcGr+fYaUD6f/vjH
	 +NKKAZa8V7eyIi+b6WYgwv3ROQHSZJBfbj9DkKXY6HnUWeoXt2TSFc0Ws3q+RZLXbGbmv
	 EhX5u7fsCJunKXTghUgS+JnRAlpp1alVXvRYVQsEoq9gX7lXL2LDPcT2le8JUx/JRnpQj
	 g/7AwaJOFJ7A0KQgA4IQ5XjV9nK6szGuFSmFdc5IAedOC4NBVmVbye24/e3fy8G3ofmCu
	 Rq9QpWvVaWpDPT0jn9K1s3m071/0/wAJTOuJmGa8c7idDGUbM2Xl00WLOk/Rei3seng==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796825759;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-Last-TLS-Session-Version;
	bh=/mPxtQjQ0gooHoypZkpu9FeyEww5cCx61gIOFAbwhps=;
	b=NSPNo08VZsQNoLxZlG/FbwBHBG3U+tCMVszzwBfUr6lmMXBqJWh84OkPrOYo4k2E46Iq
	 C1EHm642onVFNic8pXsKZ9Vmyn2/Uj41pyE1EZGFMMrdN+J0dfGERCE5+xYMOxkzj57JE
	 9HNm0DfbwU6O5uoXF+PIxGryRtwBIIf8cE4FwetzOJ/l8fFebbZgP2IMtOcnB27h2uvwa
	 jsLeDE5PwJTSMpjltS1vphLRSQ52yUacOjIT86Sd2Aufv7qBBPmz+U3Q8ouTxHLX0Y+W6
	 6o+eR5yZszmLrXEIjww1qrpViIx/P97iVFDXO8FJ6gP5GHoMd70tbTHvA+aiN3zxBlw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ntdv.me;
	spf=pass smtp.mailfrom=ntdv.me;
	dkim=pass header.d=ntdv.me header.i=@ntdv.me header.a=rsa-sha256 header.s=dkim header.b="AMG1A/By";
	arc=none smtp.remote-ip=188.134.67.152
Received: from mail.ntdv.me (mail.ntdv.me [188.134.67.152])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 12CFE606A33F;
	Wed,  9 Dec 2026 14:15:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 12CFE606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=ntdv.me
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ntdv.me
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=ntdv.me header.i=@ntdv.me header.a=rsa-sha256 header.s=dkim header.b=AMG1A/By
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id A926F122710;
	Wed, 09 Dec 2026 17:15:46 +0300 (MSK)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ntdv.me; s=dkim;
	t=1796825749; h=from:subject:date:message-id:to:cc:mime-version:
	 content-transfer-encoding; bh=/mPxtQjQ0gooHoypZkpu9FeyEww5cCx61gIOFAbwhps=;
	b=AMG1A/BykvewtpSE3HmZmYdmY3/+K/s3OOYEQ7ZUR0i9XAcTR/eaqJJVn21LNzU7t2y/4d
	P9ESrVlsWaOwmy1bfricxJ3s8UyWYDBA9qHXTrRqLVAnS1idtkL2rT3lQp5o7djUVdVHM5
	lDMBULxgLRLiahe7+xYPmOEdR5RgVsYB99JTLuJfqGxOI4JOZXkTxuE58s2wAV2+5UYh0U
	gM7x3KsiRznx1nPCj2V0txPwnK8ocv8CvCEWX6KPXlIXicX97qsDaMgWxay7DfGLLwYfmD
	iPvKPLQdEuOJnlL69iMh4/SfpRpHnTWG4jaSeRcbhn21aKAPShzXa17UaJCuqA==
From: Roman Popov <ptrnt@ntdv.me>
To: linux-sound@vger.kernel.org
Cc: Roman Popov <ptrnt@ntdv.me>,
	Jaroslav Kysela <perex@perex.cz>,
	Takashi Iwai <tiwai@suse.com>,
	linux-kernel@vger.kernel.org (open list)
Subject: [PATCH] ALSA: hda/realtek: Add quirk for HP ProBook 455 G8 mute LED
Date: Wed,  9 Dec 2026 17:14:00 +0300
Message-ID: <20261209141402.46797-1-ptrnt@ntdv.me>
X-Mailer: git-send-email 2.54.0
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
X-Last-TLS-Session-Version: TLSv1.3

The F5/F8 mute-LED keycap indicators do not light up on this model
(SSID 103c:8a91) because it is missing from the
ALC236_FIXUP_HP_MUTE_LED_MICMUTE_VREF quirk table, even though sibling
ProBook/EliteBook models (G6 through G11) already use it.

Signed-off-by: Roman Popov <ptrnt@ntdv.me>
---
 sound/hda/codecs/realtek/alc269.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/sound/hda/codecs/realtek/alc269.c b/sound/hda/codecs/realtek/alc269.c
index 2c541c68f..db6c064f5 100644
--- a/sound/hda/codecs/realtek/alc269.c
+++ b/sound/hda/codecs/realtek/alc269.c
@@ -7896,6 +7896,7 @@ static const struct hda_quirk alc269_fixup_tbl[] = {
 	SND_PCI_QUIRK(0x103c, 0x8a76, "HP ProBook 440 G8 Notebook PC", ALC236_FIXUP_HP_GPIO_LED),
 	SND_PCI_QUIRK(0x103c, 0x8a77, "HP ProBook 450 G8 Notebook PC", ALC236_FIXUP_HP_GPIO_LED),
 	SND_PCI_QUIRK(0x103c, 0x8a78, "HP Dev One", ALC285_FIXUP_HP_LIMIT_INT_MIC_BOOST),
+	SND_PCI_QUIRK(0x103c, 0x8a91, "HP ProBook 455 G8", ALC236_FIXUP_HP_MUTE_LED_MICMUTE_VREF),
 	SND_PCI_QUIRK(0x103c, 0x8aa0, "HP ProBook 440 G9 (MB 8A9E)", ALC236_FIXUP_HP_GPIO_LED),
 	SND_PCI_QUIRK(0x103c, 0x8aa3, "HP ProBook 450 G9 (MB 8AA1)", ALC236_FIXUP_HP_GPIO_LED),
 	SND_PCI_QUIRK(0x103c, 0x8aa8, "HP EliteBook 640 G9 (MB 8AA6)", ALC236_FIXUP_HP_GPIO_LED),
-- 
2.54.0


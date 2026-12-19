Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797670953;
	b=MpQGILvOxcx1bzUOQaOaqR6LWIdCRfpxB8Q9Hhd4/cU/I9VaXiXP1FgBt+99BqK/DwZy
	 qy74JIEpYs9VWgge1vXuXGFOQdi2aMYH3PYXZ+bwGMBdWCiUJlrX4uM8WpuNbAlImm5fT
	 hWgOvT+pGV2gSfdQ2hCwgLbUbEQV1VZymJHWjHvgS0GVXEFQdFHhFqBgvYR0d8x47bGAo
	 XqP7IoDBj4UtVAZQCe/p34eAjzbS+IlYlCzKGf74cOlmr+HI9DkEvp63CjQEL2A8s2J5V
	 CMgdJNjwC+sLwe+DRzftnX+vjcE4xwIV57xVhjIT/6uSTvC1E8c+KCaR91FrxSL2WUw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797670953;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=JOvUYO/xR0oODqSzoXDX2PpgtSlF/Z2gCL2Pzr1DKFI=;
	b=A7YDN3UPV7zUkEDy4EFYG07J/N0QawKzJr9np4s/MIm1fFTcLooVg2TQ6jTcJLB/enCh
	 r/nuHfkgnegUFt1De9KjJwVD94pYAF4D38nbqn/7nNCeQjqTLd3abKOuRWahtHkxkSBot
	 rUgY6dedsghJ1sQD/R1k9joFYHvD06UhaJWB70sGAcbLiAj6kusktaCrkaOKFYwYX+Ur2
	 uJ4erET9WYliBUsW/ciFvksNM7zTl4/Go3OH+TurhZZjfMXrPJqkFFseqn0DPUbtC0vwg
	 r7m0dk83jextFZJjseWq2arYHJ1EGYmoSmmfHPpVnCzBHJfjuXRkYK60isH//4zbwnw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nhgrGEM9;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 805AE606A32F;
	Sat, 19 Dec 2026 09:02:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nhgrGEM9
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797670953;
	b=ZPlEMeLUbfIf0ZYNTXOKD9WokVJ1qd8ih5Kcv67IqTLgJLVUotdwFq4eElDRCcBtZBuU
	 tzLRPpYzlVvRbUoEf59wXZXZIb1x1MKQMF7ftKH0W/COFKCBGjgdziFsdjmxXIWqk6oSP
	 Q+0enw1LEN5TyjHnFgrZEzSFMK8nPYQMoWyhND0RL7t5/6MI/DlH6hMiCLwsiEU9szbZW
	 Axn/BR5tzKqkqJjY0muMgtiVBTQ9kcIIZXbJ+MxsNvoyF4709cUHHzfD4oMo9/7/F2nuV
	 xAWkGz8xggc7h4TX96buiPERGrxCagHKdRmUL+kH2HMeB0ijSoUAKWN/7QYzWHD9L7A==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797670953;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=JOvUYO/xR0oODqSzoXDX2PpgtSlF/Z2gCL2Pzr1DKFI=;
	b=wcXmvtTRRydOmaF/sk3tQolUyOK8LNYGGvEaT6NgN64EUKUvbrCxM0z6IJGsMa0rhKbc
	 UtMH3/+bEa9vgtYSOWtt8HsyYfgv1jkJhrII4Zp/Cq/YM+bEALR94YfmUdX1JyToCCLuq
	 qbwRoeqEMamP6DNIQCNwX1R6G5yiWu4l1MNV4KuPNAaQbi2vvCz+MKGrDRVEYXooZ4QGg
	 2UUiMQyeqBarZ92byZo/fxIZuGmRZla1piz64d2Q84IjGgWU1O0kQLM0g5vQNT0Fu7Tjg
	 bk1qk54b7uJhFKmANijb5Cxjn+ZQ+ZTd07gnuKgloWTQfk14oJ2YC0We5DIs+ZjDVhw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id D92F51F000D9;
	Sat, 19 Dec 2026 09:02:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797670953;
	bh=JOvUYO/xR0oODqSzoXDX2PpgtSlF/Z2gCL2Pzr1DKFI=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=nhgrGEM9u5yQiy469rUl561UJGEq7wZsP42sSfcf+AUGIU1Auxh8mkqFPYVtOW4vH
	 K2sWN7Z38iBoYjdILOOjy76FXkag6jgLg0ZT5JY/U96+axFaV0RB7FPeNrejf5++UM
	 ev8BGxhWA4dPuUvajn++7l5FwV1EMacIkbwtV8+kyOH2rN/11XVIc5zSHlcOl8fiZg
	 8mSjt0eT1yxwbsBoRyT9dgnvkErnLM50UbyNf7cRqhzI7IiM2OiNWEAd7oL2dEdjVP
	 vKrPF3xtdW2Af+ChjChSDQZna6LTYVpeFz2AiSadI2iVZbGY6r60Y0bMGg0FYfJwtq
	 oh5f/FRAAjLGw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 3932255774;
	Sat, 19 Dec 2026 09:02:32 +0000 (UTC)
From: =?utf-8?q?Kutluk_Ka=C4=9Fan_T=C3=BCrkay_via_B4_Relay?= <devnull+qaghan.proton.me@kernel.org>
Date: Sat, 19 Dec 2026 12:02:12 +0300
Subject: [PATCH] ALSA: hda/realtek: Add quirk for Acer Predator PHN16-73
X-Mailing-List: linux-sound@vger.kernel.org
List-Id: <linux-sound.vger.kernel.org>
List-Post: <mailto:linux-sound@vger.kernel.org>
List-Help: <mailto:linux-sound+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sound+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sound+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sound+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261219-phn16-73-alc245-v1-1-022905ef2be4@proton.me>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMTQqDMBBA4avIrB1wYuPfVYqLGMc6RaIkVQTx7
 o26/BbvHRDYCwdokgM8bxJkdhGUJmBH4z6M0keDylRBimpcRkcFljmayaqXxkpnxEbb0lAPsVo
 8D7Lfx3f7OKzdl+3v2sB5/gGhWYNTcwAAAA==
X-Change-ID: 20261219-phn16-73-alc245-8501ea5c7a1d
To: Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>
Cc: linux-kernel@vger.kernel.org, linux-sound@vger.kernel.org, 
 =?utf-8?q?Kutluk_Ka=C4=9Fan_T=C3=BCrkay?= <qaghan@proton.me>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=1361; i=qaghan@proton.me;
 h=from:subject:message-id;
 bh=CvU6AZM1D7FPeliu4XF5ZvPaHSdu+b+l0uB5WAy++wU=;
 b=owGbwMvMwCWm+1L2RKR8znbG02pJDNlqHuoVYe9DFv74+dzcjs3eo+7KLNa1e2cJf186VVblY
 mn836bpHaUsDGJcDLJiiizWOZ9P9STN+tbNss8DZg4rE8gQBi5OAZhIQAIjw68l0eKzd9QZ7/95
 3va3weMTYl5+O444L26XWOjYdcLVcDUjw5bCh+waPBsEJr5XeDGXa9uevxGLuC13xSYUCDjPZ69
 g4QUA
X-Developer-Key: i=qaghan@proton.me; a=openpgp;
 fpr=3B6CF3CA8C629AF68B04BE482DE91DC8591F6CB7
X-Endpoint-Received: by B4 Relay for qaghan@proton.me/default with
 auth_id=1900
X-Original-From: =?utf-8?q?Kutluk_Ka=C4=9Fan_T=C3=BCrkay?= <qaghan@proton.me>
Reply-To: qaghan@proton.me
Content-Transfer-Encoding: 8bit

From: Kutluk Kağan Türkay <qaghan@proton.me>

Add a PCI quirk for the Acer Predator PHN16-73 (1025:1830) using
ALC245_FIXUP_ACER_MICMUTE_LED to enable the headset microphone and
mic-mute LED.

Signed-off-by: Kutluk Kağan Türkay <qaghan@proton.me>
---
 sound/hda/codecs/realtek/alc269.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/sound/hda/codecs/realtek/alc269.c b/sound/hda/codecs/realtek/alc269.c
index 4914343ea..cfef149eb 100644
--- a/sound/hda/codecs/realtek/alc269.c
+++ b/sound/hda/codecs/realtek/alc269.c
@@ -7849,6 +7849,7 @@ static const struct hda_quirk alc269_fixup_tbl[] = {
 	SND_PCI_QUIRK(0x1025, 0x1758, "Acer Nitro ANV15-41", ALC245_FIXUP_ACER_MICMUTE_LED),
 	SND_PCI_QUIRK(0x1025, 0x1826, "Acer Helios ZPC", ALC287_FIXUP_PREDATOR_SPK_CS35L41_I2C_2),
 	SND_PCI_QUIRK(0x1025, 0x182c, "Acer Helios ZPD", ALC287_FIXUP_PREDATOR_SPK_CS35L41_I2C_2),
+	SND_PCI_QUIRK(0x1025, 0x1830, "Acer Predator PHN16-73", ALC245_FIXUP_ACER_MICMUTE_LED),
 	SND_PCI_QUIRK(0x1025, 0x1844, "Acer Helios ZPS", ALC287_FIXUP_PREDATOR_SPK_CS35L41_I2C_2),
 	SND_PCI_QUIRK(0x1025, 0x1909, "Acer Nitro ANV16-42", ALC2XX_FIXUP_HEADSET_MIC),
 	SND_PCI_QUIRK(0x1028, 0x0470, "Dell M101z", ALC269_FIXUP_DELL_M101Z),

---
base-commit: e98de5351ed1f153c653cd434b09554201607764
change-id: 20261219-phn16-73-alc245-8501ea5c7a1d

Best regards,
--  
Kutluk Kağan Türkay <qaghan@proton.me>



Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798769283;
	b=s1o4UYPKabjuuPFMMPq4b4lG9QjP99vjEvxdOqnGCzBm1+m8nOqMDuSjOyU3Dz10yEaJ
	 16Ha3MYvwKCgS8I06DlRtGLcg+eS8tM3k4dRZOzUHTXkILRudP1qkpCPCQ+ndG7fBQfcr
	 FxytenhSKE4s66OUc7XhuyRl1V0BWZ3DIZFbBrMX8+rzIUDfZJxTkSc+Dah6uEtfJL9Uo
	 ldcfyHUuElWGco0PtaCnnO2V57Qk2GVGEbEPyUQ0VhgT6r7izDZ3b36u8vUEQHUoSEErQ
	 PFJoA7lfOGM7JIAqVLX7Auad7eC3e0CeASydi9eU1xAL8LzOIB4cNnBvLQS6NvR2T1w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798769283;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=6UQMsBFvhxlwP3P2tCgEJoRAT37HkhSJ2OWIsSSLgHA=;
	b=N5eerHil8thck4oH0jTE36cCtFqkycFbLTmj0uAmV2OByrIkHSbSP85gFBACBhq/6NPV
	 nVcvZzDry+s1a5FOpLt4slVhKqfNd6Op5aXAmcm3yQSVMAVlboqwcBgG11MJ3VexiUSj3
	 XlQisl6vMM4hxA2w/Zkzj43oagdfUwowl44nL4jHvFmETU5i4v3GC9NXtP2/y51VwvmsP
	 8iAkA+p4yU9sBhnpAFyuZuSfD5hx/TGcieizGYG45OU/YB2Edk9i/euAK0R2IxM3zN8oc
	 tb6CPnw6th9tagBah42fJ4liuVMqCDUWanFONlVyGHuIlsj9hBJYPvsAbiU2PK2eOdw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HtFpYpTn;
	arc=none smtp.remote-ip=209.85.221.53
Received: from mail-wr1-f53.google.com (mail-wr1-f53.google.com [209.85.221.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1E3B7606A31F
	for <linux-sound@vger.kernel.org>; Fri,  1 Jan 2027 02:08:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1E3B7606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HtFpYpTn
Received: by mail-wr1-f53.google.com with SMTP id ffacd0b85a97d-4f1507310a7so3812823f8f.0
        for <linux-sound@vger.kernel.org>; Thu, 31 Dec 2026 18:08:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798769281; x=1799374081; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=6UQMsBFvhxlwP3P2tCgEJoRAT37HkhSJ2OWIsSSLgHA=;
        b=HtFpYpTnrjiKOK7traswrFgJ647FrykjmL0e99JRbnCE0GsuXZP0GxXUioSM0n/PzP
         ihqRFeZSzZnsnMJpqjqSKOOoJ8wS5qUh386bsIxbTJ4dR23o90QIeLcH2Iry0ChZRE0O
         KuXBa13Id+/lkynxqapmzUwUnBpqFe+x0vAJHYkbv/BAmpfStcesKVk0vAnkbEmWjWxe
         s2Akd3Zacs6wQ8tKwmw9vmwB0PQyp0hZ/ucaDFTi+sL0mLrf/T3UzTmbPnxou5m6psG5
         VmDaeotp2PM65hMJ/ekSCVRbYdzwvHDgSRO6M1H4MQ6OZRfX1UYnCbQ/ObgbL+PsHiAm
         lHwQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798769281; x=1799374081;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=6UQMsBFvhxlwP3P2tCgEJoRAT37HkhSJ2OWIsSSLgHA=;
        b=ZoNy0Q0BUWwSgS5tsUHx44l0qSrBU5aLJyTP5ikNLLRPD7cTsRr2ur2zj/ep9LU9xV
         dlZDqjhHFl1UKF4ntEGbeiPmU+Pf5PDLsKTXrFi24tLsZWb/WaKzU7jCTeCHtCJZcYG4
         tHwcWxnsPTf/AmPND6Td+lyWXPmdHSvGUcSEt3FBLKWbr2I/eJXwbSO1KSvtgM/vLLic
         6GII0lB0nIxNm5XB1H4JbChIVyMfvEv8SF21LACcstuIWOi1d999jtFF/XMK0o38SIah
         gqAjcCNF3R4xaS38CBMNZMedMPT5sUx9C03TfJT/hydq12iv+Xk+pZxBVze1O3BFvB2O
         6AvA==
X-Gm-Message-State: AB4q+uG3Fh1eC40ubj5GSjU1OsCGBMExr9xSZkvVTOPEPODt+mX1OS8A
	Qav5IAxXaS0ro1jBiwO6XtZeUyQPaIztWlly40Am7pMF6YhCk9h3EEVx
X-Gm-Gg: AZFdTZcTXLg2lRju4mXH3W6mI2a4AlauT+He7p3f5yTbhsB91+CnQCVmXwjCD43qzYc
	9uFNRJxSyqX/r1QgQs8IpkXrSRX84NfU8yD1LN8Ts/f/Krg2CWEiD4SxJV82bhy88KjydQGJn9n
	7WajhMHNF0DjxQw29lB70wBpwk9wO86+I3Ozan3mey6d7bUHgFOR2oouF+DVwuEJWBbaY/w3zNq
	rCcGf/zpBpdL3hWlI9DAjbtokinilBKRfY6Fd/EAJTpL63tFuh5T2981vzZLpJ8RQxx3Gqzbnay
	1PPA0RWO8ky0kY8UA3zGemDV1hbUjnKZv6ah6DwlcBRWpKNO4Wm7CH+VxBtalwCRn2q8ziGumJy
	RQ4YpEW/LWT29dgE/18Ig5GfJ1Y5U8uT0Pc+0HVaD83ESKxcsiW+Fw2i3vBT+Ez7l6Aok1/nZJU
	1xnXt2nmCKM70c9//hle0SnP+zFzYBFIYKAIi6Rjk+pMt577CXW6V93+Y0kTCnXSeAuG4HZe3QG
	/3NOVtlfPNdvQMsBLnZG6HTGDaDbi1JgrAb25S+Dk/4ozodR9ujmuzjkCDqpU37de98UMHrTc9N
	DZ17HSkr8rstO1SwHnBA92ED0topjVbjxALA16tEcpr+3WbTGSTrAI6G48wHsQSkBUZNmlJitQg
	=
X-Received: by 2002:a05:6000:2b94:b0:4f1:4dc2:d25a with SMTP id ffacd0b85a97d-4f14dc2d2e5mr21738839f8f.9.1798769281196;
        Thu, 31 Dec 2026 18:08:01 -0800 (PST)
Received: from fedora.customer.ask4.lan ([31.205.24.31])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4effb00e476sm59287947f8f.41.2026.12.31.18.08.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 18:08:00 -0800 (PST)
From: Jonathan Zwierlein <jonathanzwierlein@gmail.com>
To: perex@perex.cz,
	tiwai@suse.com
Cc: linux-sound@vger.kernel.org,
	Jonathan Zwierlein <jonathanzwierlein@gmail.com>
Subject: [PATCH] ALSA: hda/realtek: Enable mute LED on HP Pavilion Gaming Laptop 15-ec2xxx
Date: Fri,  1 Jan 2027 02:07:36 +0000
Message-ID: <20270101020735.35066-2-jonathanzwierlein@gmail.com>
X-Mailer: git-send-email 2.98.0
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

The speaker mute LED on the HP Pavilion Gaming Laptop 15-ec2xxx
(Subsystem Id 0x103c88de) is nonfunctional.

Enable the speaker mute LED on this laptop. The existing
ALC285_FIXUP_HP_MUTE_LED also registers a mic mute LED which is
not present on this model. Therefore, add
ALC285_FIXUP_HP_MUTE_LED_COEFBIT to set up only the speaker
mute LED and use it for the model.

Tested on an HP Pavilion Gaming Laptop 15-ec2xxx.

Signed-off-by: Jonathan Zwierlein <jonathanzwierlein@gmail.com>
---
 sound/hda/codecs/realtek/alc269.c | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/sound/hda/codecs/realtek/alc269.c b/sound/hda/codecs/realtek/alc269.c
index 4c0da98cfe42..3fe62a7f85c3 100644
--- a/sound/hda/codecs/realtek/alc269.c
+++ b/sound/hda/codecs/realtek/alc269.c
@@ -4791,6 +4791,7 @@ enum {
 	ALC287_FIXUP_TAS2781_I2C_DAC,
 	ALC245_FIXUP_ONEXPLAYER_AMP,
 	ALC294_FIXUP_ASUS_GZ302_MIC,
+	ALC285_FIXUP_HP_MUTE_LED_COEFBIT,
 };
 
 /* A special fixup for Lenovo C940 and Yoga Duet 7;
@@ -7773,6 +7774,10 @@ static const struct hda_fixup alc269_fixups[] = {
 		.chained = true,
 		.chain_id = ALC287_FIXUP_CS35L41_I2C_2,
 	},
+	[ALC285_FIXUP_HP_MUTE_LED_COEFBIT] = {
+		.type = HDA_FIXUP_FUNC,
+		.v.func = alc285_fixup_hp_mute_led_coefbit,
+	},
 };
 
 static const struct hda_quirk alc269_fixup_tbl[] = {
@@ -8129,6 +8134,7 @@ static const struct hda_quirk alc269_fixup_tbl[] = {
 	SND_PCI_QUIRK(0x103c, 0x88d0, "HP Pavilion 15-eh1xxx (mainboard 88D0)", ALC287_FIXUP_HP_GPIO_LED),
 	SND_PCI_QUIRK(0x103c, 0x88d1, "HP Pavilion 15-eh1xxx (mainboard 88D1)", ALC245_FIXUP_HP_MUTE_LED_V1_COEFBIT),
 	SND_PCI_QUIRK(0x103c, 0x88dd, "HP Pavilion 15z-ec200", ALC285_FIXUP_HP_MUTE_LED),
+	SND_PCI_QUIRK(0x103c, 0x88de, "HP Pavilion Gaming Laptop 15-ec2xxx", ALC285_FIXUP_HP_MUTE_LED_COEFBIT),
 	SND_PCI_QUIRK(0x103c, 0x88e5, "HP Pavilion Gaming 15 dk-2xxx",
 		      ALC245_FIXUP_HP_MUTE_LED_COEFBIT),
 	SND_PCI_QUIRK(0x103c, 0x88eb, "HP Victus 16-e0xxx", ALC245_FIXUP_HP_MUTE_LED_V2_COEFBIT),
-- 
2.98.0


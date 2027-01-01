Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798772769;
	b=0GYgEKzXBJkhl42v1q6OylZ7YKVcdSqBhWusAkEJG8S0F0ExVQWsudfOQhBUmf1fYvNe
	 eBcUk17EZ+DX4+COe8sT0fMHvgRw/g3POUUZPEP4zdQmfQkhomEcmc3eOzxcrkZY4cj5K
	 N+XU6OKeenB273d4DCbpxbVFQFYn2zMeYZQICmCQgvFT95T1Tb7uPzAFMRAonGQny+7GW
	 62OL0rV7pCx5lFW2FtJe/2tATxBgjFxfM6pmKYuQPc9bDjtS6th2APegS57m+fdakfblZ
	 4EjBsTAnmCf6nKQra6+JxMj4Al0c2lptopw8wJq7QOq+bOKAmXRnQiq21DvlcxQe+xw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798772769;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=0Ks5Hpcdqd+yIysUabecoDu0fbRHHKsVWS7No6VGzHM=;
	b=5F6QiJGSCzxdLUhRgMDsLc+sqcLaTbg/DrLnITQCQKX2d99fPwL+i6QSpcDTh/STHUnY
	 WDpsgn/sVHV1CQ4WTysLSq3EZItz48/KbJt/6PCtVKSBzcbSO+JUi55V0nIDBoGSjOWmJ
	 uMKo5MtA29l1BHwUx4sjKtXXvTX2Ps4UZ6/iNrbjsZ54VYo6LgYkXOfb7/IfxW2D11Xjm
	 uOp6xcYtYRYeIjPbVFHhjQr/QAjTXcf6AcH8LOHL2lLz6m+uQcY+wyyxEq9vojRe94pAM
	 h+OjeE76EOUJpBwR27yXjGnqgKVN93uZy6K8otj4DaFcTe3czS3bb4I7F09scRIfZtw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=e+rGT2qE;
	arc=none smtp.remote-ip=209.85.128.44
Received: from mail-wm1-f44.google.com (mail-wm1-f44.google.com [209.85.128.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CC713606A31F
	for <linux-sound@vger.kernel.org>; Fri,  1 Jan 2027 03:06:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CC713606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=e+rGT2qE
Received: by mail-wm1-f44.google.com with SMTP id 5b1f17b1804b1-4bf4c2d96e1so3102775e9.3
        for <linux-sound@vger.kernel.org>; Thu, 31 Dec 2026 19:06:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798772767; x=1799377567; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=0Ks5Hpcdqd+yIysUabecoDu0fbRHHKsVWS7No6VGzHM=;
        b=e+rGT2qE9HEELdjLoL1kcb3+3kACbKPkTkb46Eu7uLX98vYtQRejjABPgmvOZ7SBzb
         xCzMxQg7NKVh+ZW1HKG38dB4kXyXl9r2m6L90Khy0FtLmWzKy4rh0rlUyGj/usT9/d7q
         asUjO0dAJHzsu7LK6YYmPbCiwtlH+S6Ggvjemw99STKpkqH5sHiCLzhl/HC9epmVqhqx
         tvhKZaJzaXbdG4k2vx/CUd8eh+IXM53StnkEvOlZI0MqA96p42kcrfT2x22DJJMwOyQ5
         3JkWKONr0RJmUTrp5h7wrv8dpD5Y3PFxDv1pJm7iVlE+gaMLaXx42qOVEIDpyDZPiZvC
         Ra1g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798772767; x=1799377567;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0Ks5Hpcdqd+yIysUabecoDu0fbRHHKsVWS7No6VGzHM=;
        b=Mav6orIP58T3VkNhZi6GhT7MxkfJW6mB3hTKfzilMmMRoUDduGzGbL5OlkiENc54WJ
         ITJkKWB+9US3NTt+8DTeC6tW/501c3D0XMS8V0Kdr0/jKE85bZr95M9eF2nCmwaT8p8o
         V8Q/0GdhMZbK/MD5Ji/Oh1xKlzACU5ymyxFY1F0DcrjLHFr/RqGqJfJhhg0khKl3zOs0
         cUYaJyvPQskwXD/KJHNAQt5eksum6Cjh0W5uPNWn8LEhtO9wN0gulSyyCvlY2zap+I8z
         Wjx/WQIMUPPcAgHbIg2QHLUDfzRYgVAbAqqwx5QDVankEBsl46fVkKX4T5+bFkksY27y
         ylpg==
X-Gm-Message-State: AB4q+uE6Ev3bbqY2uc0CSqYjcj4zqp+hwqUKItoKIUw1ZuzSh1YW17zl
	uBe+0XecbeYjA9I8BA9nxI379tb+erITh8xkQwrdhNl5rwqAaFljfklu
X-Gm-Gg: AZFdTZcLqH8tduWCJJyFA4atODIZzvgujXukeg7Rl8Tnrj1VWVQWhah/Kgm5kkD+nF7
	zDEIjWwkq2VTjy1UhbBh1aiXm+3zf8GVeovsi6hDqu5EwSXRwlxpaUapcTdHOfLrUphFYBjKHL7
	etORIfn2WksY8KBEfRzbwB1R7O8DGXrYVHIw+64iRooESQ0BLTSi7RIy+QFeRfVBi/PLEgZT72S
	ruxDtGGgdhzkGdr9AFRnSQzSjsorkhjMuaCJ1z/sP2gQdRPMi0XVOoYmgwq4FpMZq+3kMRVR7Lv
	zxr9B1JmIQMiQgqFitR1scTMVL07ZhnPmb6s+27q62dsM0QjrHyj0IeKk6gNXD3cGmq/JMJOTBI
	FKdeiQn2VTfapNTc766GAqxkhE3BZ4myEUUCq6vO2H7k2MtlEAeJtlUXDqAmk+i7K0zy5qL/18w
	SjZpkeEob7805n28uYLKdpk1iOgQ0QAIGVAWBoxCMNTu14wndR/5c9AYDZ/dNFG4RlvQZXpaAky
	9YVVvLN/pTfF8FoDZcZXBxtPThzlY+3rf4l2IC4glouQH33SNmLItBNvtmtT+q8WX/ZY2Zn1EMJ
	6rVzQ5uLoPMn4CtREneHjkMm8PztYm7PAu4zPQXtcgcrfSLo0esIa30JfjG0zo6TIgmwxUELtDf
	HMRmUzR7b+bSgId7j1G0F
X-Received: by 2002:a05:600c:4e54:b0:4bd:c354:387f with SMTP id 5b1f17b1804b1-4bdcf8be555mr471704015e9.27.1798772767035;
        Thu, 31 Dec 2026 19:06:07 -0800 (PST)
Received: from fedora.customer.ask4.lan ([31.205.24.31])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae2f8c51sm1008959635e9.6.2026.12.31.19.06.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 19:06:06 -0800 (PST)
From: Jonathan Zwierlein <jonathanzwierlein@gmail.com>
To: perex@perex.cz,
	tiwai@suse.com
Cc: linux-sound@vger.kernel.org,
	Jonathan Zwierlein <jonathanzwierlein@gmail.com>
Subject: [PATCH v2] ALSA: hda/realtek: Enable mute LED on HP Pavilion Gaming Laptop 15-ec2xxx
Date: Fri,  1 Jan 2027 03:04:56 +0000
Message-ID: <20270101030455.15592-2-jonathanzwierlein@gmail.com>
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

Enable the speaker mute LED on this model by setting the
ALC245_FIXUP_HP_MUTE_LED_V2_COEFBIT quirk.

Tested on an HP Pavilion Gaming Laptop 15-ec2xxx.

Signed-off-by: Jonathan Zwierlein <jonathanzwierlein@gmail.com>
---

Changes since v1:
* reuse ALC245_FIXUP_HP_MUTE_LED_V2_COEFBIT instead of creating
ALC285_FIXUP_HP_MUTE_LED_COEFBIT in order to not introduce
redundant code as recommended by Sashiko
---
 sound/hda/codecs/realtek/alc269.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/sound/hda/codecs/realtek/alc269.c b/sound/hda/codecs/realtek/alc269.c
index 4c0da98cfe42..d8012dd842fe 100644
--- a/sound/hda/codecs/realtek/alc269.c
+++ b/sound/hda/codecs/realtek/alc269.c
@@ -8129,6 +8129,7 @@ static const struct hda_quirk alc269_fixup_tbl[] = {
 	SND_PCI_QUIRK(0x103c, 0x88d0, "HP Pavilion 15-eh1xxx (mainboard 88D0)", ALC287_FIXUP_HP_GPIO_LED),
 	SND_PCI_QUIRK(0x103c, 0x88d1, "HP Pavilion 15-eh1xxx (mainboard 88D1)", ALC245_FIXUP_HP_MUTE_LED_V1_COEFBIT),
 	SND_PCI_QUIRK(0x103c, 0x88dd, "HP Pavilion 15z-ec200", ALC285_FIXUP_HP_MUTE_LED),
+	SND_PCI_QUIRK(0x103c, 0x88de, "HP Pavilion Gaming Laptop 15-ec2xxx", ALC245_FIXUP_HP_MUTE_LED_V2_COEFBIT),
 	SND_PCI_QUIRK(0x103c, 0x88e5, "HP Pavilion Gaming 15 dk-2xxx",
 		      ALC245_FIXUP_HP_MUTE_LED_COEFBIT),
 	SND_PCI_QUIRK(0x103c, 0x88eb, "HP Victus 16-e0xxx", ALC245_FIXUP_HP_MUTE_LED_V2_COEFBIT),
-- 
2.98.0


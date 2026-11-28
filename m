Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795899520;
	b=DvUtKO/g5hyHTGomSsldDbBaFnclVdC8s6Lp4V7c0IGnsqlwMSmm6054PZpJ7aevasMz
	 1lu33iQEabH3RrxJ9IDIzTwltCwzmtnDT/MbC/DxI3dVD9DrJhiYzqj8BNSsjIxOOo83d
	 nga6WT5UzlZdQAhdJ/HPjW+21bFrwIWpbrisVA2VmitHPZdRU/z81BxqEUVnoTfsQf+/1
	 187Y/UuMu9289lqdtHv7jih4ZTDJKQXMR6wOf63HiVP7V0RZOL2BE8KsAHMFMeMMhc1W6
	 z1IHKhx37CVLW77QtiJhul2XPi/aRxwx8AGF77J14sPs2hC22M4/1T4W9jKmpF9nUCA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795899520;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=ohRDh/2fp0FX1M/o/ica+zPbrZ3EdZVD4DzgTrFJ5MY=;
	b=Zd9AfeMWXIUALOZA56C1FHOhhgQJHbL1O6IAOEJmPUziShrvlBHJak5YNKi7XDE7nv2t
	 SsTrio38HPqJoBI9KiZf8Xv5QSN7YNu/hxKWACQJcYFzGcacgnm5QvnOxbVzaczrYU52d
	 Y8I63hd16cmrbgaJOeLJ+Xxq9jdyws7wcB7CQICS0c+5/Nu3yAIqPLRlrwEt400/JM49M
	 jqCzr9TrXPetXiMyNBULpyECWi0ACHoDXCa2rloq5uMP0FywtZO5Ed9Cku5Bx0t+y9Xm8
	 xM6Lv6JIwJfcsS+tBSOu2YSHqv1gVd7ONdlWqHvgRcs1WHzu773iZ3H7byQfC+QwHOA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xCYPBmXI;
	arc=none smtp.remote-ip=209.85.221.49
Received: from mail-wr1-f49.google.com (mail-wr1-f49.google.com [209.85.221.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7DE83606A321
	for <linux-sound@vger.kernel.org>; Sat, 28 Nov 2026 20:58:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7DE83606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xCYPBmXI
Received: by mail-wr1-f49.google.com with SMTP id ffacd0b85a97d-4a42b34e930so8087104f8f.2
        for <linux-sound@vger.kernel.org>; Sat, 28 Nov 2026 12:58:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795899519; x=1796504319; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=ohRDh/2fp0FX1M/o/ica+zPbrZ3EdZVD4DzgTrFJ5MY=;
        b=xCYPBmXIrTV6RqiPulaABLpStQC+BIQ1p6RePTPD1FpvXQkh9KY+7uZL5IHLtr0XF/
         sUKkhGCHMnST9ECeMQW/BeSdU4ROTGY4BKL36nIGe6+tQp3MFj+RyxCWqj4EClENEJy/
         LmH9kDFkfYHv9dQC2kfeu6xPuwINkAfjvmaiNQk+N4GRrgloWVGbm5cIFWaEXV5BWHQW
         q4aOWF2x33McwMsC4p7Y5WTamfO25zUBlvL7e2dfKutkpJkrQ9T237MnuVxjDLRFxxGd
         fqg0YJxkd9nmjn1b5s9J49HuX2pSLon37F0l0E3lDEZpoqdrgFEveFpue8lllqbC9+vW
         AM1Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795899519; x=1796504319;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ohRDh/2fp0FX1M/o/ica+zPbrZ3EdZVD4DzgTrFJ5MY=;
        b=KoHTvoNln3eZVQs1XSxoSZy1srx6QHOHPP7ze3JcjJ33+ZFgU2/pskv1II745Wcl8v
         iDwBzyfIOJJ4HKMM8+Vra5d8QaxmWg1jvdTzBYgqbVkW7921l8EOF9r5tYx0Xq+Vv7wH
         LwE1Z91VQkJswk2CqF68gi4LBqVeu/9ZFzrShhI7Spm7McrEgkLPzdcGIsJquaPwTtCD
         YrEZQxFkFPs+M54OtX176Cbwt+6JuT9NI6Vl+JidcU4sbzSt0RYKE7zbA2jDhZOntK79
         XRV6jnqbT/5xg79OjHEStEe2Mp7AUku7Bc4aiVLsn2Qp7UNtd8yqOxLYwK5UO+gdO5B0
         FgQw==
X-Gm-Message-State: APuU4Z9Vvmv8M0O9ow78SKfHPskw9HsaH7pchzFOufteZS7KPJWOW+UB
	rcV1ljU8jC6u1NEekLIuJInY8e3aAwCdlMpu8S4jR5FkIhl9alwHl57aIhZDtbXc
X-Gm-Gg: AZFdTZeXi1VYge2JfjCRgO/tlTpfH3vzjFoFVR0h2HXK77ppMdSWYPcTiqXNPhsqvTs
	gXXKHHy/Rk/Kwrqtdvd/h5Lj9gAxuhQ1mpA+Fyj8jsoeHUqUj78/0CHM9SqW/EOx1t2ce7Oz2ym
	x0y09acWPijyT3C6C46i7/eb5tCZ4YMqSN+KNXr7OoEibnh/q5oywHDFFbj0dgtC03lmBlDi9Ho
	h84hUAAbiHlUKY5PWV2y3LppGI6eCA6yBOWuVJmNcr666yZ5WmBQ1d+UhCsu3LHla1gIZ4RMOoq
	bIgfGRejc+2+bDj610mcT/pKfJa2NJ+dfpdbURCfuBgFmpaxeNtF5BfGpSieAn1IWi0qRLPv3dw
	lMHaiX4Vmlj8b9ILQlnNU2CeZ4KtStT6AVt1rm+X1g3J/Lqyw+VpnxBS0Ai/KklyB98DnhTsel9
	dk7xeEb8X5+BskJCywwghHuqVY/e+77R/dj5RYHUPy9CcQHLiPEzmQRXwM2rBqiXiQ8orCkIIbN
	0cwumdmH+54GrEQlND0i91cPJObyHQDs8l0/MMUDoP5d5wuGXtr84d6iPNdtrMP0xSIv57iStAD
	pHnFofMK1Vnn1fon5HAgoQyNzGfOYrBf3RWd
X-Received: by 2002:a5d:5846:0:b0:4b5:fdc3:33ca with SMTP id ffacd0b85a97d-4b5fdc33455mr35249632f8f.32.1795899518885;
        Sat, 28 Nov 2026 12:58:38 -0800 (PST)
Received: from fedora ([2a0c:5a83:4109:1b00:fd92:c2e8:1f4d:3b80])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6c340df4sm62953630f8f.55.2026.11.28.12.58.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 28 Nov 2026 12:58:38 -0800 (PST)
From: Juan Raul Rodriguez Gil <jrodriiguezgmaker@gmail.com>
To: Vijendar Mukunda <Vijendar.Mukunda@amd.com>,
	Mark Brown <broonie@kernel.org>
Cc: linux-sound@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Juan Raul Rodriguez Gil <jrodriiguezgmaker@gmail.com>
Subject: [PATCH] ASoC: amd: yc: Add DMI quirk for MSI Crosshair A16 HX D8WGKG
Date: Sat, 28 Nov 2026 21:58:32 +0100
Message-ID: <20261128205832.18165-1-jrodriiguezgmaker@gmail.com>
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

Add DMI quirk entry for MSI Crosshair A16 HX D8WGKG (MS-15PL) to enable
the internal digital microphone (DMIC) on the AMD Audio Coprocessor.

Cc: stable@vger.kernel.org
Signed-off-by: Juan Raul Rodriguez Gil <jrodriiguezgmaker@gmail.com>
---
 sound/soc/amd/yc/acp6x-mach.c | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/sound/soc/amd/yc/acp6x-mach.c b/sound/soc/amd/yc/acp6x-mach.c
index 1a2b3c4d5e6f..7a8b9c0d1e2f 100644
--- a/sound/soc/amd/yc/acp6x-mach.c
+++ b/sound/soc/amd/yc/acp6x-mach.c
@@ -485,6 +485,13 @@ static const struct dmi_system_id yc_acp_quirk_table[] = {
 			DMI_MATCH(DMI_PRODUCT_NAME, "Crosshair A16 HX D7WFKG"),
 		}
 	},
+	{
+		.driver_data = &acp6x_card,
+		.matches = {
+			DMI_MATCH(DMI_SYS_VENDOR, "Micro-Star International Co., Ltd."),
+			DMI_MATCH(DMI_PRODUCT_NAME, "Crosshair A16 HX D8WGKG"),
+		}
+	},
 	{
 		.driver_data = &acp6x_card,
 		.matches = {
 			DMI_MATCH(DMI_SYS_VENDOR, "Micro-Star International Co., Ltd."),
 			DMI_MATCH(DMI_PRODUCT_NAME, "Raider A18 HX A7VHG"),
-- 
2.53.0

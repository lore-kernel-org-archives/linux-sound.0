Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797247623;
	b=vCQzivyhvMSxvSK2M4uXFI08Q4Gim9KTbX11fp+QaLGxOrGzI1Ytv9r4gQhV4HC15OWc
	 kAW1UjRym06N9dCPX4SiURWtMoWwF8ACDWsjdgs82BF234dn7wCwWZ71Q9OcJXgEq4R45
	 wBrvRJr8HoaJHM6dMIJXnWPMrGADnWyMRAXAynWk0Ji5jaRnVLmT2kGAVvD3OTnSL6oip
	 VY67i9rarUvRVVTomup/E3TQgqhj6221C36b6b+xqnOrmEwKgrbeZIbwO97o0Ab+VJ1Jc
	 b2er2LvR8iSUyTqzwuK/y85UPlaww2lcQGPpIfwAd3WKUQC8zGJEtIGKCxgqIgKuS8Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797247623;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=GF951xTPH6rhn/zWaWXb7RdOYW4l9RLkacg4/gDBZIE=;
	b=u8EdId2p6Y7Qfge90Ig5jSqZVOZqeuou/cKDV6DnzumBNP75tP1vDvnArd3leXn0duqX
	 xVQe/o1X+/C2OpJZBqwX3jclLscEZApjQCY3ulV10kzWHzijNVWCOzH76brOHR2SMrOZa
	 F/ujR2NdR8vNYgSdJjierekDBFHCHNlxdjjD23NUOUOop952cQy2Npxn/Lwx6syDKlS98
	 XpnRQsX1hb32mzB1rxNCgUDA3tpxFX5y/SyxwAIogMay9sYVuobPZ4o5K0ERvTT/y8+0b
	 PQIsGnC3Gp8IYsdC04UW0vvq6cR0IsHKmrzP18W2NQP+h3j8yY408auM7VBIjJYlcpw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="Lf/tzmq4";
	arc=none smtp.remote-ip=209.85.210.180
Received: from mail-pf1-f180.google.com (mail-pf1-f180.google.com [209.85.210.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B6C9F606A682
	for <linux-sound@vger.kernel.org>; Mon, 14 Dec 2026 11:27:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B6C9F606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Lf/tzmq4
Received: by mail-pf1-f180.google.com with SMTP id d2e1a72fcca58-8e1602a5d15so1471705b3a.2
        for <linux-sound@vger.kernel.org>; Mon, 14 Dec 2026 03:27:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797247621; x=1797852421; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=GF951xTPH6rhn/zWaWXb7RdOYW4l9RLkacg4/gDBZIE=;
        b=Lf/tzmq4wd1F+bkH4+wH6xPauhDCCPh23zzg/m6lJ0BhnrLfQkVaz8pktovrYSQlGB
         jJH+z4Ry2OH2yXH8/jTneZJcM8R+G5qTiI49BYsnL5yALQnUjVXrrrw7B/vfrB/eEFe6
         T/TmMMLSMoHUwhggZGo4DDfRbxtSQGgRfK/74XE5mF+vH7RJcfvgjjt3t8j1Bm7oWH6B
         Wbx0A7z9WsrO/DCF8gfdA1+IA5xpdroZzcbq7spTG9cA3/gPUeXJZJFmDepS5O4GAKId
         zucXGeU4Q/M73fZWBxJMEaVADFJL1euJ15c/jQySyX0pxLR8HNWG6mzwCXzOkF1vxLna
         z5HA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797247621; x=1797852421;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=GF951xTPH6rhn/zWaWXb7RdOYW4l9RLkacg4/gDBZIE=;
        b=fUWpw3Mg4dX3zBG8Rsg5fKOZ7f7P5S36Aqc95Bb4XhwmutiSDjA432lFQzTmFL2a98
         RnWJjlT1xaSz2hZ1aFi51Yx1JLQUbpd3lxfL5iQybtjKSJ//nLOnksJaNYMxebQwpISq
         AwKfLgMd4IvY1BxBrEeu4uFurv5Rc/XCokoqc3A5pfRjaW8HZKQPZ9gov4jef4FYdrdi
         +EdUu+GKFp3bPQVcbft/o1L7RQ5rSLJsXOjlb3YNYfYYoyx7QNWuH9VGpQrVHd5pEWrC
         92NU92lTvI5pMhdBImfIgTdMx4yc4fU/qgl4sTjl0iWtHDXjpcnUVTyyqG0i3c4aABYR
         HdEA==
X-Forwarded-Encrypted: i=1; AL+hErFJX1++qPvxyCsn1+H28NUa2Uyr+Cjl6KC33JfcwsKn8G8FgjdHrxvZu5dG9H/7YaSkGQhx22iD0CzzMw==@vger.kernel.org
X-Gm-Message-State: AB4q+uH1v6naKawUzBpwsvgkUhn1QdLBOf70fXDbZiDQ3rO3A6j31EoN
	t2dInHlt6AB5dKT4OYMPMyIOqNXhAB+olR/b5rwVfNvHvayPzoDQ0zMT
X-Gm-Gg: AZFdTZfxqi6wisLyMqEFfRHUdXWrE8r1fg/hzNNr4neFZ5X8EEXBlYNXZWczrJ7W4UH
	QISR8Oy6wh9U8hgfH0hPvPUKsIjjNHXEK4wsGjNP/kBncrTudtmg51y9cEPt3RTOtPqCwV+IGyY
	ddjv69UP4tytM5evT7mN06ByMASHWzZa91B5SrTkECqKOCEeQsZwzWrpknD79E7NzwEe/VZ8LdO
	O84ZPjYw91pbSwGqZDNNYrRPZDteL60q4bV+BKEv6T9x7fzqkeUuDQXqz1wykEs+mQ8I2dHYlq2
	kI0Xa2i+P5AvijfvL3oNudMhY1kLjWtiBodUnDWO80Sqbiicief+KebTugE7HR1gYLg7Cy/E6MH
	ycm0JMEbjCDIvPwy8juPGLcSn053ZgrNI0i1fhQkVyCIxDk/c3LU4mCcuD8voapA6JnrbTavy3w
	XTA0djiyj6AkgfrqLo4LuR5jOTv8auh21y1WIXqQlqYjS69PVK1DR7w344CVuV5Qx6Zn6AdCL9d
	qRfcvdD0WAn4YaQ3GPXMaQtwCrHviRrWIyvqvgYkiIR5WC3IsFdrAmC36zAHr8s/49Awm9hA/5o
	YQIfkYRwvoV2HMD6A6gT8aQhbkimMshPtjBIa9Z3uICmLWZA1GScfgqgxuFMPHaF0hOMsKdOL8e
	y7Dr6272qYaWy5O9D/rLbe4mGdDPinrnrRZc0p802Ye+g
X-Received: by 2002:a05:6a00:ba02:b0:8e0:bb65:66fc with SMTP id d2e1a72fcca58-8e981d21482mr4458827b3a.4.1797247621051;
        Mon, 14 Dec 2026 03:27:01 -0800 (PST)
Received: from phuc-desktop.. ([183.91.15.56])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ea422ff814sm3356527b3a.8.2026.12.14.03.26.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 03:27:00 -0800 (PST)
From: phucduc.bui@gmail.com
To: Mark Brown <broonie@kernel.org>,
	Nicolas Frattaroli <nicolas.frattaroli@collabora.com>,
	Heiko Stuebner <heiko@sntech.de>,
	linux-rockchip@lists.infradead.org
Cc: Liam Girdwood <lgirdwood@gmail.com>,
	Jaroslav Kysela <perex@perex.cz>,
	Takashi Iwai <tiwai@suse.com>,
	linux-sound@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	bui duc phuc <phucduc.bui@gmail.com>
Subject: [PATCH 1/3] ASoC: rockchip: rockchip_sai: Hold a runtime PM reference in IRQ handlers
Date: Mon, 14 Dec 2026 18:26:38 +0700
Message-ID: <20261214112640.532744-2-phucduc.bui@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261214112640.532744-1-phucduc.bui@gmail.com>
References: <20261214112640.532744-1-phucduc.bui@gmail.com>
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

From: bui duc phuc <phucduc.bui@gmail.com>

The SAI IRQ are shared, so the handlers may run while the device
is runtime suspended, when the regmap is cache-only.

Take a runtime PM reference with pm_runtime_get_if_active() in
handler and return IRQ_NONE if the device is not active. This also
prevents the device from suspending while a handler is running.

Tested-by: bui duc phuc <phucduc.bui@gmail.com>
Signed-off-by: bui duc phuc <phucduc.bui@gmail.com>
---
 sound/soc/rockchip/rockchip_sai.c | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/sound/soc/rockchip/rockchip_sai.c b/sound/soc/rockchip/rockchip_sai.c
index 866b68cc706c..d3f7ecb4ed92 100644
--- a/sound/soc/rockchip/rockchip_sai.c
+++ b/sound/soc/rockchip/rockchip_sai.c
@@ -1353,6 +1353,11 @@ static irqreturn_t rockchip_sai_isr(int irq, void *devid)
 	struct rk_sai_dev *sai = (struct rk_sai_dev *)devid;
 	struct snd_pcm_substream *substream;
 	u32 val;
+	int pm_ret;
+
+	pm_ret = pm_runtime_get_if_active(sai->dev);
+	if (IS_ENABLED(CONFIG_PM) && pm_ret <= 0)
+		return IRQ_NONE;
 
 	regmap_read(sai->regmap, SAI_INTSR, &val);
 	if (val & SAI_INTSR_TXUI_ACT) {
@@ -1397,6 +1402,9 @@ static irqreturn_t rockchip_sai_isr(int irq, void *devid)
 				   SAI_INTCR_FSLOST(0));
 	}
 
+	if (pm_ret > 0)
+		pm_runtime_put(sai->dev);
+
 	return IRQ_HANDLED;
 }
 
-- 
2.43.0


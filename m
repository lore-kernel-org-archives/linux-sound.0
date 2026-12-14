Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797247632;
	b=cuo6A1mR4Jon8CymEbXoPxYC8ECr7GhKUqtp1J38yC4vo6XKb+mIYIItWtCaWH5KV30I
	 ASyTDzPp0OSU73P2+033EsV6SXPhpND/cnTW/GU/kVTFD/25pXlB99Ypj5B5XkXRmupYZ
	 SdoXm0aGP1a0TYH6ugQwVnBpEyNfpFKIg1BXVrdGmQFzlNkCSBcLiyf6M9qQuYM4BtDLu
	 0cIjIbUNaweuIVMGt/XlBsPoo/jnRMVkDXS2KP7crXyTc4bR2R695W/NkLjDoQwWDGQTT
	 Uww+QrqWi1/S5vkTbT46Kf7B0aOrVqlmEaTAI0M0oomnLO4vy2Y94EKF2wWtxlb9FyQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797247632;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=3OAL0vP6WELgquyy2e9mUmHLyj+6NwikvrHFpd7ml4M=;
	b=HAdahzGK8Edmlp/8Cv75krdT1uNpMAxyCKhAX91c3gSoXpdM8LUZRc2rrRly3crg+l0+
	 Bd146nq8QNe5JYTj4CibMaX0G2GxTuBTgB4r4RYgkFnOodsQFpIbnoogALVmryFegWvlE
	 NhkqPr+vbZE+c4UCH48cRMtpoNcTpNJ24vzg/xZQSQFOGMYB8+5X5UcJCAPmKmuXPfo3z
	 uZ0R7OL0WahZvqNYhu7tkUcuPbfmvcIfbIWGSe2g9mQTRN5iTJZphhpuPxdpBqgJrdhrP
	 vDFyHkaycwZIOrF0w4B5AGwGW6/fNRR0H7oR12XxTizzHcN8UaGMA/KZTqmSFornubg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VWxNgQBe;
	arc=none smtp.remote-ip=209.85.210.173
Received: from mail-pf1-f173.google.com (mail-pf1-f173.google.com [209.85.210.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DA3D8606A697
	for <linux-sound@vger.kernel.org>; Mon, 14 Dec 2026 11:27:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DA3D8606A697
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VWxNgQBe
Received: by mail-pf1-f173.google.com with SMTP id d2e1a72fcca58-8dc85e3adb1so1406140b3a.0
        for <linux-sound@vger.kernel.org>; Mon, 14 Dec 2026 03:27:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797247631; x=1797852431; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3OAL0vP6WELgquyy2e9mUmHLyj+6NwikvrHFpd7ml4M=;
        b=VWxNgQBezAgjI79mbwtyiEAbCUT8GSRxPQ9FDNAUJWB1XXvSJWMSr+qswUBXBemz3v
         JfLaIXsUyr6oouFlMs1l66grQmpKX1QOOLaRyr4RQW8WTbHwdS31llmOsFLXGrtBOS/v
         FmtGlvXeTZWdur3/FCzQrE6r3i5Q16KVwZzGtMbVQqdBBdcMozV+UtH0DaOm4gORHf7n
         Qu6KM1VfRIdjJkfZNsE+AwvT7JywU8yHYKiETlRb9DhCpjGixNa08xsme1fcNIIKo2dy
         TfLw3yHaZak0mGOd/wLTz6+/L3l1SeRxCJSliK3O/oddMMDWdWBmP464Dc4Lp7+WDiAQ
         5f2Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797247631; x=1797852431;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=3OAL0vP6WELgquyy2e9mUmHLyj+6NwikvrHFpd7ml4M=;
        b=ds7SjH7xafBkbR7bjhlZVjcS3w4ekZdBPnfLCndkwdPrQx2tGoKYrSU+HEU6/nbJbZ
         aBwVyiQMVpgO5uC25DtuQXp1pUfcnjPrBpaTp7/OQ/qTBq3okewestA0Qqe6+lt2rwxH
         qnUvTsphbv4RhGDciaDcTHb5BzZbSK579Cqu2pqUsjjMaPrGIrnjqKd+sRS/p3EBAfmK
         TfecGczhFnHb59CWxD39hf6tgCs8kHmiUijOgVqCVNeeq5v/70BJyuk9vpY0LzWSzD+X
         U4wK016cuzLKatsNWS7JwRXZCAnbXPEHkNxy6/qjccGgTDfILT/SAZ31PWu5CZ34dEvD
         bhNw==
X-Forwarded-Encrypted: i=1; AL+hErGPimPXdeoSZdpiyVZqU9wah3t+7E9pGH4aJYzMOnEgjCAqsl41gfODePpBA8016p1lphRScHuFzaoDWQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uGs23QS7nVOB6m5wC79X7m0rw9TDdRiHjNqwXusPj82zgM7zxVe
	rBTTwD713n1QGA3zBGBX4vMNOhEbXdVMdm/Dq0ilFEYLbMCBzDq8IgGt
X-Gm-Gg: AZFdTZe2FPYOboMPNhsCBP7bHdHKOpx9X9hpZF5HowogqigoviqzZVx3k20Np4DIDlR
	6WOh0Xq5WCEeEBGJuFiTpzOOT86Du6zqzqawSJkOaZ+xVLhMs4C7V2IJYg2fAmhiEDcZ9COlcEI
	jIw2FXRNZ2uegxW63Zcx6Y9sjtaLCpkQQay6U/BLeaK+DaAiMOSYfn9MA8vOVMHZOyn2oyQS+lw
	NT908EANFRjhVL6mlnHchCKP8Ovns1TIt4yERn6+W70usYKQJcENqfdjNCe+xSa3RJUBbbDbe+9
	h72c+Cg88X3n/ZEbj6Uhy54HbbswqJj8/aWaka+DNdj/LyjHNScRK3rplpzvWCFMl+cKPAF3j6C
	r2muc7KkRgR1mcqXK3XmTs/7jvWuALadvl9HQEAD2SAqnoHfZCO6UmT8PL0+GB+wJAr7dAfX9Xv
	HmBXvbjLJS2aD6hiojO1FzQEdzIYtSSgSxGP7/H5LX4z5vfpts5paVmfndflIEzG9FMD8XSZS3Y
	wMX7DAsKz4pojXCy14dBWg1v2NsqX+OV3fI0qcUGQh1pxWH63Uiw0wjQ9boCc6spMf45+VTJw/a
	VuaXo08MVSI+Rr1+DOj5MQ9k1DFdgkBkeCMNgWRc5uXPKIXa/6FX+lbiVco0sv50dDCUm8N1bGb
	Wrpm20jr+IhpWCf4mdgvnWBEI6MBKvr+YEfoygbB0rCe4
X-Received: by 2002:a05:6a00:14d3:b0:8e0:b503:ad94 with SMTP id d2e1a72fcca58-8e9e8098d9cmr4195126b3a.1.1797247631136;
        Mon, 14 Dec 2026 03:27:11 -0800 (PST)
Received: from phuc-desktop.. ([183.91.15.56])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ea422ff814sm3356527b3a.8.2026.12.14.03.27.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 03:27:10 -0800 (PST)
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
Subject: [PATCH 3/3] ASoC: rockchip: rockchip_sai: Propagate optional IRQ lookup errors
Date: Mon, 14 Dec 2026 18:26:40 +0700
Message-ID: <20261214112640.532744-4-phucduc.bui@gmail.com>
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

platform_get_irq_optional() can return errors other than
-EPROBE_DEFER. Propagate these errors instead of silently
continuing, while treating -ENXIO as the absence of an IRQ.

Tested-by: bui duc phuc <phucduc.bui@gmail.com>
Signed-off-by: bui duc phuc <phucduc.bui@gmail.com>
---
 sound/soc/rockchip/rockchip_sai.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/sound/soc/rockchip/rockchip_sai.c b/sound/soc/rockchip/rockchip_sai.c
index afe779036765..0c0c77ffd45e 100644
--- a/sound/soc/rockchip/rockchip_sai.c
+++ b/sound/soc/rockchip/rockchip_sai.c
@@ -1459,7 +1459,7 @@ static int rockchip_sai_probe(struct platform_device *pdev)
 				     "Failed to initialize regmap\n");
 
 	irq = platform_get_irq_optional(pdev, 0);
-	if (irq == -EPROBE_DEFER)
+	if (irq < 0 && irq != -ENXIO)
 		return irq;
 
 	sai->mclk = devm_clk_get(&pdev->dev, "mclk");
-- 
2.43.0


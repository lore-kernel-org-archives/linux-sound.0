Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797466273;
	b=F9vHscZHvQiFsAcSqT5bDZ8XvxOK+QVtld+a8uoF7QTshF9Ce3wCeVcHIyncD7QOZU6h
	 IJtmjWq0wjtXAZ/mv9mtOoO1XLlKw8zGZMlAzOlffGN0tvX7VJHrAs6wVVkUYXlAL25HX
	 gdU0Uzylxt8JShgVT/LdmSt7uEDOt1WRMDJvyDhCF8/6LuWFEDyOE/AD7R3woP/Le08Qn
	 Pfp5zktuQ6cR2gTVweCWGkgMO8spEjNiUqEXVAGewOQ24LyjWEdFpipUH1J8dDKZDblxq
	 68kWxU1z0taa+4ubuOENtMY181SBcfxEjXMnMtFFmi+eq0orzs/EwRQ3PPNXWjYqNxA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797466273;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=d/DNfBA5Fh4BXeh5vtryxiqh4fHckeMgaERzK9jivn4=;
	b=PrKeG4xK2jbrT3FgcLwBKJnV7AZfDqNn+9rU9ijXwVe8nEA0j6bfuqHS38oI4ysBG25T
	 OOoiu0xMjfO/T2KT9UflwG5/chb1BhXJ2PGNip6pV3UzsY/3N92P+F8sZ5ukqb1lWfEch
	 wuF9oUQ0bzmuqbU1TX0bjV/VzukrNG4c7EOQ0rtXCpMGb+ADltUYnxSB/Ep7dk/JhDOMc
	 xCO/vnZvr2rTfD7wZiTWFGcNHeO0vZCjeJjihQHzUDXtbcHMb0LM9qeSGkVyvvgxRI46N
	 cRYNQs28T+3XLPdHOku8or2mAe/SyPrCatqy27sP6BtTbWXE951dcPxX3fJI1hY1qGg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gcUua+Nn;
	arc=none smtp.remote-ip=209.85.214.172
Received: from mail-pl1-f172.google.com (mail-pl1-f172.google.com [209.85.214.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9BEA2606A327
	for <linux-sound@vger.kernel.org>; Thu, 17 Dec 2026 00:11:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9BEA2606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gcUua+Nn
Received: by mail-pl1-f172.google.com with SMTP id d9443c01a7336-2f04bea9a93so1406735ad.3
        for <linux-sound@vger.kernel.org>; Wed, 16 Dec 2026 16:11:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797466272; x=1798071072; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=d/DNfBA5Fh4BXeh5vtryxiqh4fHckeMgaERzK9jivn4=;
        b=gcUua+Nn6DKdclglCC5r48MtUoYNN6LbItYPgZLvrEC71IquYB7Ve/DvJod8va9062
         YLYFqXMQFghJy0GPKqP5OLb+T1729xSAWoNKl++vGUhPerM8R2K5U7K+g/Xvo+VWaYlt
         bCs3xR2vw/6eLIhlNh/K7NtKDTYgdOQy+91YMHbdwgCuNwqYVHJCxcyUZSiaj5Gzj/4u
         FoS9a/KaPW+Vo1RR9LiWcVVGsBydFteJNCJQKuol1HpBVqd9On8oXY7dAGyR/zfye7cC
         g8zWXHk+zpsv3i2YHpbVKbISV0lWjHoHK0fv/rL5Eykv2hTGDVcQ7qe8knAYAZ0wTOQf
         VkaA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797466272; x=1798071072;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=d/DNfBA5Fh4BXeh5vtryxiqh4fHckeMgaERzK9jivn4=;
        b=P6RL2PnhahwMrVmpdFJbFntXZwvU8r5Qu3stEdbP0K4edtxbfoARcuZaRA/behdGTx
         An+FKX2Ut7Dzlvm14E0odAhdk4fgeZ/eXZv9gWPJH1i97FBHUTVG18BZ3BakJWjjdy6S
         id7gUN3ETI12rDd5GAojsJJth+AB9eNRnMaEsNxvG0QQr2nYrPaTHXuMuW1h5N02HJbk
         OnT2+Y/igXBozpZdHM64An9Tz8eH6A+qsKVnhTHxy/e99CbdfenJisTUS9RMB0xdYGov
         1ziBmWLuAfPDeyLKildecWzOo4ujQGtrNtI6mNytdGfWVXMaiAF7jFLSH1r7nsbx/l8Y
         hYdg==
X-Forwarded-Encrypted: i=1; AL+hErFQY0AMNHiOKPKNY6bITLxYn4ogL7BuOiboVbb6/S1wLmMD7P8CTYVpofMf1WqJEHLyneJv+UUhIGqM6g==@vger.kernel.org
X-Gm-Message-State: AB4q+uGPPzSbfvdevN9vCGcGNBV2kEtEJkpCCVTrBafyVXoNznpyh5Sn
	jrBq6IMGytlartM1M9QSxWBA/ppOkIF+QOAg+JDS9qjw+A7YBBRYwe2a
X-Gm-Gg: AZFdTZeW/PL250JFwPlYBmk7W+Qqnma22+ihhXyYuXK1l+LCVJNK4U6x6RhQRQBIJg2
	YyYHjIRYupkNcB8cEQGPUC5pxB47d5xj8eTmDmFnjZx7Eil8JTE+x7ksU5kgDmVjHVXTpUZZWg6
	uX7qslRe3zYGyB5KfmRbnFpDCCXo+MI6SaC4jG23wgUPUi4k99gTrMq7ZdBHNo/1WQ9M4LNmfKh
	MGxoCfZ+bWcGociGcpqxgnwvkOyxhUjyzv4gV+Lsp2yDLTPpiiXrYXuSnkaMpwD08sn5bJEEdHP
	i2cPBs6Tr1KvxcDe2XAFafhoXZag22NtKOkiX6UxzGxK8fd+Mvhr6wc6JxuPw24+xSGoyN/gBHH
	MSm1KZYrw6jkGhtlnf1VoZwpttS30Kp+8YEkQ4ZwxB7qT3ZsFT9pGckMElgXUoH0Heyx6Pig+XX
	MJQWJS/vksXGAxTnK7KWZ0Yz3M0YQqVu5Lad3nv222Gs+OIMZoJDbL/w+4HreWLaY3Vd2oCJEtY
	c/NGtuGADBNBvUl+x56rL1IUTRPqozh5rB6Y4C5wTIagvF9OIF2FlC2imHZq+p5JbtyJtzkx4Ay
	eKhYrtnwDEjbGaUwA4J0GgmH3ARY8rCpHnCP7+8/aFhHL3CkbUXcqcpuypIL0EeuQH09vESVCs0
	L+KZibrMnJMf3aGJe1BItSLyGb86kG767kohI+/vI1PWlLo84symK2A6mKUhpSKDsAnRyhn2IxR
	5Fty2IRxfWVxl2sGpBPQGt6FOHqis=
X-Received: by 2002:a17:902:fd83:b0:2f5:3364:7270 with SMTP id d9443c01a7336-2f548cc7b6fmr1152565ad.41.1797466271902;
        Wed, 16 Dec 2026 16:11:11 -0800 (PST)
Received: from localhost.localdomain ([2001:ee0:8204:a678:cc19:40b8:6400:d405])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f54078ff43sm4516735ad.18.2026.12.16.16.11.07
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 16 Dec 2026 16:11:11 -0800 (PST)
From: phucduc.bui@gmail.com
To: Mark Brown <broonie@kernel.org>,
	Shengjiu Wang <shengjiu.wang@nxp.com>,
	Xiubo Li <Xiubo.Lee@gmail.com>
Cc: Liam Girdwood <lgirdwood@gmail.com>,
	Jaroslav Kysela <perex@perex.cz>,
	Takashi Iwai <tiwai@suse.com>,
	Shengjiu Wang <shengjiu.wang@gmail.com>,
	Fabio Estevam <festevam@gmail.com>,
	Nicolin Chen <nicoleotsuka@gmail.com>,
	Viorel Suman <viorel.suman@nxp.com>,
	Chancel Liu <chancel.liu@nxp.com>,
	linux-sound@vger.kernel.org,
	linuxppc-dev@lists.ozlabs.org,
	bui duc phuc <phucduc.bui@gmail.com>
Subject: [PATCH v5 1/4] ASoC: fsl_micfil: Fix regmap stuck in cache-only mode without runtime PM
Date: Thu, 17 Dec 2026 07:10:46 +0700
Message-Id: <20261217001049.1309-2-phucduc.bui@gmail.com>
X-Mailer: git-send-email 2.37.1 (Apple Git-137.1)
In-Reply-To: <20261217001049.1309-1-phucduc.bui@gmail.com>
References: <20261217001049.1309-1-phucduc.bui@gmail.com>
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

The probe function explicitly enables regmap cache-only mode after
pm_runtime_put_sync(), but cache-only mode is only disabled again in
fsl_micfil_runtime_resume().

With CONFIG_PM=n, fsl_micfil_runtime_resume() is called only once,
manually in probe, and never again afterwards. The regmap therefore
stays in cache-only mode and all register writes never reach the
hardware.

The explicit call is redundant when runtime PM is enabled, as
fsl_micfil_runtime_suspend() already enables cache-only mode. Remove
it so that the regmap stays writable with CONFIG_PM=n.

Fixes: 367365051b06 ("ASoC: fsl_micfil: Add fsl_micfil_use_verid function")
Signed-off-by: bui duc phuc <phucduc.bui@gmail.com>
---

Changes since v1:
 - Updated the Fixes tags based on Sashiko's review.

 sound/soc/fsl/fsl_micfil.c | 2 --
 1 file changed, 2 deletions(-)

diff --git a/sound/soc/fsl/fsl_micfil.c b/sound/soc/fsl/fsl_micfil.c
index 588b3b8b68c5..00711900b2c1 100644
--- a/sound/soc/fsl/fsl_micfil.c
+++ b/sound/soc/fsl/fsl_micfil.c
@@ -1658,8 +1658,6 @@ static int fsl_micfil_probe(struct platform_device *pdev)
 	if (ret < 0 && ret != -ENOSYS)
 		goto err_pm_get_sync;
 
-	regcache_cache_only(micfil->regmap, true);
-
 	/*
 	 * Register platform component before registering cpu dai for there
 	 * is not defer probe for platform component in snd_soc_add_pcm_runtime().
-- 
2.43.0


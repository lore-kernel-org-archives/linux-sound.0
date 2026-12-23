Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798004384;
	b=kn6DYOTYDLlyu4B6/U2T3fFJ8DSn3vVaObSeVeqX9yNTAajivwB4C8xQ6/aKJNZMG50f
	 /dKO3PBWd6nvEZo/6y8c6zyuDFMMthEsuXjr2RG2lOl4caRbGZ67AbEHHf4mOFMi+deY3
	 AI2R/VQbk6QG+EMZrNMG7Vb5NkHLWyY/JFEBTHyXJecXo4DKvWIAmDdjJn+vV1rAf/n5K
	 PP7rLInMlDq5Myp79O8G/4+rcRFvLw7fCY3L4ERw5SGl2kGGM9laJ56OugMf44X6OUfo6
	 PhFtG6oaufsAd2QLsVzzJPyXr9Hhm/uNz7sXM2AUWSGgdqQh4NFsY0nEpj1ZO1RyXhg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798004384;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=5uiRaHL+YUYGA6plPwbyTgIbt9UOG+wN3Q1JJgFHfFg=;
	b=mwlV7imQtIwn7pETvTeP3GeHGNho9zu/CKZmLtHpizhjFQYBylMs0rKLGHDcQ9ZEidX6
	 186+z1vY/UZk0fdX+ZjB4OlwDwYIZkUfQuXRF8bIMrVvj+QdjaCpbf3/dBXeSLHNMlQ8J
	 eqnE57gQyGUrQOLFoQeub0MuGaqEvB7GOIBuOJvOU+iS3YysdLRmx24sVjv307xX601yy
	 DVftZk9NqABJfyitnlzPdD9IKxRwfYsze9oQLERc4No42T9OmsBIYpuHLc0qndJMQg6FK
	 /+pvQmXeIRH3Z5+B19TvCLSKnBkbf9/QCq+6kNQw+vT70qZu9s+i/iFvYSwgM4QIJWg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MnQ1rRCS;
	arc=none smtp.remote-ip=209.85.214.180
Received: from mail-pl1-f180.google.com (mail-pl1-f180.google.com [209.85.214.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F0326606A333
	for <linux-sound@vger.kernel.org>; Wed, 23 Dec 2026 05:39:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F0326606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MnQ1rRCS
Received: by mail-pl1-f180.google.com with SMTP id d9443c01a7336-2f7470ce351so14548165ad.1
        for <linux-sound@vger.kernel.org>; Tue, 22 Dec 2026 21:39:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798004383; x=1798609183; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5uiRaHL+YUYGA6plPwbyTgIbt9UOG+wN3Q1JJgFHfFg=;
        b=MnQ1rRCSScAXLe7mDWtyDvd4uKuvDPO0fjKHKZelz08tpXG0Rj9AbmTvt+x/1ZPUu1
         Qvcp60X2CqEh2CPXkdUps7sxSerks1oSshXUIo05qN4x/vJnNQLyNe2sok6bUBrJPT5g
         ZNKCuXHYWOiTsuZdYExZTPAkM4nykDG/uZzjMprnihNpmiJSlIvgyv/3PydUaJc25/1k
         7nNKs/BNQPpqdZxEu9DCzvTA3J3wDJgIcwsJWLyjdFk5yopzCXP1Fsnbz1jwppSIWC7c
         wy8+R/z/ktxyc5AR2VIMdjwQVCD/bTg3m94FBPQN7BtufWmbl86AmqPWdI5K2t1g29Fr
         dguA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798004383; x=1798609183;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=5uiRaHL+YUYGA6plPwbyTgIbt9UOG+wN3Q1JJgFHfFg=;
        b=e7JHSzoHMKUMXWCF4Ct8nJV06WrJULM6XN8/UKXJbdmiPezWVL5LcLE6kctp8Bnrq1
         9oz1qe0cGINRFzto3lxsSS0OfHVLLFiiGEWM2b8O6w9INymezAU1bhqMPSYznLCK6ftS
         lGOfdxSH9VvhDjGYZbfENUYnSB23Z+C8QdawsxSvWO07qpLEFNMMBlGm6k2jFTNQgXhC
         ZQuj7GxwcwLC/8gZZv4mr34tR0Rs/nr4yun4YnnRJActiilDuV/DTunYfOK2U5tpTwUd
         oDo3zfUhn1alRE8XTGBKIWnBaLqL0MhGHHgsBfk+xgO0lapOzG2IbfSMqHu4MMbb3gPV
         iRYA==
X-Forwarded-Encrypted: i=1; AL+hErGE5jhL8t0KTORuO94ye1FTBALzotkK2H/Pqq3LJOPQEQrzvsSzNxiZXNPEjLLSthvWqMVykWFUDzCFNw==@vger.kernel.org
X-Gm-Message-State: AB4q+uGYvfJ5y5LsYsDDe2E/q+uPIa6d3zqGefFLG97MY2GBmuHR8RL6
	XCdcYkSR1G6K5/o2GBx+2bXyZzMevd89sy8QJN0nBXXhbVOCElR4jlMA
X-Gm-Gg: AZFdTZfFZ8/YH1LYncXEg/JeBp/geyzI9lRitk9wQWhEILU40zZ29YLanEShQ3bYYe1
	8chJvrdpcUStFl7t6DNBcKhqg/dsuILcwrOQrrGYU/13T8/5tWOPQ2CcYyVKsvvuA6cPPn28n8o
	/kEsho/W4sujofQ0Bo7XPOLU0PhMuA7wJfTNkscUJpqs+wZyPzP7w+mW+a7rSCKE81pNwW4ha0d
	mcimVMlSE43NQ/v4frULqFJBx59GbIIQ4x+buJOWRs00dcCo6G44x0FKR8XMqRI7Q7PNlpAFJgO
	JX8UfAmPZ9sU/y3q+ERnmZWHUH/OTidoa3Uf7vpXNI8JaRuomewiJl51g4ghLrp+JW0hFZmHeKw
	AQD2t6O5CDceJ4c96bSHwozoTrnPt7FjVZcqr47WZgL2A3A+IG9R3R+x951mQP3jyXd1fo/VKBP
	qBd1oBxbYAyNJ02qwNvNm9kjoJg9xfm3hmKGVgkGPOtTPb2G/cyGhAivZbSxQm9W2tBqqyba+wz
	bDV5lmecoz3aQgOA8y7PMDQ2+bFsu/ztlMzlzyRM6oE8bc8HBD17gI3bGiaanU3WQyXchV0IJUG
	6eknfXP+Be4XjNNdYDy+q9YUWtzD9OR/wFk8kOAzg1iWmUHLiugKQmVqKN7WkODMeJYSh+lAYKg
	Nh/zc8Y8lQLWKMV7iFVyCkxjqptojRkaIft0Fh8ElYgnaTn2VtRfjw6v0BVhMV6R92A==
X-Received: by 2002:a17:90b:2801:b0:3b0:9deb:d991 with SMTP id 98e67ed59e1d1-3bbbb7c373cmr3661408a91.35.1798004383168;
        Tue, 22 Dec 2026 21:39:43 -0800 (PST)
Received: from phuc-desktop.. ([183.91.15.56])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9a691f610sm21017520a91.0.2026.12.22.21.39.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 21:39:42 -0800 (PST)
From: phucduc.bui@gmail.com
To: Mark Brown <broonie@kernel.org>,
	Heiko Stuebner <heiko@sntech.de>,
	linux-rockchip@lists.infradead.org
Cc: Liam Girdwood <lgirdwood@gmail.com>,
	Jaroslav Kysela <perex@perex.cz>,
	Takashi Iwai <tiwai@suse.com>,
	Sugar Zhang <sugar.zhang@rock-chips.com>,
	Sebastian Reichel <sebastian.reichel@collabora.com>,
	cassiogabrielcontato@gmail.com,
	linux-sound@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	bui duc phuc <phucduc.bui@gmail.com>
Subject: [PATCH 3/3] ASoC: rockchip: rockchip_i2s: Let runtime PM control hclk
Date: Wed, 23 Dec 2026 12:39:05 +0700
Message-ID: <20261223053905.184995-4-phucduc.bui@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261223053905.184995-1-phucduc.bui@gmail.com>
References: <20261223053905.184995-1-phucduc.bui@gmail.com>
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

hclk is acquired with devm_clk_get_enabled(), so it stays enabled until
the driver is unbound, even while the device is runtime suspended. This
wastes power.

Get hclk with devm_clk_get() and enable it from the runtime PM callbacks
together with mclk, so that it is only on while the device is active.

Signed-off-by: bui duc phuc <phucduc.bui@gmail.com>
---
 sound/soc/rockchip/rockchip_i2s.c | 12 ++++++++++--
 1 file changed, 10 insertions(+), 2 deletions(-)

diff --git a/sound/soc/rockchip/rockchip_i2s.c b/sound/soc/rockchip/rockchip_i2s.c
index 0791045bb790..e9992544f369 100644
--- a/sound/soc/rockchip/rockchip_i2s.c
+++ b/sound/soc/rockchip/rockchip_i2s.c
@@ -92,6 +92,7 @@ static int i2s_runtime_suspend(struct device *dev)
 
 	regcache_cache_only(i2s->regmap, true);
 	clk_disable_unprepare(i2s->mclk);
+	clk_disable_unprepare(i2s->hclk);
 
 	return 0;
 }
@@ -101,9 +102,15 @@ static int i2s_runtime_resume(struct device *dev)
 	struct rk_i2s_dev *i2s = dev_get_drvdata(dev);
 	int ret;
 
+	ret = clk_prepare_enable(i2s->hclk);
+	if (ret) {
+		dev_err(i2s->dev, "hclk enable failed %d\n", ret);
+		return ret;
+	}
 	ret = clk_prepare_enable(i2s->mclk);
 	if (ret) {
-		dev_err(i2s->dev, "clock enable failed %d\n", ret);
+		clk_disable_unprepare(i2s->hclk);
+		dev_err(i2s->dev, "mclk enable failed %d\n", ret);
 		return ret;
 	}
 
@@ -114,6 +121,7 @@ static int i2s_runtime_resume(struct device *dev)
 	if (ret) {
 		regcache_cache_only(i2s->regmap, true);
 		clk_disable_unprepare(i2s->mclk);
+		clk_disable_unprepare(i2s->hclk);
 	}
 
 	return ret;
@@ -783,7 +791,7 @@ static int rockchip_i2s_probe(struct platform_device *pdev)
 	}
 
 	/* try to prepare related clocks */
-	i2s->hclk = devm_clk_get_enabled(&pdev->dev, "i2s_hclk");
+	i2s->hclk = devm_clk_get(&pdev->dev, "i2s_hclk");
 	if (IS_ERR(i2s->hclk))
 		return dev_err_probe(&pdev->dev, PTR_ERR(i2s->hclk),
 				     "Can't retrieve i2s bus clock\n");
-- 
2.43.0


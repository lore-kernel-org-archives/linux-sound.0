Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796643692;
	b=xfl7dPiyZiZJjrVa0olAZYYcX3d1i8kDk1+CRFKe936FNBl6qZGKD2df6rNfY3NviooE
	 uJtcBlv1OF/EXudPV0xm2+lrMryANvpir6I9CNrXE9PIe4pIOR4xDoPgcpy2WttyVJ18Z
	 jwN33/iaHeDzH0stuBg5NrkhX1zDlRhS1xC83R0fx9kMtiJZyT3LW9U5/aHJoTN1UQVfz
	 gK3ZhYIIrwvoNFe51nwsMgiamoeLsoJUOTYFj4Mp5wJtWFXQyIcx1rTmOadocqsiz1NGq
	 urTOqAm2PxBWPz0w05FjwChmz8TCuKgbnLe2DBq4Es5+XQRRLjdErygk3jBEwxbnORg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796643692;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=csrdVmCJEA3S9HOhw3FBhQCh814TuCCStoOzj0fH64A=;
	b=0vs0GEMGEAFKVyCY+piCUCLEhLlCIdSHqfeRuet25ra8Ua6kPKqH+oLRJeczTwXH4VgI
	 2QqU0bfBJxVgICBfyW+sJoFKzfhu0D0MDCrHIlKM4Bo5G7joAnorxfcIR3P4yiR0afhZF
	 TAmSff4ghgqTM8bPa4iXJW74QtqS6EV/bvTKpl1PdPno5qt5v60IERazzluAY3AyolVF4
	 FX/ajpaclIk6PzZfPv6wGQ6ZSvcBccBckrpFUqmchzAw8anUse71bWR9RM+mFW96i2tV8
	 YOOQlUFnCvZ2njIp/Uzh9si/SxiJRpFjs3+wE5AhHP29B1Ug5+Phg1Q6hWN1hyqYlpw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CeQSPOns;
	arc=none smtp.remote-ip=209.85.216.48
Received: from mail-pj1-f48.google.com (mail-pj1-f48.google.com [209.85.216.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 70525606A321
	for <linux-sound@vger.kernel.org>; Mon,  7 Dec 2026 11:41:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 70525606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CeQSPOns
Received: by mail-pj1-f48.google.com with SMTP id 98e67ed59e1d1-3b58cdb9088so1337269a91.0
        for <linux-sound@vger.kernel.org>; Mon, 07 Dec 2026 03:41:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796643692; x=1797248492; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=csrdVmCJEA3S9HOhw3FBhQCh814TuCCStoOzj0fH64A=;
        b=CeQSPOnsrKD5J1RlL1UadJxuxXj7Bleo6ICKkXteDMkero3QtWz2gWFEh7v7oc/LR/
         yEKyG4WNMGKSGbV45Mfg8U+ibgonsfr5oDZu+uxTs1hsODu80RDSwMHH6Y53qmsrlNOA
         0CzzYi0WCu8xWGUL8IudTgRB8vqJq7rRIs/N9EFcaQ9wvKXGnqC7OkgMxa4CG1QskGGe
         LrhkloLs4z68mTJl85p5h5/pOvWXLzvJv7hOVEUG60cNsnqhJqwQ1qmRJ5hbULF2dvJa
         Hzws4Tzs3nwBvLqLhVna0ZYYqiqOtZTeBMy+Qtkd1/tEcQ9liGy4aAMyV5Uua+p+kmfj
         iJhA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796643692; x=1797248492;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=csrdVmCJEA3S9HOhw3FBhQCh814TuCCStoOzj0fH64A=;
        b=vYCWsgU7gofh+WuXWA8GrbqmRWa3/N1x2N2mHAVjpqERodmhBhhSQN0rWUL1cKllFL
         Ez+9Bn88W0fRDqzKx6aK9Rvora3XiQ6qgMn6DRR1WCSchVFgUViAWzI8UDIlOHiEpCHh
         sJDMwk7zOTC4BihFgRb/fhdQD4zHdTMAhc+zQmWZa2/0zs8G1I+/a8I7ludNIBvwnfyZ
         DvmClS62fi/4XnFrIQR888/5NArKEW7X29YI7lbp6BrORnuKAgU4AC/Krsodq4pm5C6R
         8wggdtUfKMzovVi9TelO79M0mIzDegEia6qb8ATebfiI0BM8y/jIXscdEijIgmrDrdSh
         nycw==
X-Forwarded-Encrypted: i=1; AL+hErHise1M3R/kA2ia+3W+QgHLv0AsIilBZHg+mh8pLSLO7PyyHoL3BRrRUhK3w20W2+tkJNlyhIOZVZiffg==@vger.kernel.org
X-Gm-Message-State: AB4q+uEfM63l5Vd2Qb6N+e5gVMOg0vWXe7PUQKyeaNhY8rRly0EBGLL2
	nT1vx3iC8+M4IQuEpiEc6Rk3KPhS6w7pftX+aeGzWJL1BdSD9D0nyB0l
X-Gm-Gg: AZFdTZcCNzOJvMn9DYAeOxS5Sn+z2mSqaW8Py7IGxrFEut911DF++KWq/2WAnZG2wtp
	i2nl5LknB0ZvKllI4u6Mtp6fU7ZeKjsbvQgzjdE+CoHSncbCSAV6ohJwoNywLq15s/tWyX9lpbL
	HNLiCj0fWntXa2OwuqQflxdP1p7AFgHoGzqCR8EwboleLya5bpcxGscM6LDzkVe4t56xijXmMza
	Go/aOxFA5LPPhrwMFj5X0U93LCdTDZQy6E9GD9bUjWMxyNgbiSu1XMCRhzLqS0jzyId3OS9nfvM
	Ol1nMyhtZv9yI4POcWMH/slMSu0WsHHIuoisuRI0BjwSwJL7ZuZ3Ut7o0TlDVV3o4NHZ6HZ3GgU
	QE17e8bjjOK5iyRhwmoXWLF/dbuo9Ds0G0Qhq1TH6xdo2hWY2gN56hQcG/EzC4n6GKB6f+Tg0F7
	9r6qp7opghZv2xG4VQHwP77zsX6hr1a4i4kNrWOiRNYo7giDQiIB1bJ2LRYbHizpPeKfCAUgsYI
	grdFHbOtNz4kGrJtaYwKCoXWJP5dnWvOqdM+ecFv29e0vHBD/+kinuVkAK8ad1SdezklCasymH2
	2TBSWzk6DG9ODWpzVTnUhB5BH6x+SczJKttSFMXW3iXf7iKXH4DA1WfYv5d+d64CJnnZS3ecO+E
	GFcXyd/W2Py5ouTsXwB4aBEtd7fJjWF9SxYwbiCxA4Mbd
X-Received: by 2002:a17:90b:2ec8:b0:3a4:9dd7:296f with SMTP id 98e67ed59e1d1-3b5e063977fmr7952660a91.40.1796643691676;
        Mon, 07 Dec 2026 03:41:31 -0800 (PST)
Received: from phuc-desktop.. ([183.91.15.56])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5c7843c25sm22188193a91.1.2026.12.07.03.41.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 03:41:31 -0800 (PST)
From: phucduc.bui@gmail.com
To: Mark Brown <broonie@kernel.org>,
	Oder Chiou <oder_chiou@realtek.com>
Cc: Liam Girdwood <lgirdwood@gmail.com>,
	Jaroslav Kysela <perex@perex.cz>,
	Takashi Iwai <tiwai@suse.com>,
	Charles Keepax <ckeepax@opensource.cirrus.com>,
	u.kleine-koenig@baylibre.com,
	Takashi Sakamoto <o-takashi@sakamocchi.jp>,
	Kees Cook <kees+treewide@kernel.org>,
	Pengpeng Hou <pengpeng@iscas.ac.cn>,
	linux-sound@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	bui duc phuc <phucduc.bui@gmail.com>
Subject: [PATCH 9/9] ASoC: codecs: rt766-sdca: Remove redundant devm cleanup
Date: Mon,  7 Dec 2026 18:40:39 +0700
Message-ID: <20261207114039.491528-10-phucduc.bui@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261207114039.491528-1-phucduc.bui@gmail.com>
References: <20261207114039.491528-1-phucduc.bui@gmail.com>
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

All allocated resources are managed by devm, so they are
automatically released when initialization fails.

Remove the redundant devm_kfree() calls and cleanup labels,
and return errors directly.

Signed-off-by: bui duc phuc <phucduc.bui@gmail.com>
---
 sound/soc/codecs/rt766-sdca.c | 29 +++++++----------------------
 1 file changed, 7 insertions(+), 22 deletions(-)

diff --git a/sound/soc/codecs/rt766-sdca.c b/sound/soc/codecs/rt766-sdca.c
index fddb6f46a60a..843f7590ef21 100644
--- a/sound/soc/codecs/rt766-sdca.c
+++ b/sound/soc/codecs/rt766-sdca.c
@@ -1186,29 +1186,21 @@ int rt766_sdca_init(struct device *dev, struct regmap *regmap, struct sdw_slave
 		rt766->fu113_mixer_mute[2] = rt766->fu113_mixer_mute[3] = true;
 
 	dai_drv = devm_kzalloc(dev, sizeof(struct snd_soc_dai_driver) * ARRAY_SIZE(rt766_sdca_dai), GFP_KERNEL);
-	if (!dai_drv) {
-		dev_err(dev, "Failed to allocate memory for DAI driver\n");
-		ret = -ENOMEM;
-		goto _sdw_init_err_;
-	}
+	if (!dai_drv)
+		return -ENOMEM;
 	memcpy(dai_drv, rt766_sdca_dai, sizeof(struct snd_soc_dai_driver) * ARRAY_SIZE(rt766_sdca_dai));
 
 	/* get SDCA function data */
 	dev_dbg(dev, "SDCA functions found: %d", slave->sdca_data.num_functions);
 	for (i = 0; i < slave->sdca_data.num_functions; i++) {
 		func_data_ptr = devm_kzalloc_obj(dev, *func_data_ptr);
-		if (!func_data_ptr) {
-			dev_err(dev, "Failed to allocate memory for function data\n");
-			ret = -ENOMEM;
-			goto _free_dai_drv_;
-		}
+		if (!func_data_ptr)
+			return -ENOMEM;
 
 		func_data_ptr->desc = &slave->sdca_data.function[i];
 		ret = sdca_parse_function(dev, func_data_ptr);
-		if (ret) {
-			devm_kfree(dev, func_data_ptr);
-			goto _free_dai_drv_;
-		}
+		if (ret)
+			return ret;
 		dev_dbg(dev, "Function type=%d, num_entities=%d",
 			slave->sdca_data.function[i].type, func_data_ptr->num_entities);
 
@@ -1253,7 +1245,7 @@ int rt766_sdca_init(struct device *dev, struct regmap *regmap, struct sdw_slave
 	ret =  devm_snd_soc_register_component(dev,
 			&soc_sdca_dev_rt766, dai_drv, ARRAY_SIZE(rt766_sdca_dai));
 	if (ret < 0)
-		goto _free_dai_drv_;
+		return ret;
 
 	/* set autosuspend parameters */
 	pm_runtime_set_autosuspend_delay(dev, 3000);
@@ -1268,13 +1260,6 @@ int rt766_sdca_init(struct device *dev, struct regmap *regmap, struct sdw_slave
 
 	dev_dbg(dev, "%s\n", __func__);
 	return 0;
-
-_free_dai_drv_:
-	if (dai_drv)
-		devm_kfree(dev, dai_drv);
-
-_sdw_init_err_:
-	return ret;
 }
 
 static int rt766_func_initialize(struct rt766_sdca_priv *rt766, struct sdca_function_data *func_data)
-- 
2.43.0


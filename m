Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796823679;
	b=B67xnwxV6wEPa5EqiikLRbx3gjmNoZSdckiWGWpRk6Wa5SjsjsP3XuX7hmFFVj6Ae+M/
	 mRfkKCkl0efjHrVKHiArViEmNuwnzZEwQZrfSklrWhuL3ffqwAKtdyeQ6UYyFWOq5FcZU
	 drIBoHiFAoDyXVmGjssO6bqdt/wUMMKnf8met/RRkRxVfzZ4Qf4jhfbQEkmbO4D9iqd7h
	 hSqd959Ls1NFjjHPGgDs15q/iYvwG5nJ5CNYvslCJn76CVtSgr8SzyDa6CFxXNwxWDHBr
	 jxyJ+Cbh40B6C2rR/usVpLv9ERvRkjdTZ7+lRAz+q7v6RZhBdG2n9C/R4Uti1q7E4aQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796823679;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=CIJLnR8mvA0IOAF4uENU41r5hp+SJkza9aFDBte4TmI=;
	b=d6G3UJ7JJl+nS2JnJklnLHn+jQgu5BeuWMey1+iCBFqDLcR1hHL7e9e44LrnYVeBXXch
	 sSEo8pzkLZlwuOxTOYQBU90VLf32N8vKewWGvbn4NKsEtIVwVDh5n63nMWxi9zOkmuBny
	 Jkg5K/RpzcRlDUVvMk0a1YlXwEpRtqLRC6CVndIYYeb+FD3+kBUDPgsIFLfyCP/f8nL8W
	 HWIocrXtKj27KgcJQe4/wk+QXRFkj79lzIppNIL38DKwxtozjWgrSfqeUAttX/zsTKNfT
	 M7wZd1Z0ESzOYVG5MJEJxLhbUBMG9gltOm2FfBxxRqgxCBnrhylIPz1bBzKCArmcDaQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fx+9CEbl;
	arc=none smtp.remote-ip=74.125.82.52
Received: from mail-dl1-f52.google.com (mail-dl1-f52.google.com [74.125.82.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B22AE606CBE0
	for <linux-sound@vger.kernel.org>; Wed,  9 Dec 2026 13:41:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B22AE606CBE0
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fx+9CEbl
Received: by mail-dl1-f52.google.com with SMTP id a92af1059eb24-1b5d5f0ba39so785717c88.0
        for <linux-sound@vger.kernel.org>; Wed, 09 Dec 2026 05:41:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796823678; x=1797428478; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=CIJLnR8mvA0IOAF4uENU41r5hp+SJkza9aFDBte4TmI=;
        b=fx+9CEblP0iUIR6sn23fjysi8OZaY1bcvHkdpJxWMsmdSRzaIDHISASG4BcGJu2FO+
         IomNtJj5Rw0dDt0SOoDzOitnkJZHYi3EKQ9ywvVfBa7lRt+hitf1Tl+GGFmLyxCNg59W
         BcyOEuhS5qzHHSBAas7+hD1mRBXXsyUUAZmo0ZhVUB0l5CzEu2DdBSl264KoSgkj+fd3
         lei1F3ADL3LIRXT1TA9tjUZJyo54CsAgg0n+etfbJu2CKqGYehSQC389rqAiSNxTb+XJ
         1FcPELlDMNzpPr5WUVIO6aTb/3qaGEBEzg3dcrjWvfBMZvacLuU/FL2Yw5hVFFcvd4FS
         ajMA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796823678; x=1797428478;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=CIJLnR8mvA0IOAF4uENU41r5hp+SJkza9aFDBte4TmI=;
        b=26fNHqimTCHS8AmFhiSEzgwH4czXS89yXRM0ZeUiuocIjOFtCWrQo9ONZwMxmvdAc3
         rt7brX6tSstGelwamRxZ0tdXBMF1Lmtq0rLmhIMT1TOkkUu8nkqlChFxpixRGFqXkxDB
         izEND7Z3tZqleKoPNbJv43A8+qPL9E5Yn4KXCOVinvMTEx4FMn7IXMb18JUuAjo1xKQB
         MW+SD+fFH4PhMWsmqGaFtLGBGEDaFQRl2JnM5m8ib3wD2TxOBzlBstG89MF8wjhMivpx
         avmgDpknPE0bLUHEkvqTMXgnHiH2UabwsUXOrrVKqmMIUH8z2GhFxRhqtSeMMB6tqJOs
         NghA==
X-Forwarded-Encrypted: i=1; AL+hErG23OKjuaUqfUUA6RgizqoD1bWRBvn+pmdTEhmWZbHTjZjsxcYYDdRr2o+wtpLMsrT0iM/Tv/s0c3qgdg==@vger.kernel.org
X-Gm-Message-State: APuU4Z+9XMwxzg1+tf/1KaP6MbhCwIZPveSQ8b7hzedyIPmNkvvEO7j/
	EUpFOXlB/3WTZpiv14W+a1gH8aOCPqzyS7727DYOaZHQJUAZ3u6tG1eB
X-Gm-Gg: AZFdTZchlSu9/GemjKfnKKAUOs+YaIaYSJeN9nnxWHsPIaPBT3UwYmKMeNQ4l9MM17q
	oMY9E/JZ02RSe8ewtJ4RPTSIVDuNN9WpZ7knfrbPFe0IDhhjgLlh4w0a11D3lZ5zWFBGVQmVLFm
	MhoQYIEaEfoclSZThQHmwugTcbIIpxsUie6y2SxhM9N/oPOSvcGBvuI2WTDhEGkRrvgUocINkkJ
	CXoH4wdFhLIZ5VvM+AH7DChXbLT5i5nwbXcxEyYPrCaa3ccmLM9JzBDK0oS7akYyL1w4bYCtzNj
	bBQnRZ2GFhPI/WbvgZew+yqmpwOxuBc+G8wXrdIcsy1MPO6P3kmwcGjtJ9XSiob0wpvf0/kkJsk
	pNYwrxK007FhUttHp2buCnO2D41xZjCXAMg1C3n7CNjjmXLppkBjCcrmsW5dxgXL8EfoAolcJ3q
	8nG73dNbRl7uDx6wIbZfdzY/q8k5K3WNVS2JAilCcs2MhtDCxAdVQVdwwVvNa+z3qvopEhEtUHi
	8ahCQlpV7SuK7WQfRor9gc8GfQnRobfQtCKFWEvNeasRROCJPO/5UPoj/PwfS90e7SjQfB2jQMw
	JxGXk70SWbDGh8Mn+cCYebzNY6UJTtFN13/cYMzM126172sLkpeusvYTazzRdYWb/k2N7kgs1zD
	CfIv2sz6kPYOvDElOySS0cXJTbxE2DnV+lspU9tC2fogdPq0okdTKMXe9BZVadTFksiykXHLOQH
	5aNw==
X-Received: by 2002:a05:701b:2403:b0:1b2:42db:8a54 with SMTP id a92af1059eb24-1b5fe8a0e68mr2108296c88.23.1796823677709;
        Wed, 09 Dec 2026 05:41:17 -0800 (PST)
Received: from localhost.localdomain ([2001:ee0:8204:a678:ac50:3303:1047:e03c])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389befc5d03sm8341897eec.25.2026.12.09.05.41.09
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 09 Dec 2026 05:41:17 -0800 (PST)
From: phucduc.bui@gmail.com
To: Mark Brown <broonie@kernel.org>,
	Oder Chiou <oder_chiou@realtek.com>,
	Shengjiu Wang <shengjiu.wang@nxp.com>
Cc: Liam Girdwood <lgirdwood@gmail.com>,
	Jaroslav Kysela <perex@perex.cz>,
	Takashi Iwai <tiwai@suse.com>,
	Support Opensource <support.opensource@diasemi.com>,
	Linus Walleij <linusw@kernel.org>,
	Cezary Rojewski <cezary.rojewski@intel.com>,
	Peter Ujfalusi <peter.ujfalusi@linux.intel.com>,
	u.kleine-koenig@baylibre.com,
	Arnd Bergmann <arnd@arndb.de>,
	Charles Keepax <ckeepax@opensource.cirrus.com>,
	Sebastian Krzyszkowiak <sebastian.krzyszkowiak@puri.sm>,
	amade@asmblr.net,
	Hemanth Selam <hemanth.selam@gmail.com>,
	Chancel Liu <chancel.liu@nxp.com>,
	Kees Cook <kees+treewide@kernel.org>,
	Kuninori Morimoto <kuninori.morimoto.gx@renesas.com>,
	Myeonghun Pak <mhun512@gmail.com>,
	Marek Szyprowski <m.szyprowski@samsung.com>,
	Sylwester Nawrocki <s.nawrocki@samsung.com>,
	Wentao Liang <vulab@iscas.ac.cn>,
	Tristan Madani <tristan@talencesecurity.com>,
	patches@opensource.cirrus.com,
	linux-sound@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	bui duc phuc <phucduc.bui@gmail.com>
Subject: [PATCH v3 3/4] ASoC: codecs: da7213: Use devm_pm_runtime_enable()
Date: Wed,  9 Dec 2026 20:40:24 +0700
Message-Id: <20261209134025.1269-4-phucduc.bui@gmail.com>
X-Mailer: git-send-email 2.37.1 (Apple Git-137.1)
In-Reply-To: <20261209134025.1269-1-phucduc.bui@gmail.com>
References: <20261209134025.1269-1-phucduc.bui@gmail.com>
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

Replace pm_runtime_enable() with devm_pm_runtime_enable() to handle
runtime PM cleanup automatically and remove the redundant remove
callback.

Set the runtime PM status to active before registering the power-off
action, disable regulators if pm_runtime_set_active() fails, and skip
disabling them again if runtime PM has already suspended the device.

Signed-off-by: bui duc phuc <phucduc.bui@gmail.com>
---

Changes since v2:
 - Check the return value of pm_runtime_set_active() and 
   disable the regulators if it fails.
Changes since v1:
 - Updated the da7213_power_off() handling based on Sashiko's review.

 sound/soc/codecs/da7213.c | 36 +++++++++++++++++-------------------
 1 file changed, 17 insertions(+), 19 deletions(-)

diff --git a/sound/soc/codecs/da7213.c b/sound/soc/codecs/da7213.c
index 53ed58ca9ab2..33484fb21255 100644
--- a/sound/soc/codecs/da7213.c
+++ b/sound/soc/codecs/da7213.c
@@ -2165,8 +2165,11 @@ static const struct regmap_config da7213_regmap_config = {
 
 static void da7213_power_off(void *data)
 {
-	struct da7213_priv *da7213 = data;
-	regulator_bulk_disable(DA7213_NUM_SUPPLIES, da7213->supplies);
+	struct device *dev = data;
+	struct da7213_priv *da7213 = dev_get_drvdata(dev);
+
+	if (!pm_runtime_status_suspended(dev))
+		regulator_bulk_disable(DA7213_NUM_SUPPLIES, da7213->supplies);
 }
 
 static const char *da7213_supply_names[DA7213_NUM_SUPPLIES] = {
@@ -2206,7 +2209,13 @@ static int da7213_i2c_probe(struct i2c_client *i2c)
 	if (ret < 0)
 		return ret;
 
-	ret = devm_add_action_or_reset(&i2c->dev, da7213_power_off, da7213);
+	ret = pm_runtime_set_active(&i2c->dev);
+	if (ret) {
+		regulator_bulk_disable(DA7213_NUM_SUPPLIES, da7213->supplies);
+		return ret;
+	}
+
+	ret = devm_add_action_or_reset(&i2c->dev, da7213_power_off, &i2c->dev);
 	if (ret < 0)
 		return ret;
 
@@ -2234,22 +2243,12 @@ static int da7213_i2c_probe(struct i2c_client *i2c)
 
 	pm_runtime_set_autosuspend_delay(&i2c->dev, 100);
 	pm_runtime_use_autosuspend(&i2c->dev);
-	pm_runtime_set_active(&i2c->dev);
-	pm_runtime_enable(&i2c->dev);
+	ret = devm_pm_runtime_enable(&i2c->dev);
+	if (ret)
+		return ret;
 
-	ret = devm_snd_soc_register_component(&i2c->dev,
-			&soc_component_dev_da7213, &da7213_dai, 1);
-	if (ret < 0) {
-		dev_err(&i2c->dev, "Failed to register da7213 component: %d\n",
-			ret);
-		pm_runtime_disable(&i2c->dev);
-	}
-	return ret;
-}
-
-static void da7213_i2c_remove(struct i2c_client *i2c)
-{
-	pm_runtime_disable(&i2c->dev);
+	return devm_snd_soc_register_component(&i2c->dev, &soc_component_dev_da7213,
+					       &da7213_dai, 1);
 }
 
 static const struct dev_pm_ops da7213_pm = {
@@ -2271,7 +2270,6 @@ static struct i2c_driver da7213_i2c_driver = {
 		.pm = pm_ptr(&da7213_pm),
 	},
 	.probe		= da7213_i2c_probe,
-	.remove		= da7213_i2c_remove,
 	.id_table	= da7213_i2c_id,
 };
 
-- 
2.43.0


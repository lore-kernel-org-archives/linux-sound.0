Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796643610;
	b=NGEjMK5BqTx71o+bchfAQIdXqfNlufKmaf9e2hX0vOjjOD6UuC8hZ51tEwI91dXHwrT6
	 jV5BapGKK+tiuZZjiRnl+r5hx7Ko2EqZeB7JViqvRLRfzB7YCTCXlnZ4DjqkpItklW2Pw
	 390KLQzBDf+QUMAdMJdAMXYIU3BGiwSqQVdaoaZHnmpWRo19KDd1F3R1yQl9YQcx6unzr
	 IgO8DFnztd8k0gRelf84OitjiVGCSPonzQHQzN14Q6QnRqLjLXgSRPbxNk2dwER8RaD5Z
	 XXJw8M3yUp7I/YZzRlw9m4NLTFUSyJJbrhG3RRxsKId0JNpg1hGrSYwyK+/ievyK67A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796643610;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=HOoktlLbJZTey8+aE7U7wuAd1/iCFYX+e/NBx1xeJ0A=;
	b=RfP9yUR1nVSijQoeHMmTrDh6eHEFn9iOuaFE1uu9DDAoh1F+6lGuoMperiykwO0s0yDW
	 4TAJP36dmp49JBqJLx61uhujbE7mP1vXhSt7oL8WniIO2dXQmfeOMm/mQkJ0CmCy/YWtG
	 GFM7y8y4Y26UmyEWsVAPb6KlI/8O0OJDgM9nK2NWBohebt+ocK7SuOw6XfYeZB/mn8Mrj
	 jqLV3WFxAfhobwcl/tYtiAQVWTv5J+QXYF9mHfTLxjeLeg6X07Vi6JJDQcm9rDnBHvUzb
	 DFVkPTGZ4k5zjAkTC2L5Y2ko68jKRkcZeppMtq+elKtxKT13k6GlMnh55zqOIS4UYgQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HT9ZBZRq;
	arc=none smtp.remote-ip=209.85.216.44
Received: from mail-pj1-f44.google.com (mail-pj1-f44.google.com [209.85.216.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7D04B606A696
	for <linux-sound@vger.kernel.org>; Mon,  7 Dec 2026 11:40:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7D04B606A696
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HT9ZBZRq
Received: by mail-pj1-f44.google.com with SMTP id 98e67ed59e1d1-3b49a6e8212so1981594a91.2
        for <linux-sound@vger.kernel.org>; Mon, 07 Dec 2026 03:40:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796643610; x=1797248410; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=HOoktlLbJZTey8+aE7U7wuAd1/iCFYX+e/NBx1xeJ0A=;
        b=HT9ZBZRqJPS3cKvRTcv+uVVZijMgPKYARA11nVQY+7LnYjvngavq/0Q8p7UwPuFLDP
         4l66ycPLxyDsOhi8hbLec0txRRFiUm0SMJoN3MS5ehz9dvFXRwgoeKIcTAfPyQPlmZV7
         yi8T6wvjJ2odOjxHozdK1HcGU1uCJcc7VR+RFZIdSSSYRcv1kh4xBk7Z/Vfrx2nZhmkl
         ZT2Mm3xwWujTEjqeXwoxdxUlRC+HogAMijxZTRIEfq2rrchJCn5jupDCrQcf6+smsznR
         cIgWii1nd4ZnqvWSLWKzOOA3aJVn47c8s92ZRypcXfczk5Ee6O7FFVcdAiMgclLwhuqo
         cpoQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796643610; x=1797248410;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=HOoktlLbJZTey8+aE7U7wuAd1/iCFYX+e/NBx1xeJ0A=;
        b=DGlvvjjWQ4HwvOQDo3b9hfKJVyD+7cGTPt87hHzsjeyHl+8S0gx+PCkT3W1/ycHsph
         ylYcs/ySjSLIbyX2fal+0Y0Z9D0hJDbzhQBQq0ZowOsQvUv+u9xLEWcgQCQvwvM/c5rY
         ThajwshR3xcmACO/2d3EXMJLwUoW9G1c0cPyfd3nNjtCjAxxsIvBK4wKdw8aDilNHe0W
         qy9PtF4u+yqEVgP5xSb+LQnqs3Ug+fXI0lfpweRKE/2/eu+jD5X0rfq+Gjqb85h2Lyk5
         5CHt5tkx/eGl3isXRaxVnYH4fPrGSxvJe+NHF/09RARPXI2OP8ASBFiWoBZOzPWyewJU
         ReMw==
X-Forwarded-Encrypted: i=1; AL+hErFr21d8POUJzuCn0lqXppXTHtIDq7iMX9CoSghInuiALgR7xX5HXM4LVA/sMoUU9+Eo1XNuXczua61M5A==@vger.kernel.org
X-Gm-Message-State: AB4q+uEmwj6lyQO+3TFLnI1P3dXMikMTDIyc+WLR3NFvIdSTkDkVhkGF
	ByAMi2P/erVY5UnKrPNCyUAuJEdMiMbplGrZ6glacU0SHz/y9SkRhPtd
X-Gm-Gg: AZFdTZfJip5VGLXGOlPwG3FnDCSCiId6+gZRt87PnWG1F/ww66vVftmwnyepssm6ayN
	KH615NuAyMC9KTInqCoTj+ESYCSSQXdvA1UCYdEQ1tV6ZaH9UcjN1S6zjCIFiPjoGejmz2K6Em4
	eRVObBc8puEbiAYnMVVr8sNBvB9s/z1H9L7l5v2ZbevJXPkQarZJFMm0QbQJLbbOjsHAeuUAzoJ
	z0ZdhBw5ARc2djvYLMBJdr5aNLWARRd5joboGfx7uwMxqCL3oFZO7P/HWtRzwLxX1kW4X/LaBp8
	4bh4dskci9V3/PNSzZKXJhAYpqhF5BBDU+xOSLi0E0BiCb+KDoQVZMuAKY6lE4gs8JModEQ43wv
	23jiHzC4vskFmAFagVrFGdvXusJajyWJb/o35DdEe4RB83ACo48BnrcT3wL3r3twQeadVl5+r1x
	hNNn+oKazIFzfopDVxZ27DoYP+d9Al4m4IXs3pYd3QdciEkpH2UE3jyxlKbeGlgEfDFNZ8JuT4q
	LUyTSoRCBwDNnB1drHocZgzFhYrq/kEQI01OJoN1LYeUinpHBqszfENOAtn+zs4jmB161ixBB/A
	cMDOG07mieswl3oFNvYxxR7HysRrjFE2FYbhRa/mCM3z6jdVCOPckqi+Q5CKM/VZmuOxpzTwipb
	/tHC7ysYyrHWSM0VF3OjE3P00BiHqXuc5rcDVYtgjLK8C
X-Received: by 2002:a17:90b:2652:b0:3ac:8446:c1b5 with SMTP id 98e67ed59e1d1-3b5e067d7bfmr9909949a91.31.1796643609679;
        Mon, 07 Dec 2026 03:40:09 -0800 (PST)
Received: from phuc-desktop.. ([183.91.15.56])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5ddabfda4sm17178836a91.0.2026.12.07.03.40.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 03:40:09 -0800 (PST)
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
Subject: [PATCH 2/5] ASoC: codecs: wm8962: Use devm_pm_runtime_enable()
Date: Mon,  7 Dec 2026 18:39:23 +0700
Message-ID: <20261207113926.491450-3-phucduc.bui@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261207113926.491450-1-phucduc.bui@gmail.com>
References: <20261207113926.491450-1-phucduc.bui@gmail.com>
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

Replace pm_runtime_enable() with devm_pm_runtime_enable()
and remove the redundant remove callback.

Signed-off-by: bui duc phuc <phucduc.bui@gmail.com>
---
 sound/soc/codecs/wm8962.c | 14 ++++----------
 1 file changed, 4 insertions(+), 10 deletions(-)

diff --git a/sound/soc/codecs/wm8962.c b/sound/soc/codecs/wm8962.c
index 1832685aca40..684ddb8b6e2e 100644
--- a/sound/soc/codecs/wm8962.c
+++ b/sound/soc/codecs/wm8962.c
@@ -3892,13 +3892,15 @@ static int wm8962_i2c_probe(struct i2c_client *i2c)
 		}
 	}
 
-	pm_runtime_enable(&i2c->dev);
+	ret = devm_pm_runtime_enable(&i2c->dev);
+	if (ret)
+		goto err_enable;
 	pm_request_idle(&i2c->dev);
 
 	ret = devm_snd_soc_register_component(&i2c->dev,
 				     &soc_component_dev_wm8962, &wm8962_dai, 1);
 	if (ret < 0)
-		goto err_pm_runtime;
+		goto err_enable;
 
 	regmap_update_bits(wm8962->regmap, WM8962_ADDITIONAL_CONTROL_4,
 			    WM8962_TEMP_ENA_HP_MASK, 0);
@@ -3912,19 +3914,12 @@ static int wm8962_i2c_probe(struct i2c_client *i2c)
 
 	return 0;
 
-err_pm_runtime:
-	pm_runtime_disable(&i2c->dev);
 err_enable:
 	regulator_bulk_disable(ARRAY_SIZE(wm8962->supplies), wm8962->supplies);
 err:
 	return ret;
 }
 
-static void wm8962_i2c_remove(struct i2c_client *client)
-{
-	pm_runtime_disable(&client->dev);
-}
-
 static int wm8962_runtime_resume(struct device *dev)
 {
 	struct wm8962_priv *wm8962 = dev_get_drvdata(dev);
@@ -4043,7 +4038,6 @@ static struct i2c_driver wm8962_i2c_driver = {
 		.pm = pm_ptr(&wm8962_pm),
 	},
 	.probe =    wm8962_i2c_probe,
-	.remove =   wm8962_i2c_remove,
 	.id_table = wm8962_i2c_id,
 };
 
-- 
2.43.0


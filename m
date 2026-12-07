Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796643626;
	b=DIoICAHkzmBU5I7Z2kfjT3mR1rslFySt53OCVScpVnQKn8U9U1/jkgMnSkngbX9Q/Eio
	 2mxzNtXmhGoCz7WrDcAlGDJD6SDj2kr95qcSKi1fUosdDn3R7UvKlMmxdYI+1ni0/Ybwb
	 YFg0PJFMlLjzQm8c4zLbRVb3VgVYK0qe77tlaXylEReyuUdRdTJMur1Ira4tQowUzZXCi
	 2QKKUZsW/Y914xZlkWq//Z10XeSNCzc6ksvanRwKsX/JK7IKHHFi1jsF0K6wqhS9XwAoq
	 w/GSA1ZOasnwz9qRmK5ugx1aXMawOTEJeecaXMM7ZECBUcMpRJGeTQNigXincFShVMQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796643626;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Y3n31ktiECMeVBgWtv+bT6PAnn8Gq3qwx8OOWp2D+sE=;
	b=SBHbZWHldMIWik9IJbPBBc1gz2abJOrFSYUzgy+AuPPW18y9RTf6uaYqqePFtRk6zabd
	 EFh/QWOKLpnhYAN6Tg2xcPXKGWw8SbK1X1o/bEngtH3DRBI0kJZVhyM3NOqdVTLIlF+p9
	 7WjAE2jNR4XbZzm/ZtRXACoOO5SdFkDVP1vI305byou2kKb9+hfhfPY3BUWpW4GHIQzD1
	 9rh/NdweDy6hXpJ1KP2KoOcy9l9iwh8RPc6Iumvp7lEVrRGjR/nRQ90uStFquinGOr/gc
	 bTExjZjW/smQp3nFNXRhogZ5BMzptf4gZL6KMN8MCtdKH8jP002rSpxp+SxDP2za3dw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=X2wxuyy5;
	arc=none smtp.remote-ip=209.85.216.44
Received: from mail-pj1-f44.google.com (mail-pj1-f44.google.com [209.85.216.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BA10F606A697
	for <linux-sound@vger.kernel.org>; Mon,  7 Dec 2026 11:40:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BA10F606A697
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=X2wxuyy5
Received: by mail-pj1-f44.google.com with SMTP id 98e67ed59e1d1-3b44bdcea8aso2459063a91.1
        for <linux-sound@vger.kernel.org>; Mon, 07 Dec 2026 03:40:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796643625; x=1797248425; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Y3n31ktiECMeVBgWtv+bT6PAnn8Gq3qwx8OOWp2D+sE=;
        b=X2wxuyy5RxjL/mfw77S1atLuwa8P1ma5mq13s04rKTz4tlbFHkqUdzd07na2Mj6UF3
         CHs5s1XMJopcf2gsBEGwQI28B5DNSjo80rUNhiZzkn3Qod5SV0nl6966FOgVBiLrhqBw
         DgDfFFe7GHmNfMNWob0QSTCCyMvyFz4wQ+YDg1IUWTAlhy6JEGbBRFDDjaT6sQmS1dbN
         szE4jJdTJhwxoiDrSiI46natDeSUIhtSSG/4q/WUxg7XdJW4tg+GzTqZF8nIeMZDrSN0
         ObF7z+6mHLBBcyMUD4czSr9eCbCAHK0wD0o15+bsECN5BoXpLlk+vUObnaJn5ElQ043S
         lqaQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796643625; x=1797248425;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Y3n31ktiECMeVBgWtv+bT6PAnn8Gq3qwx8OOWp2D+sE=;
        b=zETHVH0lSbFPvggCwHXMb/iMCE6i0xagBYmDsyBWblVIEEgUDa7tfX93csmCWo92X1
         C01qIDCIm4YaRSYFxjNGNgJbfv82geqeV2Ecw+nntFoPMyazXfjZuZNZYwSkEX/8BdBm
         9I3OePXChhE/fRbwcip5c5khxkOpPO63pX+stcSz1nV7xBb3q/7uhsrJvhvASLBX5Kmj
         ZzJHmmLEkT3QpAcRqpYyfPdpqzgXrEb/W1mG8KE03pWHOEtKIpRrgopZatfHWkIer1C7
         yUFwnM/hVzEMVzfbYouLyec13z916gKPwaVdximpNE+eGIosM2Q6ghbnq5EwFxGT3GLr
         5zuw==
X-Forwarded-Encrypted: i=1; AL+hErHjTjpaGYNbQAuvyFXNR6Nm1WYsrLfnWMLoUIe9QRU9z8Wv4gFNuNHiD2HzarNDqFzcz9APnN6UAZ7nqA==@vger.kernel.org
X-Gm-Message-State: AB4q+uHUcbhp8MRyFVsESXwjZ9y5hWmWPlvIN6sWxn6A9L4sCVhv5qyN
	QnkAsi/G4/LbyZ3pOw3XNjsaS2QxVtVgpRCBEBTS4tWa6b249FWy+GBt
X-Gm-Gg: AZFdTZdhzsW7RkB2XSemvlTRlT8hXL3s6f9evYXDryb3dF4tsC0X8kbZ9Er8FEEJW8S
	QERLs3lDxfmgFLT7xD0yQJ+ZLvh0Enz7z/8dp5eZLNQSZr89bgcO69mawO9UczDLOZJ9kGPtEak
	baxzxtyR9tiLzaYUX9ZPKY/5hKDCPkf43Twmr3mUUB+9ov6b3C/wul1eyrvXxPhIfpw7yRnz7jM
	W6Sfoin1UzfVMEcgqbnq4S80usCGg98yc+vpux9tTfKTB/VVL/DINWEtvt8mAqQB/+prrP+AC3d
	jF5DkDSaBAsfJwEmPvTinjMy9gAd9GXNPFgeQ20f+5rvBKIisPhwD9S/lDZXnaaW/YeYlU9jnPr
	sI6rWU1QbJsCk7HxvzNQH4yVnOxY6U6cLfTuscImnlqlrlw9oKnYyTX7E9/zTX5KoRXpwZ71t9f
	ugVZo43Ixm8ALTe20az/UnV1VxdilXiyi3qPi8f9FE2MA5WzgC3DTmZnoWOJOcToHMVA9/nGv+n
	J40LGRRetoG1x6VWGa3JhcpeqIEHWGPZn7utq8ryEdX+b1o+ONCse2CgWZlACvYz3o4i+TOuhcm
	ZrFawFa6FAgXBp7YBZhtmU/67N8vBuWW6swc6yiTQbaw0GRJfv3oOTRtWfdioftG3P26+w0R3/G
	r0OZe52Qo+dCQEwrpFm+fNhGNEm2vwF/lLphEVOMfFCl9
X-Received: by 2002:a17:90b:3ccf:b0:3ac:9ad9:6afe with SMTP id 98e67ed59e1d1-3b5e0697cf5mr5974176a91.39.1796643624900;
        Mon, 07 Dec 2026 03:40:24 -0800 (PST)
Received: from phuc-desktop.. ([183.91.15.56])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5ddabfda4sm17178836a91.0.2026.12.07.03.40.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 03:40:24 -0800 (PST)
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
Subject: [PATCH 4/5] ASoC: codecs: da7213: Use devm_pm_runtime_enable()
Date: Mon,  7 Dec 2026 18:39:25 +0700
Message-ID: <20261207113926.491450-5-phucduc.bui@gmail.com>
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
 sound/soc/codecs/da7213.c | 20 +++++---------------
 1 file changed, 5 insertions(+), 15 deletions(-)

diff --git a/sound/soc/codecs/da7213.c b/sound/soc/codecs/da7213.c
index 53ed58ca9ab2..fe4f35bcffa9 100644
--- a/sound/soc/codecs/da7213.c
+++ b/sound/soc/codecs/da7213.c
@@ -2235,21 +2235,12 @@ static int da7213_i2c_probe(struct i2c_client *i2c)
 	pm_runtime_set_autosuspend_delay(&i2c->dev, 100);
 	pm_runtime_use_autosuspend(&i2c->dev);
 	pm_runtime_set_active(&i2c->dev);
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
@@ -2271,7 +2262,6 @@ static struct i2c_driver da7213_i2c_driver = {
 		.pm = pm_ptr(&da7213_pm),
 	},
 	.probe		= da7213_i2c_probe,
-	.remove		= da7213_i2c_remove,
 	.id_table	= da7213_i2c_id,
 };
 
-- 
2.43.0


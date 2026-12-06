Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796525337;
	b=jkxcovgs9ls3y0g/qavaAyx1cVvpL1zInZciFWijXADv/3dEbJnvUsNfR7X6S1I51khG
	 sVUr4tKVRrJF7JFIz5e9K3okqCmFxE4fq1l5QOcwV+nnisEtLiDsquVaZNNsYFg+XA7pt
	 5KJAnK8rXVQ4VC18JFI6NFRSQE6nlkm9xLbcZQ5dph+VberD1h7CNFZhe7xBKXzS/gVCd
	 j/eykIR/BXe5N3gAnP244ZyagV+cJZdS4iVypXHjJAqCEHHvjYE4/JbHQqqSDmSr+Dfb2
	 KRoeyL3Rd4XKfvcohWpYw7DPV1A12dWuwGiQAZ8iDydz/TXh04IRzdWi7AjwIrrixkw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796525337;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=AzRKsZicAVzVKHgry07Mr2HY0JzKVTiA3sjG4CENq10=;
	b=HeKanJz2dEV6nj4IQ0o1dxuDS2ioSO5pAWYrKvkziOlQUvH8C4bnx37/If1al3Ed0sPg
	 8yWRY2q4GHKPRx+FTBAcCJ+QrWoklimWwlGgNd9MQOWBpLMgdSYPJu3zWHbUMuqTWj0TA
	 bZQ4oqPiqaoN7qunrTvNdEXdRUPw1Wc+/4vcH3QxIcrx2jqspx3m5OXoQPsPNpdCIV7Hy
	 2f9wUJjrhKf6dYFydU2Tah5LMF57xyYRmbDiHhbkAFmXhwGGByM9ewze+CuZuqah1nxF6
	 K8nH88Le7+fck/0gbxFFlZvBb7HbR0LMy92S5NigzkWdJam2IeB9IhYLSJy8yuq958w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=K6qKGA2D;
	arc=none smtp.remote-ip=209.85.215.170
Received: from mail-pg1-f170.google.com (mail-pg1-f170.google.com [209.85.215.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3A90F606A322
	for <linux-sound@vger.kernel.org>; Sun,  6 Dec 2026 02:48:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3A90F606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=K6qKGA2D
Received: by mail-pg1-f170.google.com with SMTP id 41be03b00d2f7-cde827b7b95so955562a12.0
        for <linux-sound@vger.kernel.org>; Sat, 05 Dec 2026 18:48:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796525336; x=1797130136; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=AzRKsZicAVzVKHgry07Mr2HY0JzKVTiA3sjG4CENq10=;
        b=K6qKGA2DMfQWbg7dLr0oSyTURVHh3ELhfNYueKGOmA7GD3B/7FSocFFISap380amcO
         DIXfb834MTG5RdTkSmynjnGnX6Uyf9/WaCjXQ6MWckkSctWuxqFm8J/QUmoBR3BakvpC
         bUDSQYvz+9TGAFj4qIIfwGuHl2vE4IW8X+C//gGTZGQZ0lykuJV93PdQx2S3UVIuPqe4
         Juuhcfy0eCz+26rJjYpJpIMMwKbp8ZbDDxFYf6AeeVHIg2Smn6AsfOhNrJY/ggnoPRcF
         SEBceHvlE+4LWA/PqsHP8JT3lIAzZPmcs8DtbS4iKJoEfbwCEAKrmqj1doq5LnsjWdLT
         0BCA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796525336; x=1797130136;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=AzRKsZicAVzVKHgry07Mr2HY0JzKVTiA3sjG4CENq10=;
        b=lyOaJTRUJ4/RKil1Yo617BHLAJLz8N4ZgqiyOtxGsA8E3XAMym9tl8xytKn7wxw6i3
         TnaBe4lzkr3UJQOhvhW3unJRaD6lThy0SYzVkPt36V9pQKLRKJZIJ/f2tKEZTWfj36pw
         ix75wHfs+6VHn0S6FU1Q/v89JiB3i+f5t7kwAT4KcTTjVA6bfH3kTwnwWzv+1pnm7FkX
         MWHP93954eK9nv3dGS2yGFDR10++CjZg6cI5t6oqkfw00eQkskLBtlfUUOLNyHY4CkOz
         QbPOWljT76OLFuuXX3ddjCMQ96iAidIpvrfD7Bh+cZat+qEpuWCtr00Tx0BM5oK5TR0D
         Ih3w==
X-Forwarded-Encrypted: i=1; AL+hErHaVGeCyAhVePTZC03azVqqKznxhoZ/Wc3SJBxqAwc7/bf8W9Vhwt6hL7lz2V0AG/gfvwQbhfdcICOrsA==@vger.kernel.org
X-Gm-Message-State: APuU4Z9hVpgKBB/KHA9T94Jy70R6M3OTgd84SQtoGuHE50sBnY5MmlbF
	/Ortba5q4B/N2XrPH12tSEMINvFsDr0EClv9erKDIeOJmM36/DdI+gg0J/jM3KuH
X-Gm-Gg: AZFdTZfx1shMAnWK8o4omrpuva74WXHEkIHMqRWFZDishse+R5dBI5u2zV+KfuUQmwa
	zbdv5lVPfNzuvVL4TYeqkPb5B5fZ8+AS0AJJ+LZDnF1yhjfiB5VwzQw3M/vM2yuPw4lRavpjxyh
	ydAcl2i3hiR8AcOIMR+MQUT7r4jV/6WnELNnkRIciOYzas3fV8K/LkPUm3PgCFpbX5Di65n8rRD
	qsCZ6fdhzO0B2D6Lp7lPSVkM8C2Z83re1uVbLLmNXhZk6Y8qbHiWFeDBv3U7E/L5RM+8EN3kQsl
	bJc3R1+Uru82VuFwo6uRCX6U/NCUky78eQG8hIh8+Spbt0mdmCY/fvKQbLpYkr7YigWKuqreTHv
	Vj3OInxZdgbHBX50ctXMLGuAZK4k1tKAUK1dCtUdk1R/ATwdF0voUvrusRIDCKaRDhBY4FQr9P4
	0fkkXRXBVAMhs2WMeyfNZKBKm9XztYwtJxGlJwxVVHmeWpP8Ccn1HqxX4NYoF7xguD59Z1eEfdq
	ayqErAM9sTH7OmZ2KDGp15MSDBNVhoGWKE8IEqVR0B3eEc4v8YXcGnHsxYohTpI4RcM50k9d0Xy
	TJwsv4E/dYQ6IlBuMEEzB7gBkbQIBxA/iaCyQGzhK3yO+nsExfpYIgkHYuWQUYOwmT3R02gzCj6
	k5A==
X-Received: by 2002:a05:6a21:7018:b0:3de:b95:d50f with SMTP id adf61e73a8af0-41561939178mr6171889637.24.1796525336522;
        Sat, 05 Dec 2026 18:48:56 -0800 (PST)
Received: from LDYT9Q2G2M ([2a09:bac5:cad4:154b::21f:db])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce14ac081c7sm37523a12.29.2026.12.05.18.48.49
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sat, 05 Dec 2026 18:48:55 -0800 (PST)
From: Zhiqi Zhang <zhiqizhangg@gmail.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	rafael@kernel.org,
	Mark Brown <broonie@kernel.org>,
	Srinivas Kandagatla <srini@kernel.org>
Cc: Danilo Krummrich <dakr@kernel.org>,
	Johan Hovold <johan@kernel.org>,
	Liam Girdwood <lgirdwood@gmail.com>,
	Jaroslav Kysela <perex@perex.cz>,
	Takashi Iwai <tiwai@suse.com>,
	dri-devel@lists.freedesktop.org,
	driver-core@lists.linux.dev,
	linux-sound@vger.kernel.org,
	linux-arm-msm@vger.kernel.org,
	Zhiqi Zhang <zhiqizhangg@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH v3 2/2] ASoC: codecs: wcd938x: deselect mux on probe failures
Date: Sun,  6 Dec 2026 10:48:33 +0800
Message-ID: <20261206024833.37825-3-zhiqizhangg@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261206024833.37825-1-zhiqizhangg@gmail.com>
References: <20261206024833.37825-1-zhiqizhangg@gmail.com>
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

wcd938x_populate_dt_data() selects the optional us/euro mux and records
mux_setup_done. If a later probe step fails, wcd938x_probe() returns
without deselecting the mux.

Route probe failures through a common mux cleanup helper once the private
data is available. Use the same helper for jack reconfiguration and driver
remove so mux_setup_done stays consistent in all deselect paths.

Fixes: eec611d26f84 ("ASoC: codecs: wcd938x: add mux control support for hp audio mux")
Cc: stable@vger.kernel.org
Signed-off-by: Zhiqi Zhang <zhiqizhangg@gmail.com>
---
 sound/soc/codecs/wcd938x.c | 24 +++++++++++++++++-------
 1 file changed, 17 insertions(+), 7 deletions(-)

diff --git a/sound/soc/codecs/wcd938x.c b/sound/soc/codecs/wcd938x.c
index 1c4833584b..0ceec20d26 100644
--- a/sound/soc/codecs/wcd938x.c
+++ b/sound/soc/codecs/wcd938x.c
@@ -3167,6 +3167,14 @@ static const struct snd_soc_component_driver soc_codec_dev_wcd938x = {
 	.endianness = 1,
 };
 
+static void wcd938x_mux_deselect(struct wcd938x_priv *wcd938x)
+{
+	if (wcd938x->us_euro_mux && wcd938x->mux_setup_done) {
+		mux_control_deselect(wcd938x->us_euro_mux);
+		wcd938x->mux_setup_done = false;
+	}
+}
+
 static bool wcd938x_swap_gnd_mic(struct snd_soc_component *component)
 {
 	struct wcd938x_priv *wcd938x = snd_soc_component_get_drvdata(component);
@@ -3174,8 +3182,7 @@ static bool wcd938x_swap_gnd_mic(struct snd_soc_component *component)
 	int ret;
 
 	if (wcd938x->us_euro_mux) {
-		if (wcd938x->mux_setup_done)
-			mux_control_deselect(wcd938x->us_euro_mux);
+		wcd938x_mux_deselect(wcd938x);
 
 		ret = mux_control_try_select(wcd938x->us_euro_mux, !wcd938x->mux_state);
 		if (ret) {
@@ -3487,17 +3494,17 @@ static int wcd938x_probe(struct platform_device *pdev)
 
 	ret = wcd938x_populate_dt_data(wcd938x, dev);
 	if (ret)
-		return ret;
+		goto err_mux_deselect;
 
 	ret = wcd938x_add_slave_components(wcd938x, dev, &match);
 	if (ret)
-		return ret;
+		goto err_mux_deselect;
 
 	wcd938x_reset(wcd938x);
 
 	ret = component_master_add_with_match(dev, &wcd938x_comp_ops, match);
 	if (ret)
-		return ret;
+		goto err_mux_deselect;
 
 	pm_runtime_set_autosuspend_delay(dev, 1000);
 	pm_runtime_use_autosuspend(dev);
@@ -3507,6 +3514,10 @@ static int wcd938x_probe(struct platform_device *pdev)
 	pm_runtime_idle(dev);
 
 	return 0;
+
+err_mux_deselect:
+	wcd938x_mux_deselect(wcd938x);
+	return ret;
 }
 
 static void wcd938x_remove(struct platform_device *pdev)
@@ -3520,8 +3531,7 @@ static void wcd938x_remove(struct platform_device *pdev)
 	pm_runtime_set_suspended(dev);
 	pm_runtime_dont_use_autosuspend(dev);
 
-	if (wcd938x->us_euro_mux && wcd938x->mux_setup_done)
-		mux_control_deselect(wcd938x->us_euro_mux);
+	wcd938x_mux_deselect(wcd938x);
 }
 
 #if defined(CONFIG_OF)
-- 
2.54.0 (Apple Git-157)


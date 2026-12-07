Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796643618;
	b=2HT7Y8KzO5zch3woIc5myKqo9Dvh5hLjwiRFSoRJzuzKCeT7zfGNGswo3I94zTmTQzSW
	 sX1E+XM6G77NFHAsO4JFygJHtqyf+y0A297VR3k7b9pTyPLVrM5uyoRDiJHNQut16C3/b
	 7v2xxiQ5BSXVhgm4N1viigYaaZFKIDr6C8qfZ2UQgYMgQKs7hfO4oPdTZwK4DhVhqRK7W
	 BOCjcXAAr+6kSMZ7Bho1RejWg5BqDMZVZ/bUkr1bD8NSwky64lZvoaeK+dUySVrI3ye/V
	 JwNOBQBaitN8/JLJcplt7Xh6O09ekynFkxaH3D8mJ7cyVelB/yOaYUW0JvkOQVIZKyw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796643618;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Zqe82R11yQMRH888cs2+dvvz+kiVwQJDMwiAVCgqnIM=;
	b=WZPcoJMtE8OE4s9aqbYIEtC79wklph6qixs6kbEtDKhGgteNoeDVL2n2rEC9rYYDfXwT
	 9LdyTB1ascjwlX5h7meLhjbLtwciavu1tTwrHR3cbiV4qT/MKEQdkH9EI+DOrNe1b4kkt
	 K4QLvww/5YLQU2o4g97omihlaY63umkdu2gwXIec1Uyd8EVdqj2SQFOx/70Nw8QQhVDY4
	 msJ79bu88piMHOgo74+Bf8TYMrdeiZ0XUuiNciwMZtT1YulElbWY2ZGWXOMUczpbwG8Rx
	 sAo6RSF7PvHNNhQxymMW77a5adJ0QYJCBvhCdwegVKFeV6ExXKaTod6blgX6KZkxa3g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VQfNFka+;
	arc=none smtp.remote-ip=209.85.215.175
Received: from mail-pg1-f175.google.com (mail-pg1-f175.google.com [209.85.215.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 39E01606A6B8
	for <linux-sound@vger.kernel.org>; Mon,  7 Dec 2026 11:40:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 39E01606A6B8
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VQfNFka+
Received: by mail-pg1-f175.google.com with SMTP id 41be03b00d2f7-ce14d974ca7so210141a12.0
        for <linux-sound@vger.kernel.org>; Mon, 07 Dec 2026 03:40:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796643617; x=1797248417; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Zqe82R11yQMRH888cs2+dvvz+kiVwQJDMwiAVCgqnIM=;
        b=VQfNFka+SeLvRZ0YWik33A+V48u+RUkVpZozFcT2L3LolDXdCPOiTK3/wQx2P87U2V
         PsXBhkYPwUnRFdgfJIjQtdkKxImn68MDvZw7Ia9j+ZgjHd3phoGdegmc1YLHAUTfsgnz
         hfJ0X/H8WOtJ/Mz5XqqwjDTD9225k8IvapzwXfbNipn6BgW8A3OZCrBUWUuEyVys9W6a
         G5gwozysdqKTmX1ueL1SzXIyJUmSivNa1P6lvPfTg26FQKYhdaeSCT2gRWilYhzFe1C9
         ONYevE4dZWtlju7pPGJHRxDuvCxWjYqvdNnNooVIZFZFR5JvcYHO6gsHxLNHSUVhi6tg
         6zxQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796643617; x=1797248417;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Zqe82R11yQMRH888cs2+dvvz+kiVwQJDMwiAVCgqnIM=;
        b=pXidSZ+ben36tyCqOUAGreDabcMHH9dH54lkq1rlsn4z3NVYbLcwhEBFSkFQVWusr1
         p2DNVEcSate2C2s3D1zXKXQYSUjHA258phm97Anl+NErVHSriReBGCQfDtxLXI7schKh
         Ja6fKCpr7TQcomX0FyNbi9Zm+W5cQSTih1Gehf6g10H3EH8yrYelILa0kYqzzoVi44rd
         oBSYJFCGX6WUJKaTluBxAIMm6dFWUVFvDdozpSzXcGfQDCffxs6dH+o54OoNF3LCbJUv
         ivGXFjg6dfK4n3DDoo/5eZ3arema0lkzXftPz/4jMMss1eHS8cp0hjIrAxgKn0rvcRr1
         Q4qQ==
X-Forwarded-Encrypted: i=1; AL+hErHKdfnEinQg2toXA8qUbqAgdO/QTHVXQcOpt//hOVHFKqWEZmqyqSMw/BElYXSP/Li0yQPF2gOkiF/Z/Q==@vger.kernel.org
X-Gm-Message-State: AB4q+uFiAVuP0NHS2NE7iDuC5z15QZXLHxn+wqvrsjZaSgRMigmXJ/6n
	rB3J+ws2RmK71p1ErCP8JWOUyYWRwgo5t+I0oDYLJM22UgGkOMX6LlYd
X-Gm-Gg: AZFdTZcHfjJjgthmdXoodys3VE6Ci2dO3w438m0YyKZP2pG6gTzPLtQyPrX58tBLJcw
	4pJ9QT6V4fuX6DfZO4oC0AX8AblWWAgMInP3YhXxVjHvTGHT5BJslzM1jVGLXxUC0ABMDkYA261
	aitaJf/bQcJx+qtpIGqMDIIvJdTICWVblg2JjwJWkrVcZjBnruXxlUHnLlcr5YQV7STz3ITaqgg
	yT5GDgoPycY2q68rtruEhwQ4XpkPJYEPzxEjVPQXsSx5+4+Hd/fG1ICWaIq2SBeQOuMy8i+Hj/k
	OU8i+ZuWg9NKrSW6vt9RwZ2Ue8j1AIfUxhQ/OTSbsvozrM9g1DoakJcuB/BhBCkWPb0bTqQ4baV
	mc13qZFXdwR9w3hvAxo4VS+sg6OvkA423lYTn1tcJzPgm2GAyjnWihE21O4nsc4nK65k/d8pwsN
	GUty+lhb8MvFi1+XdPhjZqKeQpZFg7WH5vQdSj2iOEUIYzvLz1x6LaBpNlyiAP4kcrN9vzTMscR
	ihA66tWg9d6kAiN5vHxPvZhvHTROqFmW+OpY1fbD0ZYDxbDr3oCPo+zA4nhMIH4DX2IF85wl+QY
	YSFMUC26wA9A9Daxo1OAm5AoiJjRERkdyF3lfTWlGY15TozArx1INXEQkGho3DUKSaPwsRHtNR5
	63gXd93ow+/wucisM4jg36i1AcOv+lRIHuiO/lvwrgF1R
X-Received: by 2002:a17:90b:4ac5:b0:3b1:b66a:c05 with SMTP id 98e67ed59e1d1-3b5e0623a77mr8346162a91.14.1796643617490;
        Mon, 07 Dec 2026 03:40:17 -0800 (PST)
Received: from phuc-desktop.. ([183.91.15.56])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5ddabfda4sm17178836a91.0.2026.12.07.03.40.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 03:40:17 -0800 (PST)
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
Subject: [PATCH 3/5] ASoC: codecs: cx2072x: Use devm_pm_runtime_enable()
Date: Mon,  7 Dec 2026 18:39:24 +0700
Message-ID: <20261207113926.491450-4-phucduc.bui@gmail.com>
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

Use devm_pm_runtime_enable() instead of pm_runtime_enable() and drop the
now-redundant cx2072x_i2c_remove() callback. Also enable runtime PM
before registering the ASoC component.

Signed-off-by: bui duc phuc <phucduc.bui@gmail.com>
---
 sound/soc/codecs/cx2072x.c | 22 +++++++---------------
 1 file changed, 7 insertions(+), 15 deletions(-)

diff --git a/sound/soc/codecs/cx2072x.c b/sound/soc/codecs/cx2072x.c
index ee6abe6eddca..0ad205dbcce4 100644
--- a/sound/soc/codecs/cx2072x.c
+++ b/sound/soc/codecs/cx2072x.c
@@ -1672,22 +1672,15 @@ static int cx2072x_i2c_probe(struct i2c_client *i2c)
 
 	dev_info(cx2072x->dev, "codec version: %08x,%08x\n", ven_id, rev_id);
 
-	ret = devm_snd_soc_register_component(cx2072x->dev,
-					      &soc_codec_driver_cx2072x,
-					      soc_codec_cx2072x_dai,
-					      ARRAY_SIZE(soc_codec_cx2072x_dai));
-	if (ret < 0)
-		return ret;
-
 	pm_runtime_use_autosuspend(cx2072x->dev);
-	pm_runtime_enable(cx2072x->dev);
+	ret = devm_pm_runtime_enable(cx2072x->dev);
+	if (ret)
+		return ret;
 
-	return 0;
-}
-
-static void cx2072x_i2c_remove(struct i2c_client *i2c)
-{
-	pm_runtime_disable(&i2c->dev);
+	return devm_snd_soc_register_component(cx2072x->dev,
+					       &soc_codec_driver_cx2072x,
+					       soc_codec_cx2072x_dai,
+					       ARRAY_SIZE(soc_codec_cx2072x_dai));
 }
 
 static const struct i2c_device_id cx2072x_i2c_id[] = {
@@ -1717,7 +1710,6 @@ static struct i2c_driver cx2072x_i2c_driver = {
 		.pm = pm_ptr(&cx2072x_runtime_pm),
 	},
 	.probe = cx2072x_i2c_probe,
-	.remove = cx2072x_i2c_remove,
 	.id_table = cx2072x_i2c_id,
 };
 
-- 
2.43.0


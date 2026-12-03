Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796287917;
	b=uOUh8Rlqu7GdUXwk4Jq3GhA5qLTCzwlXuUd20swDrxj68l6WrYYJaJGfeyCDaKa9/vHC
	 LZltQaxuFkzYGTQTtiPY0c8X1uUjcqx2u77v6MQ3Y4SIh0WHvNj5p12+Mjkdp4NE3jar9
	 YGF1mXnXdIbUe20s2uvnEDoODyoNP4TQ/o/qfF8WhM19JxF8Ki3tui+OoW5wetSLi9oEf
	 d/ZlsVgKx6FkOXWAHL8MxCSLYitsz8ysjyasujWL/rLNjex08TidQadfiK/dO9QF1oV+M
	 h0y3MdOzFmh3in3je90HBwi7gwXC62pkhIun5pBUAAUUGaca1SUzj8yoJPiZ+YmrLwg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796287917;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=V3YlNhhuf2Yco7e2pUD4j0ggYxqqI3uL3tBoX+88A5k=;
	b=pWG0sHIBPWa9LxiMSDXo3g/Ka3zVrWG71CaFhoNTjVyc+tcK4/grvsFBz1JvvC5f9p8Y
	 NButu3cP0vwOuMUCBcXfCqL59CB5p7vPgj8rOTRUTE49xTWkPkgEnyEHbiSenopwqxhGC
	 EsUY6IhKcBOBwVkXRO0kjUviVsgV989Ky131g+5noFS2+WWuvaHwiK/IRHDM6IZFX5I6S
	 xeqb33ImNy4iZFjVmPi+Xk6e0I2awNFMhYvRlhknhxHeZNTvv5HYPjyNYydoo7Zp5kjad
	 gjpfmfpzdb+FyTNsyK4X66gOC/1QLHc/vaOQOIVI0aoh3kFVPeP6lTcR5s+fAELgFpg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amarulasolutions.com;
	spf=pass smtp.mailfrom=amarulasolutions.com;
	dkim=pass header.d=amarulasolutions.com header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google header.b=P5CvFfXB;
	arc=none smtp.remote-ip=209.85.128.42
Received: from mail-wm1-f42.google.com (mail-wm1-f42.google.com [209.85.128.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C84B0606A681
	for <linux-sound@vger.kernel.org>; Thu,  3 Dec 2026 08:51:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C84B0606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=amarulasolutions.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amarulasolutions.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=amarulasolutions.com header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google header.b=P5CvFfXB
Received: by mail-wm1-f42.google.com with SMTP id 5b1f17b1804b1-4ba013938d7so129582885e9.2
        for <linux-sound@vger.kernel.org>; Thu, 03 Dec 2026 00:51:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=amarulasolutions.com; s=google; t=1796287915; x=1796892715; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=V3YlNhhuf2Yco7e2pUD4j0ggYxqqI3uL3tBoX+88A5k=;
        b=P5CvFfXBDgLiray/tmezYzLSn3VqA6PsdVRhm1hHBBaGCwiwJzBfAlX35ABZmK3kc7
         mSG5hDZceaWe0QiYIHLZxWdp9d4ceSdxAguQS43i6iGTHmiYMOzU/rBD6ouduPbep6gC
         GCJxwKBSHD4S4nlkp1u20SbXX+EEQN39BnbpI=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796287915; x=1796892715;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=V3YlNhhuf2Yco7e2pUD4j0ggYxqqI3uL3tBoX+88A5k=;
        b=esgz58EgC0/IIjElI3f5OAEITjPWFgzpe/dyGD+Y/es3fRjtWmfUZZQW93aICk6PcI
         B9z78ueK58F5BfBiU3WBmp3KHYr8w8BIgpanoPV2JzteMPRC51kOm0wFIJd3KzM7M44w
         /x0pGKin2ePKY7Ma44dyxn6FMtIWU6lqCu/JNCdzR2gooKAKHEUgXsX9+PNkXG5egdHN
         /hoKUX6FJQFymg2ECyhaLIF7Uz/8JWryhLjG9Vb722IyB1S0UG7Lnjb5Zr/d8FmuutRH
         MdqL2GP/i0ZHiy/gPqMFHq5/OhqGiIoyQrRuYSw4nTIfeVfnBwiMtWq8RQII9ZsKAOnK
         ZoHA==
X-Forwarded-Encrypted: i=1; AL+hErEatTYeV1Fj8QUet1W6I4y1UYkgiYAZssgktBZ4PfcYhi3wCwMPbM73hpWmTG8pifhPNu6zMGHy7c539g==@vger.kernel.org
X-Gm-Message-State: APuU4Z+iQeRKeWxym5/i9lSVZYX1RjLwF6bZ13lyguxF6wv83gVWtaD0
	bHKoaEPGWAjZLasI01RSECABfafgAQDobwdkWaV8LtIPhVcq4KKaJCaId19/Y/QVYYY=
X-Gm-Gg: AZFdTZdnlbUWMZlartpknXd4eMSc34hfvgYcBnTffyaQt/bYnr7X7sxXv7pbHCCeivg
	4xAIm/TCZ1mwKMJYt76yMELh8bHVRJq9L7ZXKeqVFibFbL4eJ6Czd0cRFilXF57SQELT/cHY8A9
	5ZCo2ERMhOMQcz6qQrwAHUzuJznn2/rZ3UqE+wUU5a7vL+3idS0VLvT8RQeVohBJH9gr+lLYJLi
	Fx+d0Oq/Qo8A0+WgZPdFn9UxrIuiO/uOFNjeTbH2WqvDcvMCI3pMgd9eX7BR1SktDyCHqsCuD7k
	afWPz3JuWCkmCLWUL5kIsz86m3XHUi/hcEO/Yy1h7v6xf9rRMglkDPA7yrbcYCpGYq3MOzwKpxy
	FbBgXrdnCg+FrxIE7GIxl8XVTq0rjOAUNASn0kNdDn+U5xP2ljak9KyJRt1WUG79Glz4z/4TMdH
	pJkzedwjz5YoUqjMK/RYVofs0bwfg/KO+IQMBuzU7cYE6taC37EVsDBLQJlbPmz/CpWnbYfOxQs
	y8Y/VJNyMdR2av9qwitanLSuQj3UMXN3a3OoCXuTx4zR95RHPJQImNhDhXJ2fhaQmVsqnZlourk
	S2621QBX9bXOPBeEN+iqf8lHN/gyaCGJj0WPzhDQOU+4C4QALDw6PQcyiDN5Idh6zwwd/t+R1Ud
	cEPX8GObbvQ==
X-Received: by 2002:a05:600c:34d0:b0:4bb:6a5a:7839 with SMTP id 5b1f17b1804b1-4bb889428eamr868419535e9.34.1796287915412;
        Thu, 03 Dec 2026 00:51:55 -0800 (PST)
Received: from localhost (dynamic-2a00-1028-8382-0206-0000-0000-0000-0a68.ipv6.o2.cz. [2a00:1028:8382:206::a68])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbe005543esm62479815e9.5.2026.12.03.00.51.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 00:51:54 -0800 (PST)
From: =?utf-8?q?Roman_Smr=C5=BE?= <roman@amarulasolutions.com>
Date: Thu, 03 Dec 2026 09:51:31 +0100
Subject: [PATCH v3 4/5] ASoC: pcm179x: Add compatible string for pcm1796
 and spi_ids entry
X-Mailing-List: linux-sound@vger.kernel.org
List-Id: <linux-sound.vger.kernel.org>
List-Post: <mailto:linux-sound@vger.kernel.org>
List-Help: <mailto:linux-sound+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sound+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sound+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sound+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261203-work-v3-4-e8a96f1c44e8@amarulasolutions.com>
References: <20261203-work-v3-0-e8a96f1c44e8@amarulasolutions.com>
In-Reply-To: <20261203-work-v3-0-e8a96f1c44e8@amarulasolutions.com>
To: Peter Rosin <peda@lysator.liu.se>, 
 =?utf-8?q?Martin_Povi=C5=A1er?= <povik+lin@cutebit.org>, 
 Lars-Peter Clausen <lars@metafoo.de>, 
 =?utf-8?q?Nuno_S=C3=A1?= <nuno.sa@analog.com>, 
 Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Shenghao Ding <shenghao-ding@ti.com>, 
 Kevin Lu <kevin-lu@ti.com>, Baojun Xu <baojun.xu@ti.com>, 
 Sen Wang <sen@ti.com>, Jaroslav Kysela <perex@perex.cz>, 
 Takashi Iwai <tiwai@suse.com>
Cc: asahi@lists.linux.dev, linux-sound@vger.kernel.org, 
 patches@opensource.cirrus.com, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-amarula@amarulasolutions.com, 
 =?utf-8?q?Roman_Smr=C5=BE?= <roman@amarulasolutions.com>
X-Mailer: b4 0.16.0

The PCM1796 is fully compatible with the PCM1792A.

Signed-off-by: Roman Smrž <roman@amarulasolutions.com>
---
 sound/soc/codecs/pcm179x-i2c.c | 1 +
 sound/soc/codecs/pcm179x-spi.c | 2 ++
 2 files changed, 3 insertions(+)

diff --git a/sound/soc/codecs/pcm179x-i2c.c b/sound/soc/codecs/pcm179x-i2c.c
index 5337bcc7c62c..e81e20fadadf 100644
--- a/sound/soc/codecs/pcm179x-i2c.c
+++ b/sound/soc/codecs/pcm179x-i2c.c
@@ -32,6 +32,7 @@ static int pcm179x_i2c_probe(struct i2c_client *client)
 #ifdef CONFIG_OF
 static const struct of_device_id pcm179x_of_match[] = {
 	{ .compatible = "ti,pcm1792a", },
+	{ .compatible = "ti,pcm1796", },
 	{ }
 };
 MODULE_DEVICE_TABLE(of, pcm179x_of_match);
diff --git a/sound/soc/codecs/pcm179x-spi.c b/sound/soc/codecs/pcm179x-spi.c
index 192fee90c971..4b873f2986c7 100644
--- a/sound/soc/codecs/pcm179x-spi.c
+++ b/sound/soc/codecs/pcm179x-spi.c
@@ -31,12 +31,14 @@ static int pcm179x_spi_probe(struct spi_device *spi)
 
 static const struct of_device_id pcm179x_of_match[] __maybe_unused = {
 	{ .compatible = "ti,pcm1792a", },
+	{ .compatible = "ti,pcm1796" },
 	{ }
 };
 MODULE_DEVICE_TABLE(of, pcm179x_of_match);
 
 static const struct spi_device_id pcm179x_spi_ids[] = {
 	{ "pcm1792a", 0 },
+	{ "pcm1796", 0 },
 	{ "pcm179x", 0 },
 	{ },
 };

-- 
2.56.1


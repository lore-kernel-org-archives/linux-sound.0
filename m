Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796152330;
	b=BMDHr2aGtUxWuq3zFDDeQZXSrVJ5eqwKoJ+vj4VvNNA9EfYNR6N77IfS2ncLd/MLcaes
	 nkjtDvX1cShsAvxOYt7o6pSXoKMjWccFGitwDOX5WHSLdaXViqddV7u8OayFKqRdxTmnW
	 wx0qFOopnmYcieV7QQMqLpQXDfe4dBHHZgCSG9s/RCoDvYlz9SqseBk+AiASF7n2cEBiy
	 zr1ONrJ0C4KfMjr++H/6/zc+txqi2p+EYKHDZzCVX2Y3pb9ZgELnJWDR26oP68sVwXSjy
	 tHXZyiTVthUMPmqrU1KrGpUwR3z/ri0ujUiHuh75kwIlzlZH8VYiRSXNgiaQunfwVzw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796152330;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=SbFRPVz4KIde8EpViT+xCf8pMj0zM9wA90cVn7uocm0=;
	b=FyVScKAQ24Rao+7QHWF9JagjYwb3n1qFSIoDesuS73nh2xIihlR4HP0DFJosM7m2Q7c+
	 weZancmFBN9gz1Wn3zQkJhImueE1q1jHRFswismN4SRsJ26pAXkrx20AR9kjBUVpGCuZd
	 KazltJLus8drFY5Xb+o/7BvXoaw5K6rtPXJ8uxdur+VQDiBf6O0q5fhWBlf3bQrQasSSy
	 vScEcwBaScbT9KF3jU0MKpnTxOhclpSy5knWKW53hoAzUleK8Q0n7Fdt8QGyHCjWVSHFw
	 gwBxyATxZ/+rx0+PzkKUqyNrSTzgqbLtQE7H6NY7lWQL/gbRHhZOyr1uunqF2qb7sxA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RjzCFh5u;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 07A5E606A31A;
	Tue,  1 Dec 2026 19:12:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RjzCFh5u
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796152329;
	b=pqZlSaudkgGlnz2IvQ4ELpEbuGM6MSSY6WOymTt1+MD8S4OWt2ZFSSMPUFI8/s7715Rk
	 j9MYecPrbzOwX410NSi8+mh43gq8cJiKC7JQcIdKBiWu+1W3n/ouMQ6okFezSl4MG6WIN
	 C9/VebqujciDIEKfs+R/RHkTcWu9CAlne/lRu0UeIo5QMTQxRP9kLtaemNR+RNLUrGdOs
	 uZiWNfqNVI8E1dKl4GY8AiiPSWunovxMNn7u1+gke5kqpHA5Eu6KmovbkBCSnfS7/mpZY
	 WdtN02xPh7v4T3enzGggdWlCYywompJgv9nRsgUSAZzLxW+hAdHSnuYVWbkr9Rk5NrA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796152329;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=SbFRPVz4KIde8EpViT+xCf8pMj0zM9wA90cVn7uocm0=;
	b=X6S3EIKcCB7Tl7oz7rasDrdMlrLq3nWEP+foxc+Z8suE0QmwobpWVmvafXriSk/cOJOJ
	 RdI5ODRHa+7k4xnOMSCf9LIEdDlfhP/2ZBAIX8l1u1BhGHbIGGBqfPDv7f4uT7UekU39K
	 VE44VzIKuWGa2hD8D6oTqFRlu8PR/MSEIeoZvcoIqUfbWDqxHLyUabY2iAEf4jz4PnuAx
	 LNeTqIEP12LdUmOeotr0lGwDU4wEQK8AXMUy+pkD4nR+l2Kb8GPbzpGAXQJ9dleoEchTB
	 j9EPqyWQzZg6/eSrqBC1p1jrVphsYfl8jEkJZw/XfA+6McVzK8Z93iNvTdxzRDyhMcQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 900211F000C1;
	Tue,  1 Dec 2026 19:12:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796152329;
	bh=SbFRPVz4KIde8EpViT+xCf8pMj0zM9wA90cVn7uocm0=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=RjzCFh5upSaH69IuC4/44qpEJAlJfu3YYOdLA/MtyyGSHlkrmXYn7s4txOwIc8avl
	 RK18+S/ehIVyehIRNZg9Qv8xoU9h53gmSSLj/te/SdUoQNTNIimXKvDQLP/n6fKFDo
	 6ai0VIMc72dSSMQzHgih+whZkkxbRu8bC0yHUoDZGUXr3iOC8uhPw0wsnwT9nNXZW+
	 A+DjMahh0G10fn8TffbmlTzcWmviBmeaHIx8x9wljYNR37O/ukiYdCt9ensgl0x071
	 3rLXXPqwfalde2UsM0Rt3EoBNCO9ErQHfWvJ2efY/u3qljRDeXkRxuhKKqjHsENcaI
	 RbEj/4OijICjw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 1D9D24EF68;
	Tue,  1 Dec 2026 19:12:05 +0000 (UTC)
From: Arina Kharlamova via B4 Relay <devnull+arina.kharlamova.mbzuai.ac.ae@kernel.org>
Date: Tue, 01 Dec 2026 23:11:58 +0400
Subject: [PATCH 2/4] ASoC: codecs: mt6358: Fix Avdd supply leak across card
 bind/unbind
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
Message-Id: <20261201-s2p-asoc-bind-v1-2-2f9fb8031225@mbzuai.ac.ae>
References: <20261201-s2p-asoc-bind-v1-0-2f9fb8031225@mbzuai.ac.ae>
In-Reply-To: <20261201-s2p-asoc-bind-v1-0-2f9fb8031225@mbzuai.ac.ae>
To: Lars-Peter Clausen <lars@metafoo.de>, 
 =?utf-8?q?Nuno_S=C3=A1?= <nuno.sa@analog.com>, 
 Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>, 
 Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>, 
 Matthias Brugger <matthias.bgg@gmail.com>, 
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
 Peter Ujfalusi <peter.ujfalusi@linux.intel.com>, 
 Linus Walleij <linusw@kernel.org>
Cc: linux-sound@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-mediatek@lists.infradead.org, 
 Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796152323; l=2556;
 i=arina.kharlamova@mbzuai.ac.ae; s=20261123; h=from:subject:message-id;
 bh=JMVfdpD5W46zQWdBa/YCFbViIWlpGEYqW9HDF/lU71U=;
 b=pocO4MHJ7NiI/PwKRqxWyc0PTMJwmThkMOZLKI2N3ZKcOq7rk4Y/+hfC6I2m9XbMuI04/xn18
 c8/pTjlwAuQC4md2yZLXl8DyPlzWXVWlj6xqzbxndIyYF/w7xQbFKxo
X-Developer-Key: i=arina.kharlamova@mbzuai.ac.ae; a=ed25519;
 pk=DzQWwMpUtJvSDuzprqvRdbrC72n4Sq8dW6cq3NRt2Mk=
X-Endpoint-Received: by B4 Relay for arina.kharlamova@mbzuai.ac.ae/20261123
 with auth_id=1625
X-Original-From: Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>
Reply-To: arina.kharlamova@mbzuai.ac.ae
Content-Transfer-Encoding: 7bit

From: Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>

mt6358_codec_probe() gets the Avdd supply with devm_regulator_get() on
the platform device and enables it, but the component has no remove
callback and the supply is never disabled. The component probe runs on
every card bind, while the devres of the platform device is released
only when the codec driver is unbound. Each card bind therefore adds
another regulator consumer and another enable, and the supply stays
enabled after the card is gone. When the codec driver is unbound,
_regulator_put() hits WARN_ON(regulator->enable_count) for each of
them.

Get the regulator once in the platform probe, so that it is released
after the component is unregistered, and disable it in a new component
remove callback.

Fixes: 6a8d4198ca80 ("ASoC: mediatek: mt6358: add codec driver")
Signed-off-by: Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>
---
 sound/soc/codecs/mt6358.c | 19 +++++++++++++------
 1 file changed, 13 insertions(+), 6 deletions(-)

diff --git a/sound/soc/codecs/mt6358.c b/sound/soc/codecs/mt6358.c
index 42b131dc5107..69f6040473c4 100644
--- a/sound/soc/codecs/mt6358.c
+++ b/sound/soc/codecs/mt6358.c
@@ -2338,12 +2338,6 @@ static int mt6358_codec_probe(struct snd_soc_component *cmpnt)
 
 	mt6358_codec_init_reg(priv);
 
-	priv->avdd_reg = devm_regulator_get(priv->dev, "Avdd");
-	if (IS_ERR(priv->avdd_reg)) {
-		dev_err(priv->dev, "%s() have no Avdd supply", __func__);
-		return PTR_ERR(priv->avdd_reg);
-	}
-
 	ret = regulator_enable(priv->avdd_reg);
 	if (ret)
 		return  ret;
@@ -2351,8 +2345,16 @@ static int mt6358_codec_probe(struct snd_soc_component *cmpnt)
 	return 0;
 }
 
+static void mt6358_codec_remove(struct snd_soc_component *cmpnt)
+{
+	struct mt6358_priv *priv = snd_soc_component_get_drvdata(cmpnt);
+
+	regulator_disable(priv->avdd_reg);
+}
+
 static const struct snd_soc_component_driver mt6358_soc_component_driver = {
 	.probe = mt6358_codec_probe,
+	.remove = mt6358_codec_remove,
 	.controls = mt6358_snd_controls,
 	.num_controls = ARRAY_SIZE(mt6358_snd_controls),
 	.dapm_widgets = mt6358_dapm_widgets,
@@ -2393,6 +2395,11 @@ static int mt6358_platform_driver_probe(struct platform_device *pdev)
 	if (IS_ERR(priv->regmap))
 		return PTR_ERR(priv->regmap);
 
+	priv->avdd_reg = devm_regulator_get(priv->dev, "Avdd");
+	if (IS_ERR(priv->avdd_reg))
+		return dev_err_probe(priv->dev, PTR_ERR(priv->avdd_reg),
+				     "failed to get Avdd supply\n");
+
 	mt6358_parse_dt(priv);
 
 	dev_info(priv->dev, "%s(), dev name %s\n",

-- 
Git-157)



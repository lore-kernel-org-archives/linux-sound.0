Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796296377;
	b=CR34QGqUWDafyZk5SMNjbHiKzKb0+AO7u6qZDP51QtTbUJ02EgxQnhjDKyvhxd0u+OCl
	 eDt83R8rahRKXOMKmf29XhLtVoz6HfGyvuL++tm3x6z1Tuz6dBSuSbY0LVu9UwmIsdQtp
	 Fi6ZA/nJn7IforBT3p19B7NxSzPPpMavVBl2/+A7bfWjVDFFIU2ygICICMuTmCO2fN3ae
	 2t4VdtvEOQC5UmCuLD0JyOBjFS0ydiPG7ZH2fmcgwZuxy8mJyfIq577KHAy1OLI2552kL
	 vjJj2BaWt80c96cFxbYozMozQvkh9kvnicoEHGSW/KMmLt9C3D6002eLpoAki6NpgtQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796296377;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=8Ot4y5Q2/XB34mWgfic0PZSuzwUhRm3k9SFaZe5jwqA=;
	b=UCQ+ds80ewIGqKbx03E8vX+83evZf9wkqRwU3FAKR6YqQGkGvkNohnWKy/oCtoMOjR+D
	 BsTnUf0WVfCkWXyFlY4ueMWGjKCeE6EEBKkxR5e3rFz6AKyXhMVtKCJjkJckr6Q1hg+aC
	 Ba7pc2fGlG/zQ1hL4TbReEm9I5qbdeNbg69uCNWS4bQXB2MfLbQXUOGsPnlHRBLFZl81M
	 9y0netGJO0FZM2QXCe5+djG6OJX3eB3+yketEjqpv6b08GBwk8gBUgQrAqfhTC2jpe/lB
	 RZ3QjzLZQ2L+L75BNrMyhZDyVRDIXcktQ0q4yuzxN24jEU97dC9MeF+KlY2ulUFybAw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bx7ur2a6;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5DA93606A32C
	for <linux-sound@vger.kernel.org>; Thu,  3 Dec 2026 11:12:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bx7ur2a6
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796296377;
	b=EB9TYu3EtG3EkDwlheqD1prqXwDx3fWV2T6tPRaYL24C8APAEdEtEsQD2UQbuHUBbbib
	 5x+ZQTZmMTmAqe7M94WNoTVa5L7W+dpVk8xoNYfzTGUC4bX0MMqxembONeG/H1O+Y8qGl
	 +5LYU8W4Kn9cYsx9d1KxvCpcOumdt5YyBl5yCHlihFrwSkIK9qh37nPy0dY9vZ5CscUhT
	 sxB8rB+YpHckdXcAvonvrl3alvxo/QB8iFHnMYaK2unuYsdBRrvqQgjoP6Gh/hg4Pj2hk
	 ozykPqmA/QxZJd4GUHwnLeUpjxjcNXCFxnTX53OaU9QrG8m7Q38e/KyL21TDv30JMfQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796296377;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=8Ot4y5Q2/XB34mWgfic0PZSuzwUhRm3k9SFaZe5jwqA=;
	b=xzNcuvialc7exjpsgZgNEmlUB/cwRGpAaVMF2M6ceu0nkWV30y9flDCdDiNtf8xxSOMH
	 n7ZHlwDvSJ4aydrriqYqUfxF2g5XZpfryLJhseyC+FTYcZy8hRrbtgLR9MnQRCTI/ElgV
	 SmmZSpx78G8W8lZ840biMRSv3/Vyuwn5mpaSpI95BQtiejf9aXw3tIZnel/CtviwXrEnB
	 N6V8132Slpqbv1on++Ett66ykO+BL19UwFoQAPsF2mJIpr9yh0PIV+QAGg0uuj775Owfh
	 DmTDsirfPwsjQoZATWQBzNHU5IhUXAaXX2cY8tJ06bm0y3JKB/kVrnMd7AXjF21EOFg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id EA9C11F000C1;
	Thu,  3 Dec 2026 11:12:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796296376;
	bh=8Ot4y5Q2/XB34mWgfic0PZSuzwUhRm3k9SFaZe5jwqA=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=bx7ur2a6XDeEVTzDxdMwV1XSx5mIJJwE+QsTbPxr9P9Udk3wKKiJk0zz/TYVyhS7k
	 1CbmDIIlNy4DLCCal+Xpq7z5IKcWTfgoHB4I2gSzU5txO/u8AdmGUESQYAeiP707tG
	 zD8uOI2YFC4tKeGMC5iknnKlYo7n6Je+wyWl8QI4hV0MEG8s83vffW+51zygXRdVdr
	 rcUszb1qDiKlQU/YJBSp0JMryfGAALYWqhKY/DqoJHRPzHLmHdVj8eYwZClvuufZ9E
	 YdywSBXbcg1CoILQQs7prDKXPrqzouVGOZ6GQS/YUm7pOPt8CPAirW1UgxCx5ywxQj
	 OWyc6RITdWflw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 736F34F92B;
	Thu,  3 Dec 2026 11:12:55 +0000 (UTC)
From: Arina Kharlamova via B4 Relay <devnull+arina.kharlamova.mbzuai.ac.ae@kernel.org>
Date: Thu, 03 Dec 2026 15:12:34 +0400
Subject: [PATCH v2 2/2] ASoC: tas2552: Enable the supplies in the I2C probe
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
Message-Id: <20261203-tas2552-rpm-v2-2-7292beb88b1f@mbzuai.ac.ae>
References: <20261203-tas2552-rpm-v2-0-7292beb88b1f@mbzuai.ac.ae>
In-Reply-To: <20261203-tas2552-rpm-v2-0-7292beb88b1f@mbzuai.ac.ae>
To: Shenghao Ding <shenghao-ding@ti.com>, Kevin Lu <kevin-lu@ti.com>, 
 Baojun Xu <baojun.xu@ti.com>, Sen Wang <sen@ti.com>, 
 Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>, 
 Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>, 
 Dinghao Liu <dinghao.liu@zju.edu.cn>
Cc: linux-sound@vger.kernel.org, 
 Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796296374; l=2887;
 i=arina.kharlamova@mbzuai.ac.ae; s=20261123; h=from:subject:message-id;
 bh=qkOf0957NvRajKkpUB0s4HpZfPQdoJ5D+coBtwn42Pk=;
 b=9EHs9Dik1nB57Gfb4zwcQGf6f1JFxXj9/sl87rpi/b/ffTQqpo2y6D4kiJgYgVjn0l/bXy6fF
 WMJFFBb8xJ7AUaC+1ORGJu76xoMGnMMXLWk5U0gpNEHZD0E7d8I++Nh
X-Developer-Key: i=arina.kharlamova@mbzuai.ac.ae; a=ed25519;
 pk=DzQWwMpUtJvSDuzprqvRdbrC72n4Sq8dW6cq3NRt2Mk=
X-Endpoint-Received: by B4 Relay for arina.kharlamova@mbzuai.ac.ae/20261123
 with auth_id=1625
X-Original-From: Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>
Reply-To: arina.kharlamova@mbzuai.ac.ae
Content-Transfer-Encoding: 7bit

From: Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>

tas2552_component_probe() enables the supplies, but
tas2552_component_remove() never disables them. Each card unbind and
rebind raises the regulator enable count by one, the supplies stay on
after the card is gone, and unbinding the codec then hits the
WARN_ON() in _regulator_put().

Disabling them in tas2552_component_remove() is not enough. The device
is still runtime active there, and the runtime PM callbacks access the
chip over I2C both after the card is removed and when the codec is
unbound.

Enable the supplies in the I2C probe instead and disable them from a
devm action, as max98396 and da7213 do. The supplies then stay on while
the driver is bound, except across system suspend with a card bound,
and runtime PM keeps controlling only the enable GPIO and the register
cache.

Fixes: 5df7f71d5cdf ("ASoC: tas2552: Support TI TAS2552 Amplifier")
Signed-off-by: Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>
---
 sound/soc/codecs/tas2552.c | 30 +++++++++++++++++++-----------
 1 file changed, 19 insertions(+), 11 deletions(-)

diff --git a/sound/soc/codecs/tas2552.c b/sound/soc/codecs/tas2552.c
index 0f0c6f1afde7..af270acfd74f 100644
--- a/sound/soc/codecs/tas2552.c
+++ b/sound/soc/codecs/tas2552.c
@@ -596,15 +596,6 @@ static int tas2552_component_probe(struct snd_soc_component *component)
 
 	tas2552->component = component;
 
-	ret = regulator_bulk_enable(ARRAY_SIZE(tas2552->supplies),
-				    tas2552->supplies);
-
-	if (ret != 0) {
-		dev_err(component->dev, "Failed to enable supplies: %d\n",
-			ret);
-		return ret;
-	}
-
 	gpiod_set_value_cansleep(tas2552->enable_gpio, 1);
 
 	ret = pm_runtime_resume_and_get(component->dev);
@@ -632,8 +623,6 @@ probe_fail:
 	pm_runtime_put_noidle(component->dev);
 	gpiod_set_value_cansleep(tas2552->enable_gpio, 0);
 
-	regulator_bulk_disable(ARRAY_SIZE(tas2552->supplies),
-					tas2552->supplies);
 	return ret;
 }
 
@@ -706,6 +695,14 @@ static const struct regmap_config tas2552_regmap_config = {
 	.cache_type = REGCACHE_RBTREE,
 };
 
+static void tas2552_disable_supplies(void *data)
+{
+	struct tas2552_data *tas2552 = data;
+
+	regulator_bulk_disable(ARRAY_SIZE(tas2552->supplies),
+			       tas2552->supplies);
+}
+
 static int tas2552_probe(struct i2c_client *client)
 {
 	struct device *dev;
@@ -742,6 +739,17 @@ static int tas2552_probe(struct i2c_client *client)
 		return ret;
 	}
 
+	ret = regulator_bulk_enable(ARRAY_SIZE(data->supplies),
+				    data->supplies);
+	if (ret != 0) {
+		dev_err(dev, "Failed to enable supplies: %d\n", ret);
+		return ret;
+	}
+
+	ret = devm_add_action_or_reset(dev, tas2552_disable_supplies, data);
+	if (ret)
+		return ret;
+
 	pm_runtime_set_active(&client->dev);
 	pm_runtime_set_autosuspend_delay(&client->dev, 1000);
 	pm_runtime_use_autosuspend(&client->dev);

-- 
Git-157)



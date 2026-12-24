Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798105823;
	b=KdRQoOINMQWk7r3TX9oK2BPgT+rRbk5bhKZwsyps54FOKNdj78bEY5IdeuCZsKFVqItY
	 1xNLr9kf00u8ZkPUBezQl3N+t1ZYBGpwhNh8ZWHLk0fSK41lstzEltCg8Ui28u08lFe37
	 9MmUVQwSbRCgjCSQRCqC5xnH77CZy0VEV2PYmbbK2kAhgshFWO2tjveQ4KvHq0J9ecfUA
	 SYt+pkl0sd2QMxsDbStFOETmp4cw/nXElEay9bHtYFQvbld4WkPi/rmZNPQNRWyJUj4rP
	 CCOBIpCDHrbXkkm0FnP3XxALMuM001vnnOxafwtVTtvyNMDQd7YpRS1Lps5hvZjp1Hw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798105823;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:
	 X-Developer-Key;
	bh=PKER8qfhVG0pdEzuZHxPtC5EHBiJtvib6UUC5DuqteM=;
	b=zWrEsBYguMlLpUw5cUxc4j5ICGk1u1f95bH8mkPUq2ZzvH+540VZZSqnZUi8KHN23gd3
	 noMRS3rtEkFOo7rs8uqgoOwGr+iNT5ZjqVE/osjBiOlN/j8oRZFFJpR/PansupL5Y0ANu
	 cSTjS785KFuKNTQqprH+pEqjgJ1BCeUxBU+CWCUTSWZgdqcrLnQCivFCBlmNAi64CNCQR
	 FXr6sIDO0+99Tnt15WL0h7mrhb4mVYMyaR5nPlPM27uCJpKwS9JtrnwH5JeHR4p1I+Fur
	 n53CYC2UWRyz3oXfgEmUNh+H8hCW8nLuhvgCRVKntGpMPRWiplInk5YQa4QwV50g+BQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=flipper.net;
	spf=pass smtp.mailfrom=flipper.net;
	dkim=pass header.d=flipper.net header.i=@flipper.net header.a=rsa-sha256 header.s=google header.b=wSOSXgEB;
	arc=none smtp.remote-ip=209.85.221.50
Received: from mail-wr1-f50.google.com (mail-wr1-f50.google.com [209.85.221.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 98808606A31A
	for <linux-sound@vger.kernel.org>; Thu, 24 Dec 2026 09:50:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 98808606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=flipper.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flipper.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=flipper.net header.i=@flipper.net header.a=rsa-sha256 header.s=google header.b=wSOSXgEB
Received: by mail-wr1-f50.google.com with SMTP id ffacd0b85a97d-4ef78b685b8so2089305f8f.3
        for <linux-sound@vger.kernel.org>; Thu, 24 Dec 2026 01:50:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=flipper.net; s=google; t=1798105821; x=1798710621; darn=vger.kernel.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=PKER8qfhVG0pdEzuZHxPtC5EHBiJtvib6UUC5DuqteM=;
        b=wSOSXgEB+4ycLFTsPmHr0lPcSsyopUMPHo1LMU9R0Qh1/8s5yk8eY1tkoaCcBdbsvv
         r/+L5SvaRUexAZtwxxJ0kJBJqsud6LcuVeMOeolxavnugkPezcy0wLPiUZSLDf9HdX48
         4zbk1+iw3cCgg3loWGe6g4pgHr/qz/Cmc0ISLeIftSpsQhnVv54BBNik/Pl1q7mCWoB4
         UDIP69Aj2nszJ8n2meGabobFq4pwNuslhkrHdpMS9ZmJ7fqKnY87KfPKi9mn1KtaMbyo
         wD3RfGvExW3YENaM08L3TCSz8WDhixtjgqPXxuF378ktlpw3FVGJ9+fV4y5NAuxHHGcd
         S1kg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798105821; x=1798710621;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=PKER8qfhVG0pdEzuZHxPtC5EHBiJtvib6UUC5DuqteM=;
        b=pBUGnTYPOicOwc/0z2Sb7hu3gdM46CCrNJYtWEoIMGimsT91wIByHvJhhQhNU7S01I
         WoSEUkED1VG4V2kA8cCRxvPCeaPtwhSLdrCFqbgzG8lDK6GYrhc+j8cvxZQmKVYmgeVm
         Z22l0JYXDNWJyYZO/jj6OijepSW7k6AfuHiW+LyclOSZn+Pkq0Eb4p+NxRJZbMr917E1
         4F/tYCLYEtVfIIR+bHsmIZucWk3D1lGG43QfvH1MheMdkERBJWf1HAV9D1nUnSjfOPVC
         HkYL+FZz5sBaYaL69SgBpTniIl/XrsoW1CxY8ShE0LAAcfOYR2M8Z/KquJR8LfNoCHic
         IGYw==
X-Gm-Message-State: AB4q+uEBTlALnv8Ozi5GovwQ+U59VDyWsmeg/t2hrRP1roRGRkSTBf30
	erfvkp95bGkL5mND4w3X5zBHgomb6WPmsDxxe6EMmze7IfsWp8tlhiG9nPcKygu5P/0=
X-Gm-Gg: AZFdTZfEYMebH+7FrFC7mZGj3zrEMAjYGgqXcUTWwvMkwxumQgwiADEPpgVtsXtxUyl
	sXmcRIgJbXz3ygSKPgRwycnmnbSJZ/dflXQE9pmxc93l2citKraoBFhazETTRhS6b+r+oHJfhAX
	tA82GWaTSfu4arsyboLP9j0SLkgbPJ9BRYUoVxfEURk/ZvQti49SW5VsQcX1se28+nWZ06WKZCb
	wDH+Ffj94yx8HY6bsQ90LxzOC4a8HPEyuQ9L8esD8sZu3hsYsdmFM7+c+6HOX4wv568901FVv8G
	aG7WuNufeoKK/YJIPFoBVG+mohhoImtdgKZ7G73HylrUopjp+X1Npu+raLEUZyh+D+1tkJUd+3m
	VuQXiKjP5GnjSTYM2YhXmCxE2ywmyFjHdgb5uDziykxD2NoMGnbu6toQ+znpPTUr0W5S1GjmE87
	qBwoeexY75M17RA7TCDhiZRq+b7RiQoeLECpgn4nO77mYGfAeJEzlyrWE5Qu97TTKZX+/PskI7Q
	i/toMA5zKsQJZqYmaDZ7uxn3hg9KaSTtE/P9Inj9UnCuyjrlnu8MAIt4VG1vy4V3grU53JYLvuL
	X1CXjjEYjH4Rn5jPYaN4wCjqDOVBxhgzTAYrjBfzdt7IlUrgv3udwRQ1VBn29dlDGL3kVOknNNa
	Ee8kPcBSID7qpMiOzjx18jTIB872obsL+9tmV9NEgf5zHSN+P
X-Received: by 2002:a05:6000:18a7:b0:4ef:1733:990 with SMTP id ffacd0b85a97d-4f00dc01f9bmr16109728f8f.33.1798105820987;
        Thu, 24 Dec 2026 01:50:20 -0800 (PST)
Received: from alchark-surface.localdomain (bba-83-110-133-2.alshamil.net.ae. [83.110.133.2])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f1413a372csm10678877f8f.16.2026.12.24.01.50.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 01:50:20 -0800 (PST)
From: Alexey Charkov <alchark@flipper.net>
Date: Thu, 24 Dec 2026 13:50:17 +0400
Subject: [PATCH] ASoC: nau8822: Disable the supplies after unregistering
 the component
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
Content-Transfer-Encoding: 7bit
Message-Id: <20261224-nau8822-disable-supplies-v1-1-a2e6712b89d1@flipper.net>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMwQrCMAyA4VcZORuwYZvVVxEPTRc1MmpprAhj7
 76qx+/w/wuYFBWDU7dAkbeaPlOD23UQ7yHdBHVqBtrT6Ih6TKF6T4STWuBZ0GrOczsgH30/uMj
 jITC0PBe56ue3Pl/+tsoPia/vD9Z1A04DkH18AAAA
X-Change-ID: 20261224-nau8822-disable-supplies-b98451cb67ab
To: Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>, 
 Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>
Cc: linux-sound@vger.kernel.org, stable@vger.kernel.org, 
 Alexey Charkov <alchark@flipper.net>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=2828; i=alchark@flipper.net;
 h=from:subject:message-id; bh=DxTVT40fNb45VfHC1t/s8l9De99X7p9aVmmHFKNirnQ=;
 b=owGbwMvMwCW2adGNfoHIK0sZT6slMWTrvLp7zoDjP9fTj3NtOhP7r/jfv5V961rgn62+QkFdG
 7tlJ6y91DGRhUGMi8FSTJFl7rcltlON+Gbt8vD4CjOHlQlkiLRIAwMQsDDw5SbmlRrpGOmZahvq
 GRrpGOsYMXBxCsBUJzcy/FMSr1MT57o/V9dKJHuTtPe3rNXPZxlzRi/+9nvX0xstjiGMDI3aZ6/
 N4wgzle2PW5DGlRnuKn52atd93c/3dt3ieRlziRsA
X-Developer-Key: i=alchark@flipper.net; a=openpgp;
 fpr=9DF6A43D95320E9ABA4848F5B2A2D88F1059D4A5

The supplies are disabled in .remove(), but the component is registered
with devm and is therefore only unregistered after .remove() returns.
Tearing down the card then writes to the power management registers of
an unpowered codec, and every one of those writes fails.

Disable the supplies from a devm action registered right after enabling
them, so that they go off only once the component is gone.

Fixes: f8e7cd48e5b3 ("ASoC: codecs: nau8822: add support for supply regulators")
Cc: stable@vger.kernel.org
Signed-off-by: Alexey Charkov <alchark@flipper.net>
---
 sound/soc/codecs/nau8822.c | 27 +++++++++++++--------------
 1 file changed, 13 insertions(+), 14 deletions(-)

diff --git a/sound/soc/codecs/nau8822.c b/sound/soc/codecs/nau8822.c
index 9814d3b88724..0fa981cd2834 100644
--- a/sound/soc/codecs/nau8822.c
+++ b/sound/soc/codecs/nau8822.c
@@ -1187,6 +1187,13 @@ static const struct regmap_config nau8822_regmap_config = {
 	.num_reg_defaults = ARRAY_SIZE(nau8822_reg_defaults),
 };
 
+static void nau8822_disable_supplies(void *data)
+{
+	struct nau8822 *nau8822 = data;
+
+	regulator_bulk_disable(NAU8822_NUM_SUPPLIES, nau8822->supplies);
+}
+
 static int nau8822_i2c_probe(struct i2c_client *i2c)
 {
 	struct device *dev = &i2c->dev;
@@ -1224,34 +1231,27 @@ static int nau8822_i2c_probe(struct i2c_client *i2c)
 	if (ret)
 		return dev_err_probe(dev, ret, "Failed to enable regulators\n");
 
+	ret = devm_add_action_or_reset(dev, nau8822_disable_supplies, nau8822);
+	if (ret)
+		return ret;
+
 	fsleep(100);
 
 	/* Reset the codec */
 	ret = regmap_write(nau8822->regmap, NAU8822_REG_RESET, 0x00);
 	if (ret != 0) {
 		dev_err(&i2c->dev, "Failed to issue reset: %d\n", ret);
-		goto err_reg;
+		return ret;
 	}
 
 	ret = devm_snd_soc_register_component(dev, &soc_component_dev_nau8822,
 						&nau8822_dai, 1);
 	if (ret != 0) {
 		dev_err(&i2c->dev, "Failed to register CODEC: %d\n", ret);
-		goto err_reg;
+		return ret;
 	}
 
 	return 0;
-
-err_reg:
-	regulator_bulk_disable(NAU8822_NUM_SUPPLIES, nau8822->supplies);
-	return ret;
-}
-
-static void nau8822_i2c_remove(struct i2c_client *i2c)
-{
-	struct nau8822 *nau8822 = i2c_get_clientdata(i2c);
-
-	regulator_bulk_disable(NAU8822_NUM_SUPPLIES, nau8822->supplies);
 }
 
 static const struct i2c_device_id nau8822_i2c_id[] = {
@@ -1274,7 +1274,6 @@ static struct i2c_driver nau8822_i2c_driver = {
 		.of_match_table = of_match_ptr(nau8822_of_match),
 	},
 	.probe = nau8822_i2c_probe,
-	.remove = nau8822_i2c_remove,
 	.id_table = nau8822_i2c_id,
 };
 module_i2c_driver(nau8822_i2c_driver);

---
base-commit: 742bc5bf1c12d4ca86de3d45fc3347781332dd54
change-id: 20261224-nau8822-disable-supplies-b98451cb67ab

Best regards,
--  
Alexey Charkov <alchark@flipper.net>


Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797010433;
	b=eWSlLcQOReGTtp7DNgotNqgM//Cyt5+a8V4hG63XxEbA/GRglyFevd3FFVUM/eq82RnH
	 qOWtjLIJPqdV6//c1qulOlyWk84BOgPtX+kv6h2Waed/47OLVvjcIlBCZDlU6L7fRuD9m
	 xM4L03QCqH41knRUeuJ5+8GO5pK9lucJf5uFRFZBSONfrDlf4IRlFzAjlj8Isq/PVOIHh
	 84XNsZLmDsPIOq5Cjby50Jn4my54RWFBCMpqnusWJAP9aBDOGLxaz1//T1dPnpX/2UrD4
	 NpSBUzxXc5JlAEciyivzr/3dXcrDbZIGx2DkYn+06plNCDLcxz5c1k7oIrZpBc3EW6A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797010433;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=LdCNCw/camke1gX7qr7ke9eBmp257BXriNQ6MSw5kWU=;
	b=HRzpyXpL8FaD+o+GIP3vtLLZvfYjw1PNNhB8j6rf87tN0W6nj2/DJASMwlZICDzC5etN
	 U7HHMSPVVE1nLSww15RECZMrNpPGzbUw2d75A/uvcdOaR2eKO45AimvDUeWVclDcY77+Q
	 rvMKLTpKyS2A5XSob/fqRY4N6JPe/X3iiZJD8sQuBoQ0BDQYs/4ekvf+OCzZgRZgH0C8z
	 BRnj+P92IZuJ35mLcEJKn6Ak7ezDD0LCnAd8Q2ALnn5C/wWqHNvosM+fKAk4uBhhPcYQQ
	 lLM+5d3cB7fH6hjdcLEqSYMYX2QkXEnbfw1bJGGAbdrsR+BeVNKYANQHpsVtMVDPeTg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="OW9Hipg/";
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 24E6C606A31A
	for <linux-sound@vger.kernel.org>; Fri, 11 Dec 2026 17:33:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OW9Hipg/
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797010433;
	b=urBFURZ5baNJ3SpD89TmLHMVOpOq4GjQ/x9fLe1vP+8GY4hip0/iZcASXpCjXzUyMN1b
	 ksOhpaB8bt4bkwUshuU7efn5sGB3ZJYGimiZ3mAl2zzlpHOjyP6lelQ81T3fpJ79n2dt2
	 p4GCYequrmVBQugYRPawgDIs5cP/uBSLPBoSJi3Bn0LWu85JKhomVihjsD5ZVxSvtslWN
	 CXXAGmVYwNvxcDRnuG/mkRmC2h7LI8ZSmMNMToNAWA5w/br0yN4hUOOWZ4KJuq76etvYP
	 kvsUE8ujSxZwJDOpGy/SnFcmiG4Z2m4rXRoXk1nbsIv/AiqF8ZSpmFouQc3miyF8GcQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797010433;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=LdCNCw/camke1gX7qr7ke9eBmp257BXriNQ6MSw5kWU=;
	b=I8JBfqx7wuzj8eIbYclXotHAWaZrJ74+4nlcYZ3KVelSYGDpUf3FJCHMLZYlxcUl91P2
	 Uzeqa0fKAK8CEHqYckzCuFOxR9fSmoLqPbEdV8Tg+QhsahSWTXcfS8xtbGRdO9/jv1Isu
	 gDbwKarEZIQfkbjmNxZDt6t9ZxsPlepGeRPHtOf73D43OexfwjRXEugwsGZT7y3BcBK0h
	 w3ICTbQ4c9MDW8jotaSxhCHzYUNG+CZNcoAvWtNlC913MR+eXF2I8TtY4Qpe6mfJ+NyPW
	 DQowB48cVqeDpMUYjTAWvLMCBsSxOgBTbyA+6AosTwGBMM0/RO5e99zFYwwUst5N/gA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 6F6F11F01562;
	Fri, 11 Dec 2026 17:33:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797010433;
	bh=LdCNCw/camke1gX7qr7ke9eBmp257BXriNQ6MSw5kWU=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=OW9Hipg/QIVAuGHdF1BWd9/PSt0ro9FQR3PMHYz4+QPgDx1QWaXh94Qd4RMaBtByn
	 4SX6/Ep0YkCqijgOJ+Fa6oQF4XvQDuLBfw7rbtXxrU2v/G4A0cOQQetghm4NUQfcYl
	 ggyEfJR4cZVBKi3MUqYwMGxevx1+5eO7rYogMcLoCTbSbgCuv7JfRjnJagT62bAfHH
	 dRQ/+pu3P+WEB4WOGJug7YRlanDPYSEPejb8dyWF0WYVmVJV/FnkX4aLL6qAit8RUK
	 08uZvMH4O/y8qZY9CvkpvyVpkTGjlUksRAwq9qTn1D2LTrqFzO13Y/ODyf/ZG8vjx1
	 Y7f6RoZhbeCnw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id DDEFD5291B;
	Fri, 11 Dec 2026 17:33:51 +0000 (UTC)
From: Valery Teslenko via B4 Relay <devnull+teslenko.70.mail.ru@kernel.org>
Date: Fri, 11 Dec 2026 21:33:43 +0400
Subject: [PATCH] ASoC: amd: acp3x-es83xx: Add HP GPIO active-low quirk for
 Huawei BOM-WXX9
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
Message-Id: <20261211-for-next-v1-1-17a958c7598f@mail.ru>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMQQqAIBCF4avIrBMcFyFdJVqUjTUtNNQiCO+e1
 fKD/70bEkWmBJ24IdLJiYOvwEaAXUe/kOS5GrTSLWpE6UKUnq4slVbGoZoNEkLN90iOr++qH36
 nY9rI5ncPpTwe/GP3bAAAAA==
X-Change-ID: 20261211-for-next-0208f10d81e1
To: Vijendar Mukunda <Vijendar.Mukunda@amd.com>, 
 Venkata Prasad Potturu <venkataprasad.potturu@amd.com>, 
 Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>, 
 Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>
Cc: linux-sound@vger.kernel.org, Valery Teslenko <teslenko.70@mail.ru>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797010431; l=2093;
 i=teslenko.70@mail.ru; s=20261211; h=from:subject:message-id;
 bh=VJkIaW5nXWP4sdODftttfPj2YO6JfcAxu43PeGqkEvs=;
 b=CbNB47jv2DLW6t1liqs+CwEvQkvLX0E3WZcHcKTipfiHizirDZxS66Bzcjc7I2okEIejE8wXV
 8bw5ip+xroKCuI/vOyBJOhE/ZdtaApjds6ttznOD5QgOgsuq6DZyz5x
X-Developer-Key: i=teslenko.70@mail.ru; a=ed25519;
 pk=FBrjmQ7YCgEgjHXYqVy9ZaVOH58+EL9HXhZXxN8FgXs=
X-Endpoint-Received: by B4 Relay for teslenko.70@mail.ru/20261211 with
 auth_id=1843
X-Original-From: Valery Teslenko <teslenko.70@mail.ru>
Reply-To: teslenko.70@mail.ru
Content-Transfer-Encoding: 7bit

From: Valery Teslenko <teslenko.70@mail.ru>

On the Huawei BOM-WXX9 (M1010) the headphone amplifier enable GPIO
(_CRS GpioIo entry 1) is active low, while the driver unconditionally
configures it as active high. As a result the headphone amplifier is
driven with inverted polarity and there is no sound from the headphone
jack.

Add an ES83XX_HP_ACTIVE_LOW quirk bit and enable it for this model.
Speaker GPIO polarity is unchanged.

Tested on Huawei BOM-WXX9 (M1010) with kernel 7.3.8: with the quirk
applied, headphone output works.

Signed-off-by: Valery Teslenko <teslenko.70@mail.ru>
---
 sound/soc/amd/acp/acp3x-es83xx/acp3x-es83xx.c | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/sound/soc/amd/acp/acp3x-es83xx/acp3x-es83xx.c b/sound/soc/amd/acp/acp3x-es83xx/acp3x-es83xx.c
index d0ba84182..e5a0205d5 100644
--- a/sound/soc/amd/acp/acp3x-es83xx/acp3x-es83xx.c
+++ b/sound/soc/amd/acp/acp3x-es83xx/acp3x-es83xx.c
@@ -30,6 +30,7 @@
 
 #define ES83XX_ENABLE_DMIC	BIT(4)
 #define ES83XX_48_MHZ_MCLK	BIT(5)
+#define ES83XX_HP_ACTIVE_LOW	BIT(6)
 
 struct acp3x_es83xx_private {
 	bool speaker_on;
@@ -237,7 +238,7 @@ static int acp3x_es83xx_configure_gpios(struct acp3x_es83xx_private *priv)
 	priv->enable_hp_gpio.crs_entry_index = 1;
 
 	priv->enable_spk_gpio.active_low = false;
-	priv->enable_hp_gpio.active_low = false;
+	priv->enable_hp_gpio.active_low = !!(priv->quirk & ES83XX_HP_ACTIVE_LOW);
 
 	priv->gpio_mapping[0].name = "speakers-enable-gpios";
 	priv->gpio_mapping[0].data = &priv->enable_spk_gpio;
@@ -364,7 +365,8 @@ static const struct dmi_system_id acp3x_es83xx_dmi_table[] = {
 			DMI_EXACT_MATCH(DMI_PRODUCT_NAME, "BOM-WXX9"),
 			DMI_EXACT_MATCH(DMI_PRODUCT_VERSION, "M1010"),
 		},
-		.driver_data = (void *)(ES83XX_ENABLE_DMIC|ES83XX_48_MHZ_MCLK),
+		.driver_data = (void *)(ES83XX_ENABLE_DMIC | ES83XX_48_MHZ_MCLK |
+					ES83XX_HP_ACTIVE_LOW),
 	},
 	{
 		.matches = {

---
base-commit: 14dad104f01665a81d402cfb57179b36516b5271
change-id: 20261211-for-next-0208f10d81e1

Best regards,
--  
valery teslenko <teslenko.70@mail.ru>



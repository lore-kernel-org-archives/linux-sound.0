Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796153108;
	b=AHJrKG/2ZzI8mioQU1uMxPGYbHOMxReowgtGBCJ0tJSzTHeGrBjXtPso3mYYrWq36FpB
	 TaWc16WfJ62rwvsntAuGg4seJRGPL8G+11N+sGjZpnwyHttBy6j7PjwrNE7mLH/xAf80v
	 PZs39FkB8AYmnCyJJx06/F9gUCXvMOt9y2w8eUCWhELHvc4ZiYT5ujFCk5v5vVT4fiu4R
	 42Oz6UHv55/YfvJEkRDPCdYUCdum1tu+XhALKUy6LH5HSZqOaB5JMj6rblYToYMmBUGqA
	 BDPZAKhAdY2F0SLE6G6FPQMG/pTL2aiPrPLIfd6jxbM/CCZEL8TkCoHzFxV7PM7P1dQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796153108;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=xXzdV2YU68Ump6H51o67jiUZrtbCi7+7+fEbIxH2ZJo=;
	b=FkFmPgoRFNqZg8sjsCvG4C0RWoUvDjzQRbN8PxmP4nwI4nDh2pgZW0R1AvxssnQBmXe6
	 L0dMU2b6XjghyXikPaaHCc5FYC/Ke//PMdYTIBuBKIYQ6Wyn5pxEpyAoirL+jpHI/silW
	 FoWy7PTZIgdsYXRCBLSPYajK79xtqm/xIkyT6C1OrfKMpA2JscOU8BVrOs7e/mv8CNE5g
	 hPLn2eBbBPVAbtBqRcFd2RxaJSFg3t//pIBPoiInj1rvqaz94pw7BatHRSxwP5mVf1hF1
	 8nuQ3kH+st9iZuf6KlofHNEqW7E7HAl1FYsCOzF3H5x2su39f+mSfr0aivfwKAQG9ag==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NBAw109v;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A54F1606A31A
	for <linux-sound@vger.kernel.org>; Tue,  1 Dec 2026 19:25:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NBAw109v
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796153108;
	b=iYLtI63HADJijoczKwRJasszVoUhxwlkeFilYzMQw/tLsGYrO/jT7HD+Zzg87E60NcMk
	 VCX2zrLpCZnyA0nSSD24DKkMNy8+YPnciF3zYJf4ofFkISkRVt1HrFIQFHiezPnXkBKCX
	 B78JB8xru4TRjLb1/BHgFwLpTpM9qbfZZTLHkHAoxM700EGYR3QWfxDxlhWhm7BqYYnoA
	 5H1WBoaV195KUAoABqnXpumf/eJgWkKvEKP5wEJV2zPK3Jed6SrCl0x84GVlJxzhTmkFk
	 wxJsEbpCUAQqjla4l0RewAFI7NDO5mmQbqFZqM3r2lcUuepsqlc72rtSV1sBDsbLSaw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796153108;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=xXzdV2YU68Ump6H51o67jiUZrtbCi7+7+fEbIxH2ZJo=;
	b=JamT3cNNjyTs3eciVqKvV2xy6SwmrhSbZEmofPmhi/VIHz2HhCCDxCpxEWKkD7igJ8FR
	 cxd9dBWJ1vEjI60O9RGHIo6PEabOOmF+SeV6RGunBM+mw2Vi6gl0w4oBOeo+hyotM8b3c
	 GbXKfcv57KbfZ0S0gExN160URbxrWiDhlky+Or+MvP3trbUUNQ2vCihq6PkPV03ZHoU7b
	 5ER1cvMUlI5yI9dOItKSwAwDxe3g1eeI9hqBdQWr1VD+PEfNa6YiVVdmxa6GHyUylaklR
	 dHSuDguxJ6X/thgDxUdVPcdqlU49fQAhJdO8i+AATioH7Tu9Zj4WoBFn+PIpsNnvp9w==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 1C07B1F0089A;
	Tue,  1 Dec 2026 19:24:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796153108;
	bh=xXzdV2YU68Ump6H51o67jiUZrtbCi7+7+fEbIxH2ZJo=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=NBAw109vRH2S1S5ohGksVlmCuVK1TMitJJ8Ch6BBMVgBIq2GJ7D2bSQ6K5oqEJG+p
	 E+wJJQk4/49F7bt5J+LSR3MOp+I3aLkkfkfkI1Mq8vmhwwMYZ1LPNWg1Ffw+af2GNC
	 zX0k/r4tiUmo3jkaYsDzULAEoGOUZYwRYi9IrY9pebWljWwf7rA8TXT5/ZSV7fpBNC
	 6XPSfeB+gttnt/R9DxTtu8PifwKB0h+rovVK6/KAMYe153YzG517l8rqqTaL2sEpFN
	 jQynHmw0KSxq9NLv7FkVmc41gtMPjmUypASfK22fJbf4EAKSG/nAlyXqeyzsq9fBg9
	 uKj48LfgQEslA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id A267C4F000;
	Tue,  1 Dec 2026 19:24:57 +0000 (UTC)
From: Arina Kharlamova via B4 Relay <devnull+arina.kharlamova.mbzuai.ac.ae@kernel.org>
Date: Tue, 01 Dec 2026 23:24:52 +0400
Subject: [PATCH 3/6] ASoC: codecs: aw88081: Free firmware copy on component
 remove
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
Message-Id: <20261201-awinic-reprobe-v1-3-febeb9df7d6a@mbzuai.ac.ae>
References: <20261201-awinic-reprobe-v1-0-febeb9df7d6a@mbzuai.ac.ae>
In-Reply-To: <20261201-awinic-reprobe-v1-0-febeb9df7d6a@mbzuai.ac.ae>
To: Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>, 
 Weidong Wang <wangweidong.a@awinic.com>, 
 anish kumar <yesanishhere@gmail.com>, Liam Girdwood <lgirdwood@gmail.com>, 
 Mark Brown <broonie@kernel.org>
Cc: linux-sound@vger.kernel.org, Marco Giunta <marco_giunta@outlook.it>, 
 Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796153095; l=2292;
 i=arina.kharlamova@mbzuai.ac.ae; s=20261123; h=from:subject:message-id;
 bh=Xcp2sZGo0USs7QrCbcOwV9JKZNrUaWjqkRppGmgqExM=;
 b=9bIdb8zy/VSDLTUbuvi0nsCEvMpkYrjCXGMZlEoHpbVnQX0RU4Y+IaIGNs50u9b7zoizkKBcd
 JK8vnPbpMRLA0xUoiEus0M6Wdb5CcIpcba76452cMJTzpiBrYiQ8t6x
X-Developer-Key: i=arina.kharlamova@mbzuai.ac.ae; a=ed25519;
 pk=DzQWwMpUtJvSDuzprqvRdbrC72n4Sq8dW6cq3NRt2Mk=
X-Endpoint-Received: by B4 Relay for arina.kharlamova@mbzuai.ac.ae/20261123
 with auth_id=1625
X-Original-From: Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>
Reply-To: arina.kharlamova@mbzuai.ac.ae
Content-Transfer-Encoding: 7bit

From: Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>

aw88081_codec_probe() copies the firmware file into a buffer allocated
with devm_kzalloc_flex() on the I2C device. The component probe runs
on every card bind, but the buffer is freed only when the I2C device
is unbound, so each card bind leaves another copy allocated.

The copy has to stay while the component is bound, because the profile
descriptors point into it. Allocate it with kzalloc_flex() and free it
in aw88081_codec_remove(), after the start work is cancelled, and when
the component probe fails.

Fixes: 88264e4f0b66 ("ASoC: codecs: Add aw88081 amplifier driver")
Signed-off-by: Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>
---
 sound/soc/codecs/aw88081.c | 11 ++++++++---
 1 file changed, 8 insertions(+), 3 deletions(-)

diff --git a/sound/soc/codecs/aw88081.c b/sound/soc/codecs/aw88081.c
index 3bb59ca701fa..365c93ce3095 100644
--- a/sound/soc/codecs/aw88081.c
+++ b/sound/soc/codecs/aw88081.c
@@ -11,6 +11,7 @@
 #include <linux/firmware.h>
 #include <linux/i2c.h>
 #include <linux/regmap.h>
+#include <linux/slab.h>
 #include <sound/soc.h>
 #include "aw88081.h"
 #include "aw88395/aw88395_device.h"
@@ -1146,8 +1147,7 @@ static int aw88081_request_firmware_file(struct aw88081 *aw88081)
 	dev_dbg(aw88081->aw_pa->dev, "loaded %s - size: %zu\n",
 			AW88081_ACF_FILE, cont ? cont->size : 0);
 
-	aw_cfg = devm_kzalloc_flex(aw88081->aw_pa->dev, *aw_cfg, data,
-				   cont->size);
+	aw_cfg = kzalloc_flex(*aw_cfg, data, cont->size);
 	if (!aw_cfg)
 		return -ENOMEM;
 
@@ -1211,8 +1211,11 @@ static int aw88081_codec_probe(struct snd_soc_component *component)
 	INIT_DELAYED_WORK(&aw88081->start_work, aw88081_startup_work);
 
 	ret = aw88081_request_firmware_file(aw88081);
-	if (ret)
+	if (ret) {
 		dev_err(aw88081->aw_pa->dev, "%s: request firmware failed\n", __func__);
+		kfree(aw88081->aw_cfg);
+		aw88081->aw_cfg = NULL;
+	}
 
 	return ret;
 }
@@ -1222,6 +1225,8 @@ static void aw88081_codec_remove(struct snd_soc_component *aw_codec)
 	struct aw88081 *aw88081 = snd_soc_component_get_drvdata(aw_codec);
 
 	cancel_delayed_work_sync(&aw88081->start_work);
+	kfree(aw88081->aw_cfg);
+	aw88081->aw_cfg = NULL;
 }
 
 static const struct snd_soc_component_driver soc_codec_dev_aw88081 = {

-- 
Git-157)



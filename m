Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796153104;
	b=p4s58XqlHaPMoKgNqmApGajeq4K/CGOW9VXz+Uq3z+Y3Fb6K4TW9969HAzkxz+6c3O2r
	 j52BCmo1u9pDd4r75hF8y80JYHMjojgKKA9XPB1VzbArYX2aUX/V7hYOs3WBhnq0u/QKH
	 u0eMKxPgjBdGkM02Il5h4cFAWKznU8JY6ka5MK5rjzn4fdGmLm9NHO25wiTh2VC5+k8s3
	 jVHdzIr83IKckOaVABkmPk9C4S1I5v6ZVI3NYVsTvwQtD8qlJG/4VJYjyRKtHbDzA/h3E
	 d8VOyA5owk5N8METjreCFS8RE7zAmouoOyKPYjQiv0JorKL7q7yqrjxapGutdR0Jydw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796153104;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=wdQ56HEVnPXW5QNb8tLFL/ActV7hK7CorGGwUvcoz5I=;
	b=SH1fvfOeoyhOcRHlARka8Ab+8ZqxNn0hkWtLjcWolqx5ICOdLwlAfqRamW86DzSCiZV0
	 DGiOUsUuGkDeZjrNLsiqmsxwQlwYXEYNt3cFzICXL3fuEKeDaSfZmABqDS4sWopcFPtyM
	 1O9J0fInuj6C1BT+5y0BkJN69pKBMrn+uM/Hq/gKMbM+t7/EdNuHyXJVTCXgnqBXxniaq
	 BaoyEduAI+FEw+VkX03Lwh8l1f70a5kKddTDaIyxxK60gA0jpqPPLiPwRDo4fTJeLMx+S
	 1fpXeUmYlAom+GBugKSZIcqBgeLoqT9GJM0Q2kq4z0pT4vFPc/tdL29gcrgWA9qzD4Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QEWYVrxX;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A13A5606A31A
	for <linux-sound@vger.kernel.org>; Tue,  1 Dec 2026 19:25:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QEWYVrxX
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796153104;
	b=N+7Z3Az13b3BQWrbaLSfs2LH6Sypyle5BlHPtzAniQ8VtXDg9l7pfqOXmmvNacFj+a4A
	 MUY0MGNRkdr14iGdd2V/Fy8pr/+TImZv1WjZYo3hsVClBTUQfAvZg2Qe/x/c/8p6E1AHE
	 5GYYelBE2lm2zSqKAKnD0ucqXMkcvkNEUztFASkgCNdW/ZQD4fMQEHNoK34w1c9+voKnr
	 qam+PFglo59s74wagIdGBt1z9eaUwIoKIHDo/0u4g2Us10jrQOkRSJ6KTduiTJ+EqqtBn
	 yiKBJ6GF4zLXTAKqIyH0xL0hoZTUUoaR4d0HIdKBUxEyw/aM0UV/frRS2rGcjMUScMg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796153104;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=wdQ56HEVnPXW5QNb8tLFL/ActV7hK7CorGGwUvcoz5I=;
	b=Tk2j1lMBFTb8DvvyeYdfC6lmZuXhNIWSxdoICbkPO9Lv2VfvhRFSTijUkpWLZV3qa4zf
	 zdaB9pnLYV5q2NzVnWC2j0GnOTLGNn6u8aH3phXyyBqwZHVnQQUksLku2rOGMmgicej54
	 rWvkkMv30FOlJwH5zfdF1v+c4v/OtmnRTM3NtktHYkYsybTeFhPcQkrEd+z2aIaDI7LKn
	 slCzYoVcHl77vl6hbHoT4Sw5mQECq8GxF2v1+YgZc/ti+S/XnCGO2J1o0ltc4KMjAUMBE
	 aHNzfb3lHC6u1LEt9dY0y2ud72Q/bFpSSVjvg0GAn5TaRlveTZuLjJVbzpf/50IDJRQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 416621F0089B;
	Tue,  1 Dec 2026 19:24:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796153103;
	bh=wdQ56HEVnPXW5QNb8tLFL/ActV7hK7CorGGwUvcoz5I=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=QEWYVrxXTCJY7I1vlVOfdYANicuNXT0uBhbV3d8FPqqNqkGx8O4g+KnXx4y6x1W1Q
	 ttzWfZWVXptwMMNp2FVkV5K/QvGGdl0SRq7Ze0EZT1jQRNnOEE3EYj+LOzNjAw6Gcu
	 QLVzodL1ifxvgvbfK+FZaZpU3AB83GAnrDTxl32fmWQBEsPbpZFMrfLVrciSQ653WO
	 tGv77GsLsWTB1WsJ9PaPdIu5N4kCgggIFZ1xC52UBjPjUYEnW9TfqSld7nDoF8UBp7
	 bep8clzqnHkkXVZDG3Ws0f4Glaf/bCMwR4htjV1Eo+sY8P5ifK7JFZ6iuB/lFF3tzc
	 jpuJS+vjwPVCg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id C6D7F4F004;
	Tue,  1 Dec 2026 19:24:57 +0000 (UTC)
From: Arina Kharlamova via B4 Relay <devnull+arina.kharlamova.mbzuai.ac.ae@kernel.org>
Date: Tue, 01 Dec 2026 23:24:53 +0400
Subject: [PATCH 4/6] ASoC: codecs: aw88261: Free firmware copy on component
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
Message-Id: <20261201-awinic-reprobe-v1-4-febeb9df7d6a@mbzuai.ac.ae>
References: <20261201-awinic-reprobe-v1-0-febeb9df7d6a@mbzuai.ac.ae>
In-Reply-To: <20261201-awinic-reprobe-v1-0-febeb9df7d6a@mbzuai.ac.ae>
To: Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>, 
 Weidong Wang <wangweidong.a@awinic.com>, 
 anish kumar <yesanishhere@gmail.com>, Liam Girdwood <lgirdwood@gmail.com>, 
 Mark Brown <broonie@kernel.org>
Cc: linux-sound@vger.kernel.org, Marco Giunta <marco_giunta@outlook.it>, 
 Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796153096; l=3002;
 i=arina.kharlamova@mbzuai.ac.ae; s=20261123; h=from:subject:message-id;
 bh=Hap9J/jxWmpJOTtx4v62PNj+rwrM9yyI0EfSwn2tiao=;
 b=HVFUcqNBbKwyng/4n/Xo/bVGcVcBWZC0kEYdCxCOwjk3rg8vkaecKGfIFaI/hnMd9bguD3224
 5n0jyXQC/NhBm5b1kPX6Apo9I8LVKfpmpL08lsgTabYcqI4oUR2t2wD
X-Developer-Key: i=arina.kharlamova@mbzuai.ac.ae; a=ed25519;
 pk=DzQWwMpUtJvSDuzprqvRdbrC72n4Sq8dW6cq3NRt2Mk=
X-Endpoint-Received: by B4 Relay for arina.kharlamova@mbzuai.ac.ae/20261123
 with auth_id=1625
X-Original-From: Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>
Reply-To: arina.kharlamova@mbzuai.ac.ae
Content-Transfer-Encoding: 7bit

From: Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>

aw88261_codec_probe() copies the firmware file into a buffer allocated
with devm_kzalloc_flex() on the I2C device. The component probe runs
on every card bind, but the buffer is freed only when the I2C device
is unbound, so each card bind leaves another copy allocated.

The copy has to stay while the component is bound, because the profile
descriptors point into it. Allocate it with kzalloc_flex() and free it
in a new component remove callback and on the error paths of the
component probe.

Fixes: 028a2ae25691 ("ASoC: codecs: Add aw88261 amplifier driver")
Signed-off-by: Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>
---
 sound/soc/codecs/aw88261.c | 33 ++++++++++++++++++++++++++-------
 1 file changed, 26 insertions(+), 7 deletions(-)

diff --git a/sound/soc/codecs/aw88261.c b/sound/soc/codecs/aw88261.c
index d4db919d8a2d..a219d78060dd 100644
--- a/sound/soc/codecs/aw88261.c
+++ b/sound/soc/codecs/aw88261.c
@@ -14,6 +14,7 @@
 #include <linux/bitops.h>
 #include <linux/regmap.h>
 #include <linux/regulator/consumer.h>
+#include <linux/slab.h>
 #include <sound/soc.h>
 #include <sound/pcm_params.h>
 #include <sound/tlv.h>
@@ -1197,8 +1198,7 @@ static int aw88261_request_firmware_file(struct aw88261 *aw88261)
 	dev_info(aw88261->aw_pa->dev, "loaded %s - size: %zu\n",
 			fw_name, cont ? cont->size : 0);
 
-	aw_cfg = devm_kzalloc_flex(aw88261->aw_pa->dev, *aw_cfg, data,
-				   cont->size);
+	aw_cfg = kzalloc_flex(*aw_cfg, data, cont->size);
 	if (!aw_cfg)
 		return -ENOMEM;
 
@@ -1230,30 +1230,49 @@ static int aw88261_codec_probe(struct snd_soc_component *component)
 	int ret;
 
 	ret = aw88261_request_firmware_file(aw88261);
-	if (ret)
-		return dev_err_probe(aw88261->aw_pa->dev, ret,
-				"aw88261_request_firmware_file failed\n");
+	if (ret) {
+		dev_err_probe(aw88261->aw_pa->dev, ret,
+			      "aw88261_request_firmware_file failed\n");
+		goto err_free_cfg;
+	}
 
 	/* add widgets */
 	ret = snd_soc_dapm_new_controls(dapm, aw88261_dapm_widgets,
 							ARRAY_SIZE(aw88261_dapm_widgets));
 	if (ret)
-		return ret;
+		goto err_free_cfg;
 
 	/* add route */
 	ret = snd_soc_dapm_add_routes(dapm, aw88261_audio_map,
 							ARRAY_SIZE(aw88261_audio_map));
 	if (ret)
-		return ret;
+		goto err_free_cfg;
 
 	ret = snd_soc_add_component_controls(component, aw88261_controls,
 							ARRAY_SIZE(aw88261_controls));
+	if (ret)
+		goto err_free_cfg;
+
+	return 0;
+
+err_free_cfg:
+	kfree(aw88261->aw_cfg);
+	aw88261->aw_cfg = NULL;
 
 	return ret;
 }
 
+static void aw88261_codec_remove(struct snd_soc_component *component)
+{
+	struct aw88261 *aw88261 = snd_soc_component_get_drvdata(component);
+
+	kfree(aw88261->aw_cfg);
+	aw88261->aw_cfg = NULL;
+}
+
 static const struct snd_soc_component_driver soc_codec_dev_aw88261 = {
 	.probe = aw88261_codec_probe,
+	.remove = aw88261_codec_remove,
 };
 
 static void aw88261_parse_channel_dt(struct aw88261 *aw88261)

-- 
Git-157)



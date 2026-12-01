Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796153115;
	b=r7j1SfgxQsdJzok/XgljICCodmSTyUisqJyfbPznizjUC5ey4HFNZYM1Wa8swu82Lrsu
	 WS2AIilu8wlKqhxFyBc/RWYEzu/gB0ov2LRm/d1clS0MicZqkpXVeXvwnkm2UnNxK3b5c
	 T9iIQXF+ij1P3VtpPF8Raiu9MYG/Zg+EpJdCAmikl0ugenkW+XgM1Ma+4MMjskV5L+2mG
	 skxWdt5HkJLKivX36Up4Rs58J0F5aVQcgtgVfpoOJbzKQInIOujoJloVNKeUWw4yTXNzw
	 +APDzdmlXBGDI5CGz4isi1AKNc7FHZQjeVswnDoJHki1tZ5JVAfy3Ayd3iHZhmlLxlg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796153115;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=fyz/T8vYyx8l7qusMNuutuw3VrO7XW/cufle3gIdEbw=;
	b=LoLG+Pxe94Vt354jDSEG6K1a88qzOOVmCgE1SLAlOefEBjKyogL6BDa2LuFS0nVbfdkQ
	 lqTROdzoBm5KWvP8hzcnY1Q86nAgAXowu0/66BiXrGgK2Pwd7GhEVoRMhUcYukjZ8H9iN
	 xxtDyQC7qeIGgLR0J7SJl9FPNbyEg0qRI+uTgKiM1YJQRGWB1KKT4UMPq53sP90rXxhaU
	 2j5s+dR1gQkPmbi8No3olwkKZlMI6TGVY3h5G0RMXIHTnfVvCiENCqdmJYKWq9d0esgNU
	 q5JPxxUP5WCF3mC7wBnJ6/QV4ij2aaDi0HGpuiwIeZhFRi/cVtXBjKnTCmmznABqaLA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=V9oX7znq;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5B2E6606A320
	for <linux-sound@vger.kernel.org>; Tue,  1 Dec 2026 19:25:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=V9oX7znq
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796153114;
	b=C2SLNZxO79rmZLp9+pWzDnwvfB1BC+LEGcPQRXFJ5NdCSxZWjNVIxK2vKlJWWd3FeqsJ
	 kBws7M6t2MwbVQvahBTX1oJyFABYqctfXh5TJim2zDYXdxw0ajYtzxhsdfypM6kLD7t0c
	 AmvPipKdhzoKn8aZ6cAqEvgiv88T8cQBSTSk8k8dzKR6NGsUy67orC4xss80gq89tsF1r
	 2NFlt4tVOVcs0BT3adkGltFNUjDUKZiXw/4HdPFeAp6JLQASR+PMp0Y0rs7PL2UrWz4uO
	 cOvhkqK+CO72zZbllQboTeUaH7z6gLTEVVjTiAj6tnG8WUh+lnrh0oyZ2qUdViXkIGg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796153114;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=fyz/T8vYyx8l7qusMNuutuw3VrO7XW/cufle3gIdEbw=;
	b=ovw6/gNiL5fnoMaezL01dIPvT/NMC47iqepig2WjqjTvkSIYAX5zKjcEwn11nKF2to4I
	 Kus90zSXwngn9S4RhiX/IgqR4DdFzWJ8mBFx5dhv/ZbM3oR4+8+A4s5aLLr15FTAuPjVh
	 yfdj9T4jzH6skkjPOnUkTbGAhxzLrHsxvPKJqqGayj9JfyNVzUee6v6yZceRInFpbORT2
	 Bhp6UBO5tKCUUjtYZLQeqKk92kxuGBwxqzyfCL75wDVS2LqRMfU4WR6bhN3IFwT6mkQKK
	 lrCBxOW1WmZyzwokuiEyX47PF0gd+GjMo/3QqiMeRB9hkAPErLDlXB/E98Mmfq8zMYQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 15FA31F0089C;
	Tue,  1 Dec 2026 19:25:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796153114;
	bh=fyz/T8vYyx8l7qusMNuutuw3VrO7XW/cufle3gIdEbw=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=V9oX7znqeLbmprJ7Dnf/LBcoibED9qAxA+XudkHbldoGjnS3DXUt/AhH1z3fisuIw
	 6LeIZNSpc0A0vEnzsUXPneRpo9qpp9F7WWeebJTjQbTw8yd2iXctWkAUMFDBqCZOE2
	 NA2ODIiTiQY1p0EiGqs/w9uUq80nH9uuRPacct/NL2BO4w097Bsbh66Z9A+iCtYZQW
	 3PJElHj7IeLjDXfGR1+CoKb9UaIN6LbmrrZVruqmvBI51lUjquOKepHf02aG5ZgCH3
	 /Vm5lGhrfZEEd4Tcf3yo1ZyCbjG6aUD51/AQoWfVfBEl9xSUeaypjsO672tLk2dfCI
	 JGsXjnZ2jE3nA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id EC6F74F008;
	Tue,  1 Dec 2026 19:24:57 +0000 (UTC)
From: Arina Kharlamova via B4 Relay <devnull+arina.kharlamova.mbzuai.ac.ae@kernel.org>
Date: Tue, 01 Dec 2026 23:24:54 +0400
Subject: [PATCH 5/6] ASoC: codecs: aw88166: Free firmware copy on component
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
Message-Id: <20261201-awinic-reprobe-v1-5-febeb9df7d6a@mbzuai.ac.ae>
References: <20261201-awinic-reprobe-v1-0-febeb9df7d6a@mbzuai.ac.ae>
In-Reply-To: <20261201-awinic-reprobe-v1-0-febeb9df7d6a@mbzuai.ac.ae>
To: Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>, 
 Weidong Wang <wangweidong.a@awinic.com>, 
 anish kumar <yesanishhere@gmail.com>, Liam Girdwood <lgirdwood@gmail.com>, 
 Mark Brown <broonie@kernel.org>
Cc: linux-sound@vger.kernel.org, Marco Giunta <marco_giunta@outlook.it>, 
 Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796153096; l=2310;
 i=arina.kharlamova@mbzuai.ac.ae; s=20261123; h=from:subject:message-id;
 bh=4VJUOFL36bRvYu7I9HBciIIYl9+6NVDm+CgxoDa8SqU=;
 b=HcYRwjg9v6gzQqsZyhJD0CyL6iVT0ZzbHd1EtxaCK7Q/KbL94IdEEtFf6iXQ+6ftPQuFS8RyF
 M+y0S0oOZnFAp3kq6Y8ArwSV94+nxB7lkfyIdq05RfwJ4iJRkldHpex
X-Developer-Key: i=arina.kharlamova@mbzuai.ac.ae; a=ed25519;
 pk=DzQWwMpUtJvSDuzprqvRdbrC72n4Sq8dW6cq3NRt2Mk=
X-Endpoint-Received: by B4 Relay for arina.kharlamova@mbzuai.ac.ae/20261123
 with auth_id=1625
X-Original-From: Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>
Reply-To: arina.kharlamova@mbzuai.ac.ae
Content-Transfer-Encoding: 7bit

From: Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>

aw88166_codec_probe() copies the firmware file into a buffer allocated
with devm_kzalloc_flex() on the I2C device. The component probe runs
on every card bind, but the buffer is freed only when the I2C device
is unbound, so each card bind leaves another copy allocated.

The copy has to stay while the component is bound, because the profile
descriptors point into it. Allocate it with kzalloc_flex() and free it
in aw88166_codec_remove(), after the start work is cancelled, and when
the component probe fails.

Fixes: 94e412c28e61 ("ASoC: codecs: Add aw88166 amplifier driver")
Signed-off-by: Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>
---
 sound/soc/codecs/aw88166.c | 11 ++++++++---
 1 file changed, 8 insertions(+), 3 deletions(-)

diff --git a/sound/soc/codecs/aw88166.c b/sound/soc/codecs/aw88166.c
index 319aac057d44..6b64442e704f 100644
--- a/sound/soc/codecs/aw88166.c
+++ b/sound/soc/codecs/aw88166.c
@@ -14,6 +14,7 @@
 #include <linux/i2c.h>
 #include <linux/minmax.h>
 #include <linux/regmap.h>
+#include <linux/slab.h>
 #include <sound/soc.h>
 #include "aw88166.h"
 #include "aw88395/aw88395_device.h"
@@ -1588,8 +1589,7 @@ static int aw88166_request_firmware_file(struct aw88166 *aw88166)
 	dev_dbg(aw88166->aw_pa->dev, "loaded %s - size: %zu\n",
 			fw_name, cont ? cont->size : 0);
 
-	aw88166->aw_cfg = devm_kzalloc_flex(aw88166->aw_pa->dev,
-					    *aw88166->aw_cfg, data, cont->size);
+	aw88166->aw_cfg = kzalloc_flex(*aw88166->aw_cfg, data, cont->size);
 	if (!aw88166->aw_cfg)
 		return -ENOMEM;
 
@@ -1674,8 +1674,11 @@ static int aw88166_codec_probe(struct snd_soc_component *component)
 	INIT_DELAYED_WORK(&aw88166->start_work, aw88166_startup_work);
 
 	ret = aw88166_request_firmware_file(aw88166);
-	if (ret)
+	if (ret) {
 		dev_err(aw88166->aw_pa->dev, "%s failed\n", __func__);
+		kfree(aw88166->aw_cfg);
+		aw88166->aw_cfg = NULL;
+	}
 
 	return ret;
 }
@@ -1685,6 +1688,8 @@ static void aw88166_codec_remove(struct snd_soc_component *aw_codec)
 	struct aw88166 *aw88166 = snd_soc_component_get_drvdata(aw_codec);
 
 	cancel_delayed_work_sync(&aw88166->start_work);
+	kfree(aw88166->aw_cfg);
+	aw88166->aw_cfg = NULL;
 }
 
 static const struct snd_soc_component_driver soc_codec_dev_aw88166 = {

-- 
Git-157)



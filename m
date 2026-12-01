Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796153107;
	b=0DUC4tRt6uOKmQi1uEhWJ1mBe5XHXpGawg04OYnQIkuyzQR8TlTwddB5Q7MGTisOuGmt
	 c+0BC15hRThPi6FsfLqncCG+Rpi8G/I1u7XpqDgbS8qJ8CPkY2ofZ2xfJSLtK02JGjAZE
	 /Mg5nVOeRTBoOOkKlyHYfWj8JeMLWPbDg3zhXyufiMpZopgRXFCh50qE7KrHMAyc21ujw
	 UrLEUlPLNp5Cc2iNjt0eRPoNYQfGhnkqDl7RaGiG4t3U2ZDx+x4wUnf461sIsde7JmX0S
	 /GukYWrxEufFLdbnV8XmTYijcUDTJUO7ox60WI12pKs2gsz8WmSSZFdelKnDtN06k1Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796153107;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=tt55JpFdtdhMz3hq6UQXLU0Aqd069PqtIObkcaVFVEs=;
	b=5CPpuTlKHinAhg5S7pHmOP3ZPvu08XJpnE9zpeXG0l1snHWlRZ31M/GSWBE/ZD/QKAHY
	 sZJAzMuMXrvu6GQ59d3bcMXrwlLT1jrkglpp28GYSYW46FvErjsOsOlVXuYZmNtVuqrFT
	 HbjavukQcG+/4Z0hjy/KCmKvsNjdG8t7cZKdzqH86NzBYzsa6ueDOXbI5wUUutVdv33SM
	 /KAViru1RmqWkJjnaWos+bj961vcqQm31QaYigzjrBXMF/8dzpnjC141nfiLYHt1T1nlO
	 7Qc4n8NtrsX0YNVaonnw+xDyE/7QxG5FUOIiHyUCcRRrhxMQHNuF/XiTVJE9fIAt9aw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=h60OGIrc;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9CB87606A320
	for <linux-sound@vger.kernel.org>; Tue,  1 Dec 2026 19:25:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=h60OGIrc
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796153107;
	b=2C4nIY3dHrA3dwIC/WnMXOHgwCPCgwX+xBcoBx/fIIDJ/Alx9446b1mM4oOxR0N6SOF6
	 puDXa1c2KsM/CENbx68RE8AWJYGaPjSxfHL2i7zCF8SN6OajC7wdE1uR05s/bVsDvbn5J
	 r3CcI15nkSXmDGY7II/iq6yASfIfrko4a5+arGhJnMkjYTXawbyzP6RVsRTzsHUJZcElT
	 31bNovEmDwHNOSgtXxelDka5RY8ouXA3DIqQ8ho+A7VdvjG4Oz6bXXWQ7Mis1LST5S4HM
	 n/cgO3WDk8nDLWyUuz3Q3VkaASZ8U4cxyjdyiiNJUboV6D68Uqpb++ZWS/Y4PUm+xGA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796153107;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=tt55JpFdtdhMz3hq6UQXLU0Aqd069PqtIObkcaVFVEs=;
	b=g8fcrN7Bq165bwFtlYQ0jC0Ps/5iRGijdedTBIfx8Kuxh7wc3NzN4POjp3723qcxm1y9
	 cmPnyAw16VePvPgCvW2y8GfTpMReAmeIPq5MyLt3zK5V4O1b86aJnsrrW/pn02EaWcXRo
	 3eWrgrC0SqxtJ3FXvsKRueiGnRT++rnnq3AvwRhWCdgMGBKOw0K6bshMKBy9xekfmddKq
	 fwSXDOsHVpLDTgtoFzQFSmO4a4yiZoC7/s1TBatBDR38P5xWitxjys2/Gg3ZVJJqCHbK+
	 FU8aZud8rwMFiNoYEiOBZ+aNtH9Iuf4Js5xHb/IAMmOg4F3lvokenw2pR/fDQqDaO6Q==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id ECAE31F00899;
	Tue,  1 Dec 2026 19:24:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796153107;
	bh=tt55JpFdtdhMz3hq6UQXLU0Aqd069PqtIObkcaVFVEs=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=h60OGIrcvYMdpPyhzMvIgHb76NSplI8DSy+rv/W64Es4/Rohdr4AWZZarhEaMwXKT
	 lvzv+6q37JXT0nsoAH87tq78UXXSnwDCk2Z7SX9mYch0bik4X9H9Ae5inZkePzrssj
	 Un3OIxHkyet3n08QR38nDkS7faJRHuWlENWWERH7hVHURsgxdOjcPPqMggnYE15Alg
	 zlrLXMuA05bKmH3ogz23s73JGVm6B15wLbxUtjk108bSyH+rvtH+MUxR8w0l2DpIGl
	 p8SpjvQTak01lwEW0prHiRTM1Y+hWn+jlglvDVkT4GcPHYRc8/barwbaE/CM0E4wWy
	 2LssCjONei2kw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 7DFC54EFFC;
	Tue,  1 Dec 2026 19:24:57 +0000 (UTC)
From: Arina Kharlamova via B4 Relay <devnull+arina.kharlamova.mbzuai.ac.ae@kernel.org>
Date: Tue, 01 Dec 2026 23:24:51 +0400
Subject: [PATCH 2/6] ASoC: codecs: aw87390: Free firmware copy on component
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
Message-Id: <20261201-awinic-reprobe-v1-2-febeb9df7d6a@mbzuai.ac.ae>
References: <20261201-awinic-reprobe-v1-0-febeb9df7d6a@mbzuai.ac.ae>
In-Reply-To: <20261201-awinic-reprobe-v1-0-febeb9df7d6a@mbzuai.ac.ae>
To: Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>, 
 Weidong Wang <wangweidong.a@awinic.com>, 
 anish kumar <yesanishhere@gmail.com>, Liam Girdwood <lgirdwood@gmail.com>, 
 Mark Brown <broonie@kernel.org>
Cc: linux-sound@vger.kernel.org, Marco Giunta <marco_giunta@outlook.it>, 
 Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796153095; l=2672;
 i=arina.kharlamova@mbzuai.ac.ae; s=20261123; h=from:subject:message-id;
 bh=Uhuew/1xhEhPA05ZnE2Js6MJosFbPlUueKJVuKWuBcs=;
 b=/7FL3GQoHe9HAaPZkySyzFVj06OeRyLJ7HJGTlC8XNOAThaQaBep8V8pw+H5yT25+woLqxNv3
 6AQkhzuJIAPBQdTaXmVrK14wy9KOnXGayFl7fMmmZvsQCvXiWGdXR3R
X-Developer-Key: i=arina.kharlamova@mbzuai.ac.ae; a=ed25519;
 pk=DzQWwMpUtJvSDuzprqvRdbrC72n4Sq8dW6cq3NRt2Mk=
X-Endpoint-Received: by B4 Relay for arina.kharlamova@mbzuai.ac.ae/20261123
 with auth_id=1625
X-Original-From: Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>
Reply-To: arina.kharlamova@mbzuai.ac.ae
Content-Transfer-Encoding: 7bit

From: Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>

aw87390_codec_probe() copies the firmware file into a buffer allocated
with devm_kzalloc_flex() on the I2C device. The component probe runs
on every card bind, but the buffer is freed only when the I2C device
is unbound, so each card bind leaves another copy allocated.

The copy has to stay while the component is bound, because the profile
descriptors point into it. Allocate it with kzalloc_flex() and free it
in a new component remove callback and when the component probe fails.

Fixes: 4717636f3fc2 ("ASoC: codecs: Add aw87390 amplifier driver")
Signed-off-by: Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>
---
 sound/soc/codecs/aw87390.c | 18 +++++++++++++++---
 1 file changed, 15 insertions(+), 3 deletions(-)

diff --git a/sound/soc/codecs/aw87390.c b/sound/soc/codecs/aw87390.c
index 56fc403670d0..d7691b9514d5 100644
--- a/sound/soc/codecs/aw87390.c
+++ b/sound/soc/codecs/aw87390.c
@@ -11,6 +11,7 @@
 #include <linux/i2c.h>
 #include <linux/firmware.h>
 #include <linux/regmap.h>
+#include <linux/slab.h>
 #include <sound/soc.h>
 #include "aw87390.h"
 #include "aw88395/aw88395_data_type.h"
@@ -261,8 +262,7 @@ static int aw87390_request_firmware_file(struct aw87390 *aw87390)
 	dev_dbg(aw87390->aw_pa->dev, "loaded %s - size: %zu\n",
 			AW87390_ACF_FILE, cont ? cont->size : 0);
 
-	aw87390->aw_cfg = devm_kzalloc_flex(aw87390->aw_pa->dev,
-					    *aw87390->aw_cfg, data, cont->size);
+	aw87390->aw_cfg = kzalloc_flex(*aw87390->aw_cfg, data, cont->size);
 	if (!aw87390->aw_cfg)
 		return -ENOMEM;
 
@@ -372,13 +372,24 @@ static int aw87390_codec_probe(struct snd_soc_component *component)
 	int ret;
 
 	ret = aw87390_request_firmware_file(aw87390);
-	if (ret)
+	if (ret) {
+		kfree(aw87390->aw_cfg);
+		aw87390->aw_cfg = NULL;
 		return dev_err_probe(aw87390->aw_pa->dev, ret,
 				"aw87390_request_firmware_file failed\n");
+	}
 
 	return 0;
 }
 
+static void aw87390_codec_remove(struct snd_soc_component *component)
+{
+	struct aw87390 *aw87390 = snd_soc_component_get_drvdata(component);
+
+	kfree(aw87390->aw_cfg);
+	aw87390->aw_cfg = NULL;
+}
+
 /*
  * Firmware typically is used to load the sequence of init commands,
  * however for the Anbernic RG-DS we don't have a firmware file just
@@ -455,6 +466,7 @@ static int aw87391_rgds_codec_probe(struct snd_soc_component *component)
 
 static const struct snd_soc_component_driver soc_codec_dev_aw87390 = {
 	.probe = aw87390_codec_probe,
+	.remove = aw87390_codec_remove,
 	.dapm_widgets = aw87390_dapm_widgets,
 	.num_dapm_widgets = ARRAY_SIZE(aw87390_dapm_widgets),
 	.dapm_routes = aw87390_dapm_routes,

-- 
Git-157)



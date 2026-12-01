Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796152336;
	b=20IIMsauR6qNf9mBg1L81pwnjakXnjR8F/8GOFeJfaOF/j0K6rwW84AHTMlg2OW2p9ya
	 nGYJG+8PvWRlJhb5nGTps1v5yuhYRbTaj+1o+fSAWI2cksWRF7yTLdFph9miuJB+wSXvN
	 1kLqer+0NLqjzHRuU9Z8V0KMN5+JvMNgQx2PqLVVmro+XbwXsOgBnUp9r3kPdaILmGHKo
	 cqepJxQ/zw6cKKVxW7vM8RmwrIBXT42XDq40qePPSkkLmy4w83L9HYAjLp5PZxpf7asJG
	 43LPDgMCofDyKAwsgovZNz6Vn/Wfjfr4cc1E5EOA/0ot9ERCmAEl1EISFjfJ3qnYRAA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796152336;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=56Mhl68CEO9P5tDxarURDwPOsditQEkrnYdzBXfNyMM=;
	b=FfIPG7/T8ICWcC1M+bA5cLDSq0X/Ha1ds4/IFd0cMXOzkV5cwFcfeVTiIIyipLcigvkW
	 0Lb022eFmXB22tMkoGDQSwM7qs5ss2dx/Eq+P/GG1v3WmRQmL65YKjdQOvPj7WmI/d0ub
	 BUQg5f2IRB08BxhlZbTM+2b9MsKuU0SdDWNAPPgUB4F+lmlxUb+TD37henP9cc9o5pyuu
	 GTjvAy0ivCJmMCxHDEqs9qlEL4GfD3X41XsKX4tY8/wMTPpx+zDkA2At/9vodtqlS43Eg
	 0wP0B+c8k/mBFB5YSr/0r1vox7vBWYntsnQ3R7SajNM8qY38DGl583FN5nrug4M4Ibg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Y6NEzjFq;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 67B16606A330;
	Tue,  1 Dec 2026 19:12:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Y6NEzjFq
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796152335;
	b=OiEADkQJHy6gYtXf9sUfUv7AVfPatS+/G5xj9NKSSNFWNgjGF4/C+auiRjQzGXURg4/n
	 xKtZAvl5Kmd1b1yWxCIGfCmIwyD6/HWDE1n5sLBitK3sAtR4GwkeXeAmQfiL9LriEM9WA
	 /86CMAykvuOuQmx4JP7sNjM3RGCZCCIie23fwisk+X4hTdOYyEOwaFvEiNoLXxSQsmfZU
	 RNoF68Wik9Yi7of0wq63vrlMo51WNhdx0NMe6N68e06sZXd3PBF0ho6qf7RU2RkKWRP9m
	 dFKwOuZoyY/lBSqM6Vd2T25UzSwrH/SiKzAvxqHWZSwRxxykm2RNWzYS2eUAC3Jf+bw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796152335;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=56Mhl68CEO9P5tDxarURDwPOsditQEkrnYdzBXfNyMM=;
	b=DfXn+1Oscn7k4nABzpvTjmtj44XxxEAkJqU3/YIU5yGjO73ST3K+9rhxFKVur7QAJBEC
	 8VQWDyh/Pgz+KlDigdtnrt1tfviEs8M/YrfFA2UQ2dzwcNfP0gimshxbVM2VhRl0haWS3
	 3O9f0m4BdhmB7eX8ZWC/dMqzCQsDDFNlhgAD6iiIO/W9tkTtLosuxYtVJHV4i1mx5xQUf
	 IwEEZ9Rx5zSWq6zJsMo1Mou46fQZQ94N0iwttK6qUZAI42tkYZFEwJCSExvhGYT/ZVwkk
	 t2XQqMDUW7/ZesMM4o4NWGUzz1a8L/RhiNHkqXRFtH+YJa0w6AwewEV+TMpLCnlPdzA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 9021F1F00897;
	Tue,  1 Dec 2026 19:12:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796152335;
	bh=56Mhl68CEO9P5tDxarURDwPOsditQEkrnYdzBXfNyMM=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=Y6NEzjFqemOTVaurRxvuemugHmpyP+hMWjWTcrsJttPSfQ9CB4mEqzXYUfGX7n/xd
	 jv8dTFUtYuJTPjHR80uGQLRSPQNpFpaUt+dbbU5DhWzIADb6ZPpoMwBTYdr+JRx+VU
	 URCxPqnAdd3SO/JBO7qljM4MdkGsy4+yt2jk8wbd/PiDSPVra2PRfs1rS1dcrgQz38
	 mOyI32a41vnGDqEeP8iBhJua9nvY/AbCosfII8WCiR3WvyZTmh9LAM7j3bZ5HX/3vO
	 Te+nNMrnspN8zd5jk8oRg6kyjn+NqiH7bA191kFEDdHIjBFHSm0WDXBjlD2iW/Thve
	 5ZZIyg5TVmL1A==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id EEC284EF6C;
	Tue,  1 Dec 2026 19:12:04 +0000 (UTC)
From: Arina Kharlamova via B4 Relay <devnull+arina.kharlamova.mbzuai.ac.ae@kernel.org>
Date: Tue, 01 Dec 2026 23:11:57 +0400
Subject: [PATCH 1/4] ASoC: adau7002: Allocate private data in platform
 probe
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
Message-Id: <20261201-s2p-asoc-bind-v1-1-2f9fb8031225@mbzuai.ac.ae>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796152323; l=2576;
 i=arina.kharlamova@mbzuai.ac.ae; s=20261123; h=from:subject:message-id;
 bh=88HJ/YZStio6wJPgXM/GOZ8rwO+2M2o1SBCtJeOLUVI=;
 b=UdL1ONBUBX4bNDubrbMYYHqI3NtRzVUU8E9MIqsDHQCg6mqT9AhFPKovZDPclLi1L0XUZuD/L
 dp4NVBsW8axBCXpYLNBajasfJc0QQB5OF2yLFABbj7SfiAWOSJ4/g5u
X-Developer-Key: i=arina.kharlamova@mbzuai.ac.ae; a=ed25519;
 pk=DzQWwMpUtJvSDuzprqvRdbrC72n4Sq8dW6cq3NRt2Mk=
X-Endpoint-Received: by B4 Relay for arina.kharlamova@mbzuai.ac.ae/20261123
 with auth_id=1625
X-Original-From: Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>
Reply-To: arina.kharlamova@mbzuai.ac.ae
Content-Transfer-Encoding: 7bit

From: Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>

adau7002_component_probe() allocates the driver private data with
devm_kzalloc_obj() on the platform device. The component probe runs
every time a sound card binds the component, but the allocation is
released only when the platform device is unbound, so every card bind
leaves one more allocation behind.

Allocate the private data and read the "wakeup-delay-ms" property in
adau7002_probe() instead and drop the component probe callback. The
component is registered on the same device, so
snd_soc_component_get_drvdata() in adau7002_aif_event() still finds it.

Fixes: 7b57085a33ce ("ASoC: ADAU7002: Add optional delay before start of capture")
Signed-off-by: Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>
---
 sound/soc/codecs/adau7002.c | 28 +++++++++++-----------------
 1 file changed, 11 insertions(+), 17 deletions(-)

diff --git a/sound/soc/codecs/adau7002.c b/sound/soc/codecs/adau7002.c
index 97f54bca1539..3bf48a80153f 100644
--- a/sound/soc/codecs/adau7002.c
+++ b/sound/soc/codecs/adau7002.c
@@ -37,22 +37,6 @@ static int adau7002_aif_event(struct snd_soc_dapm_widget *w,
 	return 0;
 }
 
-static int adau7002_component_probe(struct snd_soc_component *component)
-{
-	struct adau7002_priv *adau7002;
-
-	adau7002 = devm_kzalloc_obj(component->dev, *adau7002);
-	if (!adau7002)
-		return -ENOMEM;
-
-	device_property_read_u32(component->dev, "wakeup-delay-ms",
-				 &adau7002->wakeup_delay);
-
-	snd_soc_component_set_drvdata(component, adau7002);
-
-	return 0;
-}
-
 static const struct snd_soc_dapm_widget adau7002_widgets[] = {
 	SND_SOC_DAPM_AIF_OUT_E("ADAU AIF", "Capture", 0,
 			       SND_SOC_NOPM, 0, 0, adau7002_aif_event,
@@ -82,7 +66,6 @@ static struct snd_soc_dai_driver adau7002_dai = {
 };
 
 static const struct snd_soc_component_driver adau7002_component_driver = {
-	.probe			= adau7002_component_probe,
 	.dapm_widgets		= adau7002_widgets,
 	.num_dapm_widgets	= ARRAY_SIZE(adau7002_widgets),
 	.dapm_routes		= adau7002_routes,
@@ -94,6 +77,17 @@ static const struct snd_soc_component_driver adau7002_component_driver = {
 
 static int adau7002_probe(struct platform_device *pdev)
 {
+	struct adau7002_priv *adau7002;
+
+	adau7002 = devm_kzalloc_obj(&pdev->dev, *adau7002);
+	if (!adau7002)
+		return -ENOMEM;
+
+	device_property_read_u32(&pdev->dev, "wakeup-delay-ms",
+				 &adau7002->wakeup_delay);
+
+	platform_set_drvdata(pdev, adau7002);
+
 	return devm_snd_soc_register_component(&pdev->dev,
 			&adau7002_component_driver,
 			&adau7002_dai, 1);

-- 
Git-157)



Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1795937353;
	b=Bd2FiQsm9Pw1GcaJoz9e41gdUrRM2PRTSferAkc3TwBE4G9HcEKKsKz6lnATpamgXRX/
	 QHOBpr9SiXCEhm7mQWwqKlzo4mBo2EGHjCWBy92dEdDYetOgDMrqG8HjxcRh0/cbApvi7
	 MxFc2N0Pjgqc4qxwGSKmpc3pmr2Gr1lyhRt6Dg9oMocsQCGbFJ+SiNsQR6bAUHN0THXWh
	 qSrPfL5jTy9r+5RABCrZRe/v9s5/z1eme4kywPSlQPP+Ujn0c6Y2Vk8DXWS+ZbvKDwWOJ
	 DTlepGDKl3XsxrruuJiKloIcX+dPQL0+PjZcvS9Jkh+dZf4hAUdwlnY+V9Rrc3OT1Xw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795937353;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=kFtWpB46rXK3A1gCZ4f/AjxWY6ERD9s55ZIaBiUK4PY=;
	b=kmcc6TAvCxR7vWPssj5TMEHNWTDcAaoBlIm74SwWeO2TDHreOwPlrD7LqCD7jw3zja22
	 Hl2bO8Y5SrdKgor4cSJCJIuh3FKhX4kkMCTOjQTg/L5pQYtfqIz6Y39kJWW1E8sLKeqNk
	 rgxg3dptOsu31s28l14E/l7G/XBdkj2fofzv+tfPvLbAooWhgAFfkm84G/dhuOQ9ulMlp
	 j9VszUSre9wsgcyWbAPqlRXjO4V8CR2MiEBzlDbAsZnnIspzSym08hgooukNO/EskFWje
	 nH6W493I7B52AF5ayixfbZrf/unLMIOpAXBlO3T7JJDZ8EJ9N2a/+17EYCZBw9uAM1Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eeIGWKyY;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4AB2F606A31C
	for <linux-sound@vger.kernel.org>; Sun, 29 Nov 2026 07:29:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eeIGWKyY
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1795937353;
	b=i9sXMs373FEzf9RdNNYth4OqedHhJHWHpo28h7NNEltHy1HYE9SslYOHvLxQaReeJSTK
	 ZvvSqnzTmN3RB0s5uQHbonX9JqruWL2GHdYKZzUFUl1lMXcVeIg9SF3f61C9IIhz4Bwiw
	 KpqPIp/UXVUxwkX1mGe1fYEQSAetLIXBePuydX5e85kavWgPIHEcS+s0anuAKGS/Q/tUc
	 5gb8W9+Kpg7nJW3UA6J9RJ4D16lVr6plai8yBBRXhIqlkSX2XQ8PZ25RBWrgxwtKz8rZt
	 QCaNXjiBJrPUPT/yV9bliz3lZxZAWq7qxKTE4OYHdvaDL9md7d6wbEJ5sGfIYS8adRA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1795937353;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=kFtWpB46rXK3A1gCZ4f/AjxWY6ERD9s55ZIaBiUK4PY=;
	b=00Wa/cFNAhAqtylp7tErRJeOXf7X2LfzP+gKEPybXqw6oa9q1LvIXxAgyj2gStpWAB+T
	 Z1YQdfDSY4dTZO9NFZ6W/QWA1YizSGn5Ajp0E4mkTVz7LjG9+4VkO2kv7EBm8QREgh+5T
	 MbvsFHEqtfe4Vg6Ivg/kZ7NPDFs9vXrFxsWSGrY+hqRPZw292E/LWBfoxLBWOPQ2QIOqj
	 L5BTreNIOYZvgq29D0xX8CPFAnDtKBt1u14ooeFQhX6gwt5ZCukF/1/cpyRIxuJMH1hFb
	 o1pwOnS4fxle+NrTPm3KDUZP3Dov/jziQVEzSQspBBF3mxqx8JOZve3KE/86I9xnRsQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id E95A51F00896;
	Sun, 29 Nov 2026 07:29:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795937353;
	bh=kFtWpB46rXK3A1gCZ4f/AjxWY6ERD9s55ZIaBiUK4PY=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=eeIGWKyYfg67UXQ2BHtLsPGiJd/HtX5OH+pPmx0Vpag1C1vUJTEo/FbyD0sFmBsZy
	 GWa36XvWrKRYw6ApCJnCVGI12ARaO3xj+erqQgiJRmZtfDmKQyQd5W42hSH4FsLsgv
	 u9fIvUI7jYEGHZIXuQNWhVAwTDHAMENI9NujavX37tccPQcQltwvErO7c9lK/tyPum
	 3OnlSEANBgSit99E32QqUL9dgrIwGQOMs+BtyW2y27ZpMsNtN7Y46Vj44iNToBwQFW
	 59mzKogY1TsUm8BED7cq2YEbjK5GNbJllo8H9i1mOLW+K5Z8uGLn+RggOlGGuqPTU8
	 uxQdcvrCkb++g==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 75AE44E3B0;
	Sun, 29 Nov 2026 07:29:07 +0000 (UTC)
From: Arina Kharlamova via B4 Relay <devnull+arina.kharlamova.mbzuai.ac.ae@kernel.org>
Date: Sun, 29 Nov 2026 11:29:05 +0400
Subject: [PATCH] ASoC: Intel: KMB: Unregister the dmaengine PCM on unbind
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
Message-Id: <20261129-s2p-v01-v1-1-a9ca22014892@mbzuai.ac.ae>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMyw5AQAyF4VeRrk2iFePyKmLhUtQCmSIS8e4Gy
 y/5z7lA2QkrFMEFjg9RWWYPDANox3oe2EjnDRSRRaTcKK3miNDElmydJynarANfr457Ob+nsvq
 tezNxu71zuO8Ho0O+v2sAAAA=
X-Change-ID: 20261129-s2p-v01-3626a957168d
To: Cezary Rojewski <cezary.rojewski@intel.com>, 
 Liam Girdwood <liam.r.girdwood@linux.intel.com>, 
 Peter Ujfalusi <peter.ujfalusi@linux.intel.com>, 
 Bard Liao <yung-chuan.liao@linux.intel.com>, 
 Kai Vehmanen <kai.vehmanen@linux.intel.com>, 
 Pierre-Louis Bossart <pierre-louis.bossart@linux.dev>, 
 Mark Brown <broonie@kernel.org>, Jaroslav Kysela <perex@perex.cz>, 
 Takashi Iwai <tiwai@suse.com>, 
 Michael Sit Wei Hong <michael.wei.hong.sit@intel.com>
Cc: linux-sound@vger.kernel.org, 
 Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1795937346; l=1808;
 i=arina.kharlamova@mbzuai.ac.ae; s=20261123; h=from:subject:message-id;
 bh=4rohQIoNqBI76s43HiXZ1Q4Qe+eTAs30K2ZgdGcXFK8=;
 b=AcTDoDAsdEZ6GfkLd3CTeW63ZMVBDraaOx7eArp0h0cLb9d+Hd7tGbc9mnM84z0jh9d17R7vA
 EpciuY4qJAjC/Am0GTJxpOPloJBMWKog+doJ5IgeKGf800XTSSh0e8M
X-Developer-Key: i=arina.kharlamova@mbzuai.ac.ae; a=ed25519;
 pk=DzQWwMpUtJvSDuzprqvRdbrC72n4Sq8dW6cq3NRt2Mk=
X-Endpoint-Received: by B4 Relay for arina.kharlamova@mbzuai.ac.ae/20261123
 with auth_id=1625
X-Original-From: Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>
Reply-To: arina.kharlamova@mbzuai.ac.ae
Content-Transfer-Encoding: 7bit

From: Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>

In DMA mode kmb_plat_dai_probe() registers the generic dmaengine PCM
with snd_dmaengine_pcm_register(), but nothing unregisters it: the
driver has no remove callback, and the probe error path that follows a
failed devm_snd_soc_register_component() returns without undoing it.
The PCM component, its allocation and the requested DMA channels stay
behind after the device is unbound, and the next bind registers a
second one on top.

Use devm_snd_dmaengine_pcm_register() so that devres releases it on
unbind and on probe failure, after the DAI component registered later.

Fixes: 11b943c06a1c ("ASoC: Intel: KMB: Enable DMA transfer mode")
Signed-off-by: Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>
---
Found by the spec2patch formal prover, with the help of an AI coding
assistant (Claude); I reviewed the analysis and the fix.
---
 sound/soc/intel/keembay/kmb_platform.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/sound/soc/intel/keembay/kmb_platform.c b/sound/soc/intel/keembay/kmb_platform.c
index 1ca8ef95d41e..2a8cc47ae3b3 100644
--- a/sound/soc/intel/keembay/kmb_platform.c
+++ b/sound/soc/intel/keembay/kmb_platform.c
@@ -888,8 +888,8 @@ static int kmb_plat_dai_probe(struct platform_device *pdev)
 	} else {
 		kmb_i2s->play_dma_data.addr = res->start + I2S_TXDMA;
 		kmb_i2s->capture_dma_data.addr = res->start + I2S_RXDMA;
-		ret = snd_dmaengine_pcm_register(&pdev->dev,
-						 NULL, 0);
+		ret = devm_snd_dmaengine_pcm_register(&pdev->dev,
+						      NULL, 0);
 		if (ret) {
 			dev_err(&pdev->dev, "could not register dmaengine: %d\n",
 				ret);

---
base-commit: 25faec9ce61c01fb45abf812a222c5b43c3cd5c5
change-id: 20261129-s2p-v01-3626a957168d

Best regards,
--  
Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>



Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796152223;
	b=GhS5209BQQwXPsxBM7AX9/Mfbodh7wV2AXQIxKQAgLUnTqf9oSyOnvQKy/uuMHiXvg2H
	 Ovq5WXAkSniKKY9aU1JxoDbvW7B01JE5vNmMgwL4yPe01o+Ls7qL04Sno5CsTcIXEp4Dw
	 wR60JwFGj7Zx5w4SML6mJ23vw6gCFHJpAU5llk75C7cjOuKrlmGDZrUdVGUKCIv8T7iaS
	 BgrfpfZBRyJ8t4iE9L3UqeBKy7c1pOhT5CuW4WbrbJBFZAD+wk9l5UOAqfkFy3KK0FY4j
	 Oog0EWEIWuhfPi/NtaSVGxlV2LBVAp14QDYVjmV7SR47eu0cfDmQD30bG9owmRvScbA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796152223;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=gsOdkxpfjLELFLCq2DcKXJejNi2R0JQ0LTSJ78XhLp4=;
	b=xaIYkMHRPC1P9tQsYPjL9EC2Cxz0pQN7vR1BDMvCz1211FH+MsCQWjoVjT5WgH3RAGZ+
	 UH/wGXEtRJe3EPkG1cwtzzzSrEtVpCcFwh0MisjpPWGogN0BzOROHz1kQ+wa3IASTrYa0
	 0n8UVadDWoxskNC3+lwvCpeNSPHMj6NYdZ/viw8y68bYvx1pUoG8wiK5wBc9Y8ZaaXcIw
	 zIyQprqwxWCGnevN+OSGCgF9ttjwP6v+HVeSNxYu6kETWbADFl4FyKAMwMAD0XFGeE8B4
	 2TV7/d8ZCFcVL+A54iVcKfpBdRMtxQjXiSAPOnU4vRx4qfnN/nIrponAjMPXIqEsG2A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kpUgmrda;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 991BB606A320;
	Tue,  1 Dec 2026 19:10:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kpUgmrda
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796152223;
	b=fqY+0haYeBFDHAknm8a4V3+GamDyOEAqBzJrq6eR7TOYkY6MixoNwziFDu0q2m28ys1T
	 wphnQqWLTxmoHz8KIfmZvI8ai4Syj97zu/nTMQHhi2pyzslgOtpuNkJDDg9kdYoSqCpI1
	 jIxP10zLV9yN0naDq7Tt7YTOHnm8Db365MCH87CB8PX8b2ZR7UQyXlFN59IFPPgJSxKxb
	 GVeVeikiAw6WA35SApkUYT6rgrHpd3ka8KQapMwd3kMW4yEUg17aTD845pF34jAM2rkS+
	 Llx9YCaBxs9Ujkb7kq2Wnv6blbBTIRC4l7ZNu8PbxHq30rxrLZSWhE+iQAgFFJHSJ/Q==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796152223;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=gsOdkxpfjLELFLCq2DcKXJejNi2R0JQ0LTSJ78XhLp4=;
	b=mh8OxMoehWJ+ZK3gJiSx90tyRBVowAh0cVWOs6tDeKcxd6vP3VzeTpXAmamUb0AIISXT
	 pGvhnPJ0XOo9nWjwyzp4cd5wYpNJNX3JcNb1nnVF3iSuA7grXo9so0cm7h5puckqq7ic1
	 uSdHvdlNzRn7JRzy1I3+JqRvxrY94pfPX4K2PJ9kxJVMdg6SXcCeASP775yrgCMSM9O7V
	 b1bSUaWEt5mgL4fz8dSsYpJ4XwkhAFijBNJNJ9JOjLNGfG4mx8yoSCN5s16HvbDMnTGyc
	 rlmL8UsHBp7HljniPa9kb0l/AwSCpv+5Q2K7tTj2Cb7wpuco3QG7aBcfss6DilSnwEg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id D61651F0089F;
	Tue,  1 Dec 2026 19:10:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796152223;
	bh=gsOdkxpfjLELFLCq2DcKXJejNi2R0JQ0LTSJ78XhLp4=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=kpUgmrdarevS2P98Bf3o9Lb8tDXYEpvEaT6Kqn+w45+q/lVY4mXdTJ6dooAwrfq5z
	 pDfsJXBqYm10E/AVCFDxigFsMLM1onnYzjT9tDj4qq3ZzO9QSdcnENI47Kucu/II84
	 DdndgdPLlzbx67qo4siBoIurP1q51MbjFBLC7nFmA/yRHMM7t4rDgwKcsVtAbv1T2o
	 oecAia21KGeyoCXIpKfkKpTTvMo2Jm6mT6JnPy2e1vyU3YwxLFA86JS58BnzxeGK3j
	 BE4mJ7X8711Tp782OS4HhWKGDOVkosC8RU53BQIYQsiHTjJ6xnTegFq6guSHUkQtvE
	 cTbao5OYXJArg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 60F774EF68;
	Tue,  1 Dec 2026 19:10:12 +0000 (UTC)
From: Arina Kharlamova via B4 Relay <devnull+arina.kharlamova.mbzuai.ac.ae@kernel.org>
Date: Tue, 01 Dec 2026 23:07:03 +0400
Subject: [PATCH 4/6] ASoC: es9356: disable runtime PM in remove
 unconditionally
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
Message-Id: <20261201-s2p-asoc-rpm-v1-4-477189293ad4@mbzuai.ac.ae>
References: <20261201-s2p-asoc-rpm-v1-0-477189293ad4@mbzuai.ac.ae>
In-Reply-To: <20261201-s2p-asoc-rpm-v1-0-477189293ad4@mbzuai.ac.ae>
To: David Rhodes <david.rhodes@cirrus.com>, 
 Richard Fitzgerald <rf@opensource.cirrus.com>, 
 Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>, 
 Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>, 
 Charles Keepax <ckeepax@opensource.cirrus.com>, 
 Zhang Yi <zhangyi@everest-semi.com>, Oder Chiou <oder_chiou@realtek.com>, 
 ChiYuan Huang <cy_huang@richtek.com>, 
 Srinivas Kandagatla <srini@kernel.org>
Cc: linux-sound@vger.kernel.org, patches@opensource.cirrus.com, 
 linux-arm-msm@vger.kernel.org, 
 Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796152210; l=1312;
 i=arina.kharlamova@mbzuai.ac.ae; s=20261123; h=from:subject:message-id;
 bh=1bjqHTeO2WmnLTLT0EiuRT9QpnH8G5khLpleTH238hY=;
 b=yBTM1E+ZZWggi74nR2eJzeF2Hq8IMGNrQRHD/rlKWvlWWcq7EPVP7wIfRMJlHe64eUzRClWbM
 j6I2rTLlNXUDCtLk2aWlYcuvdhfNLpdDI5lfuQUSaMGcDkMHt88Xzv/
X-Developer-Key: i=arina.kharlamova@mbzuai.ac.ae; a=ed25519;
 pk=DzQWwMpUtJvSDuzprqvRdbrC72n4Sq8dW6cq3NRt2Mk=
X-Endpoint-Received: by B4 Relay for arina.kharlamova@mbzuai.ac.ae/20261123
 with auth_id=1625
X-Original-From: Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>
Reply-To: arina.kharlamova@mbzuai.ac.ae
Content-Transfer-Encoding: 7bit

From: Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>

es9356_sdca_init() enables runtime PM at probe time, before the codec
is enumerated. es9356_sdw_remove() calls pm_runtime_disable() only if
first_hw_init is set, and that flag is set in es9356_sdca_io_init()
once the codec has attached for the first time.

If the driver is unbound before the codec ever attached, runtime PM
stays enabled on the SoundWire device. The next probe calls
pm_runtime_enable() again and the PM core prints "Unbalanced
pm_runtime_enable!".

Disable runtime PM in remove unconditionally, as max98373-sdw and
rt711-sdca do.

Fixes: 5d9cb740cd38 ("ASoC: es9356-sdca: Add ES9356 SDCA driver")
Signed-off-by: Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>
---
 sound/soc/codecs/es9356.c | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/sound/soc/codecs/es9356.c b/sound/soc/codecs/es9356.c
index cc69336dff79..267db423b691 100644
--- a/sound/soc/codecs/es9356.c
+++ b/sound/soc/codecs/es9356.c
@@ -1150,8 +1150,7 @@ static void es9356_sdw_remove(struct sdw_slave *slave)
 		cancel_delayed_work_sync(&es9356->button_detect_work);
 	}
 
-	if (es9356->first_hw_init)
-		pm_runtime_disable(&slave->dev);
+	pm_runtime_disable(&slave->dev);
 
 	mutex_destroy(&es9356->disable_irq_lock);
 	mutex_destroy(&es9356->pde_lock);

-- 
Git-157)



Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796296376;
	b=aklrIjroOP5Uo59CqRmAJosBXyIC5WLjCJ9Z0SPccN0ZJ0kHTbqPYwcb1S61LX6hj3Bx
	 QE4jCkSKQ7zRjIqA+IXTVO+Wex7GvpGdsCacbiuxnYQXK/SkTSXfDic3ajUqJQm/LV4YT
	 3nH49ycpf02ZrTb19sDS5sUuBAnlEEj8U851nzIVoLTOPjeH7JrCqlOvj+v4d6XrTHHTt
	 MVEE4x76uAQk1k0R7Pp/mpdPX2t1NhEsu8UVHL2PNL7lorFq/SaDvGvzRUcETMXvYZDsz
	 gKlHRsGqwfrxyDO1j5cqhSOYcT9L0MvREwRTeS7gCoFg9vpqaPuXOi1gV7Yp51QO5Jw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796296376;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=B1dAeruKQ6B76/MLkjF45Ki4S0q1JgF0z3VJaOs2B4g=;
	b=HPcOfeKfv17SmflAR15pDbIhH/zkaSJcH2PyG8XDB9p9rB5CGYRM/id70FXlOMyyX6wm
	 sBBOF9SbHxhujs0KKBY9TPnuWZEwZb/LIX35DIlMHs3IJ/8m60CwKO4J/2/r/XYo3vmTh
	 gLl6g5oEzvuIvmk014TQm4kqO7WIZWCTyrP4laJhbI6Tvqua+KNjJZbj6Cx8Ng/GXL9St
	 dshL2cHDqbAHS+TYCk+yYezqreFtjrRMQKsbwFdaT79fOV6UFH7awULkwxFEFhEC7EjwG
	 49FiSJW0SuiOBw7JIyB7f1SzORvRdIEgjD18Ia1l897rehu1dbYSvqiAqsspW+uph2w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Zzr+vWFL;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DB58E606A32C
	for <linux-sound@vger.kernel.org>; Thu,  3 Dec 2026 11:12:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Zzr+vWFL
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796296376;
	b=PxyMONNc2eqUZP3U5cqDVQnPZmb0fW3qp2UdS5YzjySJa/WGnEaVgp8tySOVxdjtL8v3
	 HOLVWW3eaLdPUXazbnyVlY0fkyZrRepn1+rzc80iA9iGMpMZvmr1y2WCJDtF60TJJbMFu
	 LyErbNoUmHNY8xTCFeaUW5pxLTgc+kdsQedVyw25HN0cbAbzxfRQ3UdhOBg6RkhLtQ63B
	 +ih76wcP4IAqtVwkfEn4HTQ5V4xPnpwx36MCQbrs0jC5RhxCpLG7T/f9HnQyEkNl2JirZ
	 9mS/M8H5+vRml8aKfqx/dfUPlcRJf/OTMye1udnZ1lT/ZK7JLO0PkxTXJCiMm+07IxQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796296376;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=B1dAeruKQ6B76/MLkjF45Ki4S0q1JgF0z3VJaOs2B4g=;
	b=R71bArJCDNS1AoeNnWa6WEXQlQio0o1JqdhcYoAnmPuSdaR3nyxE3Bv8bFUldkD/GYrU
	 M2/CW2oUuHdpuT7+mm/aj4kn/dEfDqIgE2+lklxgA0GOffMiHKs3rq4vdcE8JQVcFZ4gG
	 yJtvhplTinMhqq6vG1X5vOuSCkFJexEGrQwguEigXVydX8z+HkSNO2Mo3HaAps4yebfxS
	 zvpX38BGYe1hcrInIppamgHTJMsXPcEdZhrR92Y03g07j72m2D4G1+CebaHnR+ckfx3gz
	 ysC9pyB72SMK/JoxbdCluNJ9jwr7nNHWc9v9/MUwn/iDLFEb+aDbayad8ltq1SRcKMA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id C4E221F0089B;
	Thu,  3 Dec 2026 11:12:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796296376;
	bh=B1dAeruKQ6B76/MLkjF45Ki4S0q1JgF0z3VJaOs2B4g=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=Zzr+vWFLTuVvB9hneEE/mZYKr9LssFuNEhJxVWAhU5YfwKGGqRQ0tKRZeMQO/9UwU
	 4mNmjJOhsRwHmdb384RSp3szwpYvm7K6U+yI32KQ8FVxHkLAPP3RZYkC/9l+1G3ev7
	 CrxeH94lmuBCOGDM4PEaaZXYHCOUEUrNg8JL8EWaiyVKtq59RKz611ZikcRM+60InM
	 9hVmipGMBJq8y+QpTykBTXhIbiA3eCCcqXjQjvkL0qHmA/KNRWHkBD2EQc2exG02Kx
	 dQirrBghbS1eDwT3+xhG7loqehi7SofpMNrjm+33uAr/tSIqdNBxxB1NGGbJLKk/om
	 mNHPW29eZVRtQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 4AF074F928;
	Thu,  3 Dec 2026 11:12:55 +0000 (UTC)
From: Arina Kharlamova via B4 Relay <devnull+arina.kharlamova.mbzuai.ac.ae@kernel.org>
Date: Thu, 03 Dec 2026 15:12:33 +0400
Subject: [PATCH v2 1/2] ASoC: tas2552: Fix runtime PM usage count underflow
 in probe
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
Message-Id: <20261203-tas2552-rpm-v2-1-7292beb88b1f@mbzuai.ac.ae>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796296374; l=1818;
 i=arina.kharlamova@mbzuai.ac.ae; s=20261123; h=from:subject:message-id;
 bh=zUw2Tm3BzAhW+UOhPHM3QAcejXNy0Ux/B+ZC6U8TH/k=;
 b=pkggkqO+abSykLMLYCrv/RJkw/qJdmCBX/A1YjaXHYvHUlZaawaOfIUZfpdybaCshsZOlgBcx
 43Wf7WjnX6/CvhxY+bNUNlFtMletfFyP9dgedW3nLXR+isoSSNWQ4ES
X-Developer-Key: i=arina.kharlamova@mbzuai.ac.ae; a=ed25519;
 pk=DzQWwMpUtJvSDuzprqvRdbrC72n4Sq8dW6cq3NRt2Mk=
X-Endpoint-Received: by B4 Relay for arina.kharlamova@mbzuai.ac.ae/20261123
 with auth_id=1625
X-Original-From: Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>
Reply-To: arina.kharlamova@mbzuai.ac.ae
Content-Transfer-Encoding: 7bit

From: Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>

tas2552_probe() calls pm_runtime_put_sync_autosuspend() right after
pm_runtime_enable(), but nothing took a usage count reference before
it. Neither the I2C core nor the driver core holds one on the client
during probe, so the count is 0 and the runtime PM core prints
"Runtime PM usage count underflow!" on every probe. Before that check
was added in v5.19 the count went to -1 instead.

Remove the put. The device is active after probe as before, and
tas2552_component_probe() takes the first reference.

The error path after devm_snd_soc_register_component() made up for
the put with pm_runtime_get_noresume() and left runtime PM enabled.
Disable runtime PM there instead.

Fixes: 5df7f71d5cdf ("ASoC: tas2552: Support TI TAS2552 Amplifier")
Fixes: 7b3f5b207da5 ("ASoC: codecs: Fix runtime PM imbalance in tas2552_probe")
Signed-off-by: Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>
---
 sound/soc/codecs/tas2552.c | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/sound/soc/codecs/tas2552.c b/sound/soc/codecs/tas2552.c
index 7fda383043ed..0f0c6f1afde7 100644
--- a/sound/soc/codecs/tas2552.c
+++ b/sound/soc/codecs/tas2552.c
@@ -746,7 +746,6 @@ static int tas2552_probe(struct i2c_client *client)
 	pm_runtime_set_autosuspend_delay(&client->dev, 1000);
 	pm_runtime_use_autosuspend(&client->dev);
 	pm_runtime_enable(&client->dev);
-	pm_runtime_put_sync_autosuspend(&client->dev);
 
 	dev_set_drvdata(&client->dev, data);
 
@@ -755,7 +754,7 @@ static int tas2552_probe(struct i2c_client *client)
 				      tas2552_dai, ARRAY_SIZE(tas2552_dai));
 	if (ret < 0) {
 		dev_err(&client->dev, "Failed to register component: %d\n", ret);
-		pm_runtime_get_noresume(&client->dev);
+		pm_runtime_disable(&client->dev);
 	}
 
 	return ret;

-- 
Git-157)



Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796153057;
	b=pv3+0Xys0+OJ7RhKndJo8FhQ0sUOOT8HkFlTPNSf5WKzHAHJbGqdSHa65OWu6VEzeslO
	 EaPwCyZ+Ry/34DCLq9WsbILkm8gX3jvcinXv2nlh6A8H0PeE42nD4tRp85kXQsRFl/kSp
	 CUJ92zldGUC5w48ljfnzJSJgsk6fg74bsmYM0SoL9xlew5zcjZW0VjF/nIyD+sp2b7bju
	 ErqZW8w+JQQM0Ies5+lMYNY0xDx9WL6GePd8mNip/hwqLYSNJZx+V1vhMcFWLiRe99awk
	 wK3So9ID/ZKmmIaDkI2pd7DhGMR0zNHtEEmzbBUk8Qi73GeB1lmbgBXOdMO28xYhywA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796153057;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=B1dAeruKQ6B76/MLkjF45Ki4S0q1JgF0z3VJaOs2B4g=;
	b=Z91gaaWFXtSBssIL4OxhwNmwY+w8e9yEJmRzrOpYeHZrYJyZfsPFod7njXLLQazYeVci
	 HbQ+V8ZuTfaKt9otiMZUDeI/OrRqsTtoekVd82jRDl5wQdvzirBeTXFBbjxzr6DfX1I00
	 5yL/MkVXTdAXWCvG27lGj+Q0VHFwVghY1jjAa7CL9ACquiS7UFWgy/svmrjcN2pgeamaL
	 uUYVsOnsL1Du5M/+W6MUYJeI+KuUOC/ZpsG49UKHTk0Ft/foFDfBndZVRbEHYzRZfuM6z
	 vGJ/TWFNBByFi4RD1qi9OvQb77UKLaJ4j5Dftop4bNLHM96SsoYTsZsWVzIQBDUFQFQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oXNED4Ue;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 75B8F606A31A
	for <linux-sound@vger.kernel.org>; Tue,  1 Dec 2026 19:24:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oXNED4Ue
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796153056;
	b=HFU32Emq8s1mxKGV39W2WxLrw/y7aiKQi57fNdtPA4vry3nTvui3OA83gJwd4Omq/58I
	 cxRh8NSaJgJawTeqjQ9iqU4GdYjwnKDhQVBSgxFt4f72eza7jQFa5ofJvgZN4PF6Vcxrq
	 8IA2wc0W2eibrb5dFsSyqbQVGQUJOkUi7xjxNHacVtmv7US7yaNmPEMkyWVbcdyK4p8MY
	 xZzofWPaqx9H0ga5xVTH+M9MMxXRJFuPg/6eJ10z+YgjJkN01PX//RBuvpCLLbWlV3M8o
	 bfE7xkS5KZz91yevUOYmsHJhSys7u/wL5Gu02ixq2O1Ev2yEKMLR9E6c/TAKbkoMGng==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796153056;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=B1dAeruKQ6B76/MLkjF45Ki4S0q1JgF0z3VJaOs2B4g=;
	b=gFEzChvAfKQRFVjuvsKqi5e87zb9UsNzwfWTcwsDF31vJ11zeOZ6wA252YZtgdMDh44o
	 Ek5OJw1N73TTPI5jY3dMRg3m2J7yV2Hq+KMgCJLcoeWzAiRlfHVQ2Zhw5eeCg4i4vWkpv
	 du1CngzO0ioKf5R3Ro5bHwx/jBHdCuI9IPTuDGNBpPBF/Jm0IEp92oNRc/ROuwdi7e//+
	 VbDVW0KCgBMeJvYLCT+L3PTD/Zkp25p90IxG7T84t9CIMzdLVWNxNK8nGetVN5oa6bHyi
	 uw2PFptCz0AARamKz0CxSDKmL3zcvY9AGme9L9Up9XwN2pdhPZvKrAicnfjrSqtZdlg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 766271F0092B;
	Tue,  1 Dec 2026 19:24:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796153056;
	bh=B1dAeruKQ6B76/MLkjF45Ki4S0q1JgF0z3VJaOs2B4g=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=oXNED4Uexz8FfcaqkQLzWtI/dMknZvQdN4cgAxoUAyuwSCQtn3fT2OsleYtRMLYlA
	 4AHMX6sPL8Aor7nnbkHfzA6SVHFuo1kUEz/ug6YBygg64cQykj2eSsJ/bpXPXvIsl6
	 GBmZxPfsV/6fDMMES/aZmS/yxu8i4CiYFUS7GfVyfXIbIWwX85GpfOPhcwfO4hwu6I
	 3ui0AcBfVYj7AE5JNYoESltIHFcBg8OCT/u2BlkAMZoAQ7Noopriudd5DFn6TXl1xj
	 hq2369B1S7ie9YJ4N7Ke0vWfFtuX1IWP8nY/8QrTDba3uO1tk3odkCWZg2gicR8HHK
	 3iHeomQ1W8bqw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 0765A4EFE6;
	Tue,  1 Dec 2026 19:24:12 +0000 (UTC)
From: Arina Kharlamova via B4 Relay <devnull+arina.kharlamova.mbzuai.ac.ae@kernel.org>
Date: Tue, 01 Dec 2026 23:24:06 +0400
Subject: [PATCH 1/2] ASoC: tas2552: Fix runtime PM usage count underflow in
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
Message-Id: <20261201-tas2552-rpm-v1-1-2bac34f9f68f@mbzuai.ac.ae>
References: <20261201-tas2552-rpm-v1-0-2bac34f9f68f@mbzuai.ac.ae>
In-Reply-To: <20261201-tas2552-rpm-v1-0-2bac34f9f68f@mbzuai.ac.ae>
To: Baojun Xu <baojun.xu@ti.com>, Sen Wang <sen@ti.com>, 
 Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>, 
 Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>, 
 Dinghao Liu <dinghao.liu@zju.edu.cn>, Shenghao Ding <shenghao-ding@ti.com>, 
 Kevin Lu <kevin-lu@ti.com>
Cc: linux-sound@vger.kernel.org, 
 Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796153050; l=1818;
 i=arina.kharlamova@mbzuai.ac.ae; s=20261123; h=from:subject:message-id;
 bh=zUw2Tm3BzAhW+UOhPHM3QAcejXNy0Ux/B+ZC6U8TH/k=;
 b=twNPOHRHi0LRVkWxbtEvrwrXZOoFuB7MHC9MRBbaY6PhGCEl0QGfNC8UwaAIjBuHKHQ0pnyfb
 RUCHKJ9y7kzBt5xXAM4KvdLyt88KVfZPmCcwamgq/aoE8qCG7kxmsZ7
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



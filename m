Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796819796;
	b=cxWLk0wN1jXTZRlRh4ng6+2tiHV3iWl/OKAqsxDlO5c7fBP6nPxJ3mtxaqVVzk2KB/o4
	 aDJhLFcFZ0FFQQHwlfC4t/gISXniPMGQSv8aNWuUIqCSeEh/i02y4fTrGsJQIIrzKuR9t
	 ysdoKX7vlF5qDmhrZq/D/5fqAXP2SYkIZIrkO/SM77ueGILqWKIkJDXEqCT3Xzq6AR4SK
	 vjQcFm9qzdylXEpjdUqcp+GVQDTtgNwqSL7foiJmZmBJkb5T3G6CS36lGR7NH+Cwp83zs
	 1dLK5CDsHRhd+aEgfNsBspzrZe64I7eCDxWOv82vjRPIoD88N+8hnMCgB9zix1ota/w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796819796;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=YRNe63GWdawGsJ7P8D1IV6p2c6fozD9pVxfEfCG6MSg=;
	b=R/FJzaXZvjCe3mbr4UmqqMNnr/ghxDMDOvpxb+jLWqlzoxHkE4bCNDh4DSS0hMl+ND05
	 mkLqrFGTGdeSA1aBImzPicwKzA3wqH7O/sn46AFxBQzmxbuePXozYfqGdy7rOBnK3FSQ/
	 /3M/9ea/CWSTnJ0O8C7f2E5PaGpAJl+VvLRb00SGImavZcT6uVvUEKxLlxuJYmcwChMfb
	 zdVHpgk6n3IBxnhgfyVZaZn+4Ks29t7Qq9Ehdg4svTPpThnIjAnvZnTGnOG6YxEfIt4Pn
	 4cu3Hswlpsygjt19Z01UUlwSEiB7bqqNrxF4c3fdfvp0aNaTEx9sVDnpzn/SeB7zh+Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="k3dFmI8/";
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E6D5C606A685;
	Wed,  9 Dec 2026 12:36:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=k3dFmI8/
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796819795;
	b=Z9+fmQrmHvAzRwHdqCRgCZkM5Uvxce5EqwB8s1DZ2X5hHwC5xdD4hPXHSgYdz4QQY5sg
	 t+D6zZxYmo1A2yMXkLFyDrYSp3WYrk/yv5bBbrkIG8CloWbcZxuW2uDpL++YX3MJUAiN8
	 QNX2ecxDK+/IFuLcfdXvBexj+S+rpVfLQUGsrRv2s4KCr0phXuxFzAwuTMQ6E/930suz3
	 1ZUDO3NXM6P9ahRdX0EZeoWZmGweS5Bl9QiK3uCo53msKnaQRnsnJwwBRV4tFz3TgUAlX
	 3TGOnS2EiF743u5xxWOwXOmkgS6IUzC2ReguZnsN/y2GyIiuvV6i1wk6q41V553s5gA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796819795;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=YRNe63GWdawGsJ7P8D1IV6p2c6fozD9pVxfEfCG6MSg=;
	b=rnZVwlOUNC9LCmTgkZkXvS1DS3o4HEXthZUxrvj2kzZC8hEPaK7+OZJ3UrgETTo5qV4R
	 NN0DKtg3Vs4RHeZ5/t81rqMTgZm7UQzvCHWvK8RGp+VUTYIxULoEfB4/uso1K2URMHNTP
	 FHyBQ1T0XfsgVJ21WPVfTlv+jaVhTdjsyNNE1D0CwCCYjQ4vL9/nr4oNQVzo3nnrqNpKx
	 bOVBY7fMJqZ8+ked1RMD1Qn2BtVtN2rU2rH4BeDWxh/Ve6ro98RfaIK4/PaK0WCPlCWmr
	 0ZZlkbF2q4ovhBXBpdjFwtVh6AKNhUkxz1s5lxqYvgGCLBfsKipn7E2NMOQulWxB42Q==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 729EB1F00A07;
	Wed,  9 Dec 2026 12:36:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796819795;
	bh=YRNe63GWdawGsJ7P8D1IV6p2c6fozD9pVxfEfCG6MSg=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=k3dFmI8/txYP62LkZDllWiv6munUTVJGY6MuPNQDRiOXVr7V1M0X9WYKuIM3jeNwT
	 Al5/6246OzERgPLWKk3kS0mAodCrvzU+QksASEZat/LIZzYxqcWGs9+REulzkFTbtf
	 PZ3vVF/ME4bII/oQEndm+QEss3W0zbceHILEhmAX6foNCvBoU7E9N51cvvk/xnOaT9
	 ivzRHJ48wPV8pz1tbzqo+Lj5bvtN+JUFjVVS5Xk6VuDccK9zgp82YMQR6+qLwTudhK
	 WxoAZLaEE0lBJj/xKZWeEy6jTnxf/+scF/T5iu1tuE+1kBgSF7OvnlYaFBTKR0HSmB
	 rRsDLj2LFghpg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id F1AF751913;
	Wed,  9 Dec 2026 12:36:33 +0000 (UTC)
From: Suyuan Wang via B4 Relay <devnull+shyckless.gmail.com@kernel.org>
Date: Wed, 09 Dec 2026 12:36:33 +0000
Subject: [PATCH v4 3/5] ASoC: arizona-jack: Use arizona_stop_mic() when
 disabling jack detection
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
Content-Transfer-Encoding: 7bit
Message-Id: <20261209-arizona-jack-remove-v4-3-a4873503303d@gmail.com>
References: <20261209-arizona-jack-remove-v4-0-a4873503303d@gmail.com>
In-Reply-To: <20261209-arizona-jack-remove-v4-0-a4873503303d@gmail.com>
To: broonie@kernel.org, hansg@kernel.org, lgirdwood@gmail.com
Cc: linux-kernel@vger.kernel.org, perex@perex.cz, 
 patches@opensource.cirrus.com, linux-sound@vger.kernel.org, 
 peter.ujfalusi@linux.intel.com, tiwai@suse.com, 
 kai.vehmanen@linux.intel.com, yung-chuan.liao@linux.intel.com, 
 pierre-louis.bossart@linux.dev, ckeepax@opensource.cirrus.com, 
 cezary.rojewski@intel.com
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796819791; l=2224;
 i=shyckless@gmail.com; s=default; h=from:subject:message-id;
 bh=WU75e1Qbx6taQINCllAW+YDexRw/h0/u89881MW79Xw=;
 b=CcROjjVJA1taA3OdH6LkqFXTiavHUtMHaYnWWhZQLDlzkNLjpbbg7ZUymfOQOnSka4K/pbv3v
 7m6tyX9ESBhCwnxeyxgvqPKVfME5JOXuRfT8OWmlF+U1qPj+W61Yng0
X-Developer-Key: i=shyckless@gmail.com; a=ed25519;
 pk=pMtccVGiWES3bV+7YBFuBclkvq2n2HBHQ5azaBrK2lY=
X-Endpoint-Received: by B4 Relay for shyckless@gmail.com/default with
 auth_id=1498
X-Original-From: Suyuan Wang <shyckless@gmail.com>
Reply-To: shyckless@gmail.com

From: Suyuan Wang <stevewong@hust.edu.cn>

When jack detection is disabled while MICD is running, for example with
a headset plugged in, arizona_jack_disable_jack_detect() clears
ARIZONA_MICD_ENA and drops the MICVDD and runtime PM references itself.
That is only part of what arizona_stop_mic() does. It leaves 0x294 at
0x0 on wm5102 rev A, leaves MICVDD out of bypass, and leaves the MICBIAS
pin enabled if micd-force-micbias is set.

Call arizona_stop_mic() instead. If MICD is already off, all it does is
restore the bypass and the rev A register, which is harmless.

The open-coded version came from commit 00053de52231 ("extcon: arizona:
Disable mic detect if running when driver is removed") in the old
extcon driver and was moved here unchanged.

Charles suggested not duplicating the rev A sequence, and Sashiko pointed
out the rest while reviewing v2 and v3.

Fixes: 00053de52231 ("extcon: arizona: Disable mic detect if running when driver is removed")
Co-developed-by: Kaixuan Li <kaixuan.li@ntu.edu.sg>
Signed-off-by: Kaixuan Li <kaixuan.li@ntu.edu.sg>
Signed-off-by: Suyuan Wang <stevewong@hust.edu.cn>
---
 sound/soc/codecs/arizona-jack.c | 12 +-----------
 1 file changed, 1 insertion(+), 11 deletions(-)

diff --git a/sound/soc/codecs/arizona-jack.c b/sound/soc/codecs/arizona-jack.c
index 5e888c40c6e4..ef235edc4d20 100644
--- a/sound/soc/codecs/arizona-jack.c
+++ b/sound/soc/codecs/arizona-jack.c
@@ -1393,8 +1393,6 @@ static int arizona_jack_disable_jack_detect(struct arizona_priv *info)
 {
 	struct arizona *arizona = info->arizona;
 	int jack_irq_rise, jack_irq_fall;
-	bool change;
-	int ret;
 
 	if (!info->jack)
 		return 0;
@@ -1438,15 +1436,7 @@ static int arizona_jack_disable_jack_detect(struct arizona_priv *info)
 		info->hpdet_active = false;
 	}
 
-	ret = regmap_update_bits_check(arizona->regmap, ARIZONA_MIC_DETECT_1,
-				       ARIZONA_MICD_ENA, 0,
-				       &change);
-	if (ret < 0) {
-		dev_err(arizona->dev, "Failed to disable micd on remove: %d\n", ret);
-	} else if (change) {
-		regulator_disable(info->micvdd);
-		pm_runtime_put(arizona->dev);
-	}
+	arizona_stop_mic(info);
 
 	regmap_update_bits(arizona->regmap,
 			   ARIZONA_MICD_CLAMP_CONTROL,

-- 
2.34.1



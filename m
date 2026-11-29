Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1795937369;
	b=DjeWcvFC7PTvkXQF8WDW1pDwU7eUeq2Uf/N3561W4ZhNKNXn/Sy4LDHj8qKYtgGhIGyP
	 RmrEiO1YiE37tD2nNYkd+tTol2xoapEFhX8pp/0IbOx0cCAlI6bnemj0kj14hgPyPiT36
	 k4NrwZdZFsiG06K8wUyEGH+UK+Maj+x9q4yaw++IOfMShphYjBQN9xFaiXyHGE196jskw
	 wm90H6QhTDbl8v7hhONWlED934GBM6Rr+SCYBaLHfjxC2cbp07uD0xc/NN6d82mhSKQjN
	 14/oW7FD6zLSbbVEDkCjRyiXWSQ+s5loJusYbva86Wl4t3gWCJbOWuiQsBc3ZHjU/sQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795937369;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=S4ICxMYuc5BlO/vAtop5513SGXlygBHyWcIBLSeANIs=;
	b=0v85tS1oCZo7+zOg8c56Ei+v1KjglUZ3Kc2lNrix4I86Q5Oqm6yWi/kCC9aZ2CkqHtwo
	 XFx+Q34+wIwBmAZ6ldcp/qXN311hsdM/Jx+7FlVZdYE+MLhdi8jt8kLlpi5pth7cGdCp4
	 8HzwwemquUvQhHNMMmjggA8NW3nCFHUDCdJ/1ZFLjICMZT38ATe3Q9+skmcamMypcqcTD
	 +gaikE9E/2ItmHzI1S+pGtPE9T8hYe9ZCN6XcIw55inBle3MTlhgKjNTxG4cYA2TOXYH0
	 Qd9VqTEa41U2F2ANJ/qEiM8J3dqMDxMQakmJ5cJGo+16h3tHZIINr1V38nadtv9BYVQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SZCphil8;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 07E13606A323
	for <linux-sound@vger.kernel.org>; Sun, 29 Nov 2026 07:29:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SZCphil8
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1795937368;
	b=LRXJO8HofvRnHiOAnijvnBQcxbZuLn25hgLiyo7dUdFApxHNtlSr+k9FiNJMptPGiG+h
	 z0Ur8mAvqRlH1RLCurCiS6MxWPk064K6/7hBOeBY7KQuHQHPGhDC5ao8MGD5YUWWbMF8K
	 UobI2oaJ6JJ+zDIDCaEeGtSTyoKjYN4qf5vR2eYWu+UhOdyomShyTMcjA4X3K+81RFz0z
	 IerG/oOIpMT6wV5Jp3xRgTJbQlnvXrw4PPhClPNQSgkT9OakRqfxI3+vv4Z6aQI0m4tOU
	 wB488hsb603BBmwEHXq1FgAbsMzyBPx3dUrC1QMd4vMjfpKr7bVP68NpE/fSqcNBCdA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1795937368;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=S4ICxMYuc5BlO/vAtop5513SGXlygBHyWcIBLSeANIs=;
	b=Rr6oOTlCAFb2CbPL6PrTi8dtPmRQ1R1xbKCOAGdayW1obzlijyVuAEPoGgqbEfSBcT0B
	 lzdrqnMPEKlqVZ/yNXdxrkWoHZTD/rZH9UTQVJ+jUriu38/oxg5Ow63xl/+tj5XbsGZgK
	 K/xDr+OG2NSjUGret5L5ezA00YK6HzGppisJAbDdkBsJ37w/djDvHTWg1EOaYIqe9IjG0
	 AP6SUdlvrTBFl1i6Xjqr6l+me0L7rb+ofyejNwMYtcoWuD9g7sLYDzUncbXopTEG8RqoG
	 nM8Jdh/UgX+/vwVXylXAgBSIQ+m4obr+jOvquAukX/MAYYY0Goa/olc7LFCvLGNBWCg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 8E6CD1F00897;
	Sun, 29 Nov 2026 07:29:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795937368;
	bh=S4ICxMYuc5BlO/vAtop5513SGXlygBHyWcIBLSeANIs=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=SZCphil8FvvGpTLJD9kb4Wfs+ECLtDg/5qMFbT8ssQ8NsuLFyIS7JeIKeqORia8mP
	 OsQDR+lpmJNqi3+T9vRnzX8thWGtCEsOAzlPhQrkZtmPZvHHICHVBaHCEqmBuEKfSh
	 V8YfqdVcFETTFmkSDNwqPLBOCkP7fFLgzxOU0tNQ9qWLqv8ztUn3QA54u1AXkS4BHh
	 IXscd+F4TxXg+dgkocvOy68uzhESmjy8kQYoIT7mchyS7h5I7/VPFxWq7nDebIkRxE
	 TQizVC/nDNuj+lQspySHfFhtdpCZnUS3fzAlKCXkVRf2eiK1a6C1OttYkUv+cmpf3s
	 rFv9Ej3LaU5HA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 1BC144E3B0;
	Sun, 29 Nov 2026 07:29:17 +0000 (UTC)
From: Arina Kharlamova via B4 Relay <devnull+arina.kharlamova.mbzuai.ac.ae@kernel.org>
Date: Sun, 29 Nov 2026 11:29:15 +0400
Subject: [PATCH] ASoC: max98363: disable runtime PM on remove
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
Message-Id: <20261129-s2p-v06-v1-1-883ca2ec3c43@mbzuai.ac.ae>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMSwqAMAxF0a1IxhaaogXdijjwk2ocqDRahOLer
 To8cN+LIOSZBOosgqfAwtuagHkGw9ytEykek8FoYxFNpcTsKmiryOFY6E47pBJSvXtyfH1PTft
 bzn6h4XjncN8PV+ULMGsAAAA=
X-Change-ID: 20261129-s2p-v06-ef1d40a0f1e5
To: Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>, 
 Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>, 
 Ryan Lee <ryans.lee@analog.com>, 
 Pierre-Louis Bossart <pierre-louis.bossart@linux.dev>
Cc: linux-sound@vger.kernel.org, 
 Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1795937356; l=1611;
 i=arina.kharlamova@mbzuai.ac.ae; s=20261123; h=from:subject:message-id;
 bh=ZZF0+9hpHxJcCEjGX+iQ9xAdT2fwoTJASKwKIdyCtqQ=;
 b=Gc2sfSVA1mTzm1T3jT5gQRv5D75ONsC//jh1kQzHYo0MSeGw0yxzRNygycOSXfSkF9qwIzuQi
 qWuAUOW/6jxDPpR+U4pFElowyDlcW28rjpuh1ckKikBK888jIJPIgQ9
X-Developer-Key: i=arina.kharlamova@mbzuai.ac.ae; a=ed25519;
 pk=DzQWwMpUtJvSDuzprqvRdbrC72n4Sq8dW6cq3NRt2Mk=
X-Endpoint-Received: by B4 Relay for arina.kharlamova@mbzuai.ac.ae/20261123
 with auth_id=1625
X-Original-From: Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>
Reply-To: arina.kharlamova@mbzuai.ac.ae
Content-Transfer-Encoding: 7bit

From: Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>

max98363_init() enables runtime PM for the SoundWire device, but the
driver has no remove callback, so runtime PM stays enabled after the
driver is unbound and the next bind warns about an unbalanced
pm_runtime_enable().

Add a remove callback that disables runtime PM, as the other Maxim and
Realtek SoundWire codecs do.

Fixes: 18c0af945fa3 ("ASoC: max98363: add soundwire amplifier driver")
Signed-off-by: Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>
---
Found by the spec2patch formal prover, with the help of an AI coding
assistant (Claude); I reviewed the analysis and the fix.
---
 sound/soc/codecs/max98363.c | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/sound/soc/codecs/max98363.c b/sound/soc/codecs/max98363.c
index 87755234a865..e93c49b2dd52 100644
--- a/sound/soc/codecs/max98363.c
+++ b/sound/soc/codecs/max98363.c
@@ -437,6 +437,11 @@ static int max98363_sdw_probe(struct sdw_slave *slave,
 	return max98363_init(slave, regmap);
 }
 
+static void max98363_sdw_remove(struct sdw_slave *slave)
+{
+	pm_runtime_disable(&slave->dev);
+}
+
 static const struct sdw_device_id max98363_id[] = {
 	SDW_SLAVE_ENTRY(0x019F, 0x8363, 0),
 	{},
@@ -449,6 +454,7 @@ static struct sdw_driver max98363_sdw_driver = {
 		.pm = pm_ptr(&max98363_pm),
 	},
 	.probe = max98363_sdw_probe,
+	.remove = max98363_sdw_remove,
 	.ops = &max98363_slave_ops,
 	.id_table = max98363_id,
 };

---
base-commit: 25faec9ce61c01fb45abf812a222c5b43c3cd5c5
change-id: 20261129-s2p-v06-ef1d40a0f1e5

Best regards,
--  
Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>



Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796819795;
	b=xbZ003PkMAhGp/YhRZx2jri+ImX9+kKByYa0v8q5wbr/o8pDX+lSzD6bpIYt3vCVjUZx
	 chZXQW+nX+2WivlqavMFIMfAfBEv/iP/iKTrEeNR3h9fCqHfvaq6n68AZi50A38BCGbaT
	 zrqLcajiF807afqmG+AbASL7BEOhWjF0b23nd2MkXZAMOvErMi1C3pmvZWWz6aQ0R8JaP
	 TjwNlM9hV3VutkMGP3TPSV3FdnRLQYH+jE9vq/OG/UHCaEdts/7jl/c0nXTo96L0nY2R8
	 4qeQm2wgjGKRKMnp1090awtEoFSM6oH52WEB0e/AqlV18oeLFHEqcBBwXR0nDFYGffw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796819795;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=4YYgnkYYB+hxyfGp+YPWAUbk4aAdDtzVBXobBscrW8Y=;
	b=znt3valJZrCP1Tj39lQumCBstzaFTEcHcivBV0N/Lvpc+rucaf03dbLoIWJP7wTl9Taa
	 dNPy00oZrzTCSHz15kjq8+QRfI/Bmmq9iNaWbBiLIW8kfRwVviefZS5nxT+nzZ6vXvODY
	 DmXgmZCl+JZ57vRuwHdSh/CLDb9UQJOb0uMN+l3pCZDvWpb+plEtynMGYPj/AZC1hzG0Q
	 ibm45N+N0IHUg9TCzKfceGlCUSlEEtWl4JUtdc6/zmX8QzBLT2qeH+eDw3wDupbiQ8jz7
	 hPyX/yc47wHmsPTfQ+jW+kMyw9nyjCk8tBd3RkF5SXmwS6rKx2J2BrPD/KJ0fzEWQFw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dOvDzIZc;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C66E3606A33E;
	Wed,  9 Dec 2026 12:36:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dOvDzIZc
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796819795;
	b=o8qwWpi4jMkwg8ToyEY20LvvI5txF3lhQJGe0Jk8g5THfhIS+umxpnTtTzSytDnu6I3t
	 mEnALM2+n0yEA1mnu5lsOBZL7OLT85aRcYpMjrkovmuWIG3Pj/3qIvELG+Ef1IvKje00A
	 mih/2AmoAuHikakC0UMjFLeFmlcK6eaQplaRuTnjpVfYjc551vFHVZUIsllN49TZSy+An
	 LdCd5cV3Nk/9hsBUCeyXwJxljqr64Q+mGrKv7J7v5i+1nt3iOPOjUVa5ZWweS8DE/nwuW
	 OXBvndPRYFLizibeS3NvRdKrWVeiTKwRtZoTPV6GzSVQl4EKlqfWvi3h1n4P12lwSpg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796819795;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=4YYgnkYYB+hxyfGp+YPWAUbk4aAdDtzVBXobBscrW8Y=;
	b=hqbnoFurD8PLG3MCfEK99OOMp2Oko8uWHHpNDuEH3sg04bCzjubq6UEvnBCZhAQGDhre
	 Q5wpaOtv++qS1O7Ey5hsafwlDR8LCe76ogQrp44zta5fMBUlDhVnpwqJwu+eeVGwjTyNv
	 bc+L/05zmJ7GGEP/nSDehdy5IsBBS7sGLA3UL7QEKl6XPOTvdX+gzLIKKvM2OzE5gux6B
	 El8ipPqlADeru4kT8kld1LH4H9QZSIRQVc0HrTfEiWuMp7B/tt1FGZLWVxTvG08O3wKzo
	 yLbS2OI4SdY/oCvZlkGNWzyzFJKiOoWP7XNzoudqOZV5OQM1jU40l3NQKO/OgbISgxA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 148901F00A04;
	Wed,  9 Dec 2026 12:36:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796819795;
	bh=4YYgnkYYB+hxyfGp+YPWAUbk4aAdDtzVBXobBscrW8Y=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=dOvDzIZcubf8vJmXpzsHhQUnYutnPsNw1l99lXmCpgqL7FA+ef79xMgu/EaDfoghr
	 sOU9sGFXjFX4hq40G16RNxGz5OqBehGseDFdqJ+oT/2sTO0TYV5z8CJ3HMqR+OLb7b
	 /0VzpTwayYTazo0EJc2n9L2Nrl844xxScGr+Mb5utV85VWLsccOBCqSSJWJj6Y9Pw1
	 mjlnCzIUoz5Op6U7YMLhuCp6Q3EoOIPRhTFKLS1vyqOuVNL/i5LquP8D5OBgjE02UO
	 3/C7A7/5aHWp0e/bLK8UJ2KJQLhUdjXrIrivs4ztF4fHSig+/qnSdN0b4Mr3oStc2V
	 2MzfYx2t9bGgg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 951B151904;
	Wed,  9 Dec 2026 12:36:33 +0000 (UTC)
From: Suyuan Wang via B4 Relay <devnull+shyckless.gmail.com@kernel.org>
Date: Wed, 09 Dec 2026 12:36:31 +0000
Subject: [PATCH v4 1/5] ASoC: arizona-jack: Finish HPDET and reset state
 when disabling jack detection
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
Message-Id: <20261209-arizona-jack-remove-v4-1-a4873503303d@gmail.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796819791; l=4075;
 i=shyckless@gmail.com; s=default; h=from:subject:message-id;
 bh=M3CF5WxWy9wyo1vKZT++/tqFgsY5GIu1Qn7RVJjiQdA=;
 b=wnxuC7Wh5GtXRPp4gT0mptsaU9NT4Mw4eKQFAuilC0m+9xQAQAUj4ZwtwFjS7Znt55NrCTcj4
 nMoHZGOIucXBIVLGOpxrOSikhSceJacWY1gj15bGMnVBjWOR3O6CZo/
X-Developer-Key: i=shyckless@gmail.com; a=ed25519;
 pk=pMtccVGiWES3bV+7YBFuBclkvq2n2HBHQ5azaBrK2lY=
X-Endpoint-Received: by B4 Relay for shyckless@gmail.com/default with
 auth_id=1498
X-Original-From: Suyuan Wang <shyckless@gmail.com>
Reply-To: shyckless@gmail.com

From: Suyuan Wang <stevewong@hust.edu.cn>

arizona_jack_disable_jack_detect() frees the jack interrupts and cancels
the detection works, but leaves two things behind.

If a headphone measurement is running, arizona_hpdet_irq() would end it:
it clears the HP clamp and drops the runtime PM reference taken by
arizona_identify_headphone(). With the HPDET interrupt freed, neither
happens, so the clamp stays set and the PM reference is leaked.

The detection state is also kept. If jack detection is enabled again,
for example when the card is bound again, last_jackdet still holds the
old jack state, so arizona_jackdet() suppresses the first event as a
duplicate and an inserted jack is not reported. hpdet_done is still set,
so headphone detection is skipped.

Free the HPDET interrupt last, after the other interrupts are freed and
the works are cancelled, so that no new measurement can start. Then wait
for a running measurement and undo its setup, as the jack removal path
in arizona_jackdet() also waits for it. The measurement completes while
the interrupt is masked, so also clear the HPDET status bit, otherwise
it can fire as soon as the interrupt is requested again. Finally reset the
detection state to what arizona_jack_codec_dev_probe() sets up.

Fixes: ffcc84b9e814 ("ASoC: arizona-jack: convert into a helper library for codec drivers")
Cc: stable@vger.kernel.org
Reviewed-by: Hans de Goede <johannes.goede@oss.qualcomm.com>
Co-developed-by: Kaixuan Li <kaixuan.li@ntu.edu.sg>
Signed-off-by: Kaixuan Li <kaixuan.li@ntu.edu.sg>
Signed-off-by: Suyuan Wang <stevewong@hust.edu.cn>
---
Older trees still have hpdet_id_gpio, which a516c1f40ea4 ("ASoC: arizona:
drop unused HPDET accessory ID support") removed. A backport there
should also clear it after the measurement, as arizona_hpdet_irq() does:

	if (info->hpdet_id_gpio)
		gpiod_set_value_cansleep(info->hpdet_id_gpio, 0);
---
 sound/soc/codecs/arizona-jack.c | 28 +++++++++++++++++++++++++++-
 1 file changed, 27 insertions(+), 1 deletion(-)

diff --git a/sound/soc/codecs/arizona-jack.c b/sound/soc/codecs/arizona-jack.c
index 6f2286eb7cbe..e549d2eb2897 100644
--- a/sound/soc/codecs/arizona-jack.c
+++ b/sound/soc/codecs/arizona-jack.c
@@ -1409,13 +1409,32 @@ static int arizona_jack_disable_jack_detect(struct arizona_priv *info)
 
 	arizona_set_irq_wake(arizona, jack_irq_rise, 0);
 	arizona_set_irq_wake(arizona, jack_irq_fall, 0);
-	arizona_free_irq(arizona, ARIZONA_IRQ_HPDET, info);
 	arizona_free_irq(arizona, ARIZONA_IRQ_MICDET, info);
 	arizona_free_irq(arizona, jack_irq_rise, info);
 	arizona_free_irq(arizona, jack_irq_fall, info);
 	cancel_delayed_work_sync(&info->micd_detect_work);
 	cancel_delayed_work_sync(&info->micd_timeout_work);
 
+	/*
+	 * Nothing can start a headphone measurement any more, so the HPDET
+	 * IRQ goes last. A measurement that is still running can't be
+	 * aborted and nothing will finish it now, so wait for it and undo
+	 * its setup here.
+	 */
+	arizona_free_irq(arizona, ARIZONA_IRQ_HPDET, info);
+	if (info->hpdet_active) {
+		arizona_hpdet_wait(info);
+		/* The IRQ is masked, clear the status bit it latched */
+		regmap_write(arizona->regmap, ARIZONA_INTERRUPT_STATUS_3,
+			     ARIZONA_HPDET_EINT1);
+		regmap_update_bits(arizona->regmap, ARIZONA_HEADPHONE_DETECT_1,
+				   ARIZONA_HP_IMPEDANCE_RANGE_MASK |
+				   ARIZONA_HP_POLL, 0);
+		arizona_extcon_hp_clamp(info, false);
+		pm_runtime_put_autosuspend(arizona->dev);
+		info->hpdet_active = false;
+	}
+
 	ret = regmap_update_bits_check(arizona->regmap, ARIZONA_MIC_DETECT_1,
 				       ARIZONA_MICD_ENA, 0,
 				       &change);
@@ -1434,6 +1453,13 @@ static int arizona_jack_disable_jack_detect(struct arizona_priv *info)
 	arizona_clk32k_disable(arizona);
 	info->jack = NULL;
 
+	/* Start from scratch if jack detection is enabled again */
+	info->last_jackdet = ~(ARIZONA_MICD_CLAMP_STS | ARIZONA_JD1_STS);
+	info->detecting = false;
+	info->mic = false;
+	info->jack_flips = 0;
+	info->hpdet_done = false;
+
 	return 0;
 }
 

-- 
2.34.1



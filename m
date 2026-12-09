Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796819945;
	b=RI8vKP2NoCCuWT/GxZZzzEM+STU+L9q7yM4f9ffI40eG1dnqONHfHsYE5qxa4gOCrgX7
	 UQRBah6NUj9DAgai6Sj74sIr23TF4TwqsujtvUNCkTUhLwfs416GK/wk9EfoiYPscAuV8
	 wX7X8SJ9T07PuCWsmG+SUtAeGs8XvctEhdOySRUBT7x045ggsmLP9CfUgnAmng/DmGmDK
	 g0bmOJGi2IEvj2FS+FmvupiHLGiZ18AMgnpCwEOiQgKxWRwh5a/B+G/2wdrYf4cFlIqLL
	 1zjqTMWrKHK57jsefTjuEY4SeS+CtLfj2o2efhywqi/4joLOIZ6/WBNguE8TsmI5b9A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796819945;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=OD8vsihZsd4Gz8nPyjEm4FGHAQvJgWt2vLeT9HpQBfY=;
	b=muGf+9txGIyyPDILAaVtxRBJqTtTPCKVvBn6Rt4nnAP0tWW95cIHGEvzg7C7g5m/AtVF
	 DSv6xC2/Z9jkMy+fPuHvfM6IIX9GBJItGJBhPy3QwS0kgzSRWlvhsgcBSGZYzsF6csywk
	 1DCfQz/5+Dn8rLS4dn/qyJF6p7Z3xOnsa85OR+Yqj8nCyzTGEOIGF+uO+RirQWOgfCAki
	 6xtouNKJjs/JuX0SSBTT1Ff1DwzpItgvEPPs4mL2s2BUyb7fj+AEB9pd8Wa38by2HP6yT
	 ocsCx5FMSOOOlEjy8k+7yIsk9zZBkBGn0EYyw9aRdnNRohzCXvM8cc3gJNs0f4HG7kQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FA9r4CEm;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 333AE606A689;
	Wed,  9 Dec 2026 12:39:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FA9r4CEm
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796819944;
	b=y8/DZhzUx2A9ePFFs4x9f5B6WngJLiQQUzW5xhkS5r1O4hZx7u2T3A06pyqUd2Swmk30
	 ROrrQQ11JwhtMgyMwFgAhnvLJUSa2ZloV9MPSkld62RtvMpxfMWBssx1hQSygKScQ2Yn2
	 xlPtmAQ8HGIvWzLywqCrIwdW5srfPaUSkMX+FHiDpAOe5MXMoIa+wM+shTLrHh4BOsXWJ
	 2/+WT4SnO6lslyoSoeMU3fYe3JQXOxB/1GwSjvurpAgkrmK2CYbwKEybPHLJosfOYCZPY
	 hhuR9PCYDSw2UgCavsuYjEJVa62ycFXTkViBCd/4XvMaiROp9dDcZ6FQOfFr3zssUFQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796819944;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=OD8vsihZsd4Gz8nPyjEm4FGHAQvJgWt2vLeT9HpQBfY=;
	b=GT+HhBSkp11GRiVzZ3dJnizngXC42wh+HX7NkynQbvD9rEPZOwSj1t69xT9OvNdgQdSg
	 XhlVx7k7+21pYKEUPb3GXSslmVsYxe7ioMrWvzJtT1dy315ykVC2OxDNj25aRvzZUmlhP
	 QuGlYW2JENCcnK6/06qazgn5HIJcrNeK5hOUYp2JKm0zMs9EofcCbZYmVgwnYOjksRa9s
	 6RP4BAYTuvLOIE5+F9RVBVIo10HJaKC5SNPkqX8QETpQsH34YA5/70OTzVQwoW/q6GT1j
	 6xabg6FNRS44QW8SKEi9Q8i5dv+2X64eFvgyGmHSAcFITEVXnkB/NHS5MelplzWqE1w==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 43EFE1F00A11;
	Wed,  9 Dec 2026 12:39:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796819944;
	bh=OD8vsihZsd4Gz8nPyjEm4FGHAQvJgWt2vLeT9HpQBfY=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=FA9r4CEm4JPbFudcJDt9ym8lhYagC6DsVVXxaWWVdxNfWk+TZIF2LdgexfKLvLISs
	 faHe6LRc1K2rpd3O3CD55KUq4lR4Gb3nzN2oai+KEcFd3le2bUtZIu6YO+/hRiR4pt
	 gDLBe3xn1SPjNrdUSN4c3QaUs26eFTNQuDLMrYwdEPBY72gMaf4GfmfOZvYUzukGh+
	 i7t10+gGWS8eCsq85O8K7GFFY5n+UufOPvMtFZ1nlMSISxYO+hNAxQoyur56pTobvy
	 P9T0PO/tvi6X87W5aPkXqznkjQSajemizZdXWe5HySOrBtVpPXHeD7ZTjC988D6HWP
	 mSy5J2QQ5Rcfw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id C646A51925;
	Wed,  9 Dec 2026 12:39:02 +0000 (UTC)
From: Suyuan Wang via B4 Relay <devnull+shyckless.gmail.com@kernel.org>
Date: Wed, 09 Dec 2026 12:39:02 +0000
Subject: [PATCH v2 3/5] ASoC: Intel: bytcr_rt5640: Disable jack detection
 on exit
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
Message-Id: <20261209-intel-jack-exit-v2-3-cb56a8ceec71@gmail.com>
References: <20261209-intel-jack-exit-v2-0-cb56a8ceec71@gmail.com>
In-Reply-To: <20261209-intel-jack-exit-v2-0-cb56a8ceec71@gmail.com>
To: lgirdwood@gmail.com, broonie@kernel.org
Cc: liam.r.girdwood@linux.intel.com, yung-chuan.liao@linux.intel.com, 
 hansg@kernel.org, linux-kernel@vger.kernel.org, cezary.rojewski@intel.com, 
 tiwai@suse.com, pierre-louis.bossart@linux.dev, 
 kai.vehmanen@linux.intel.com, linux-sound@vger.kernel.org, 
 oder_chiou@realtek.com, perex@perex.cz, peter.ujfalusi@linux.intel.com
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796819940; l=2392;
 i=shyckless@gmail.com; s=default; h=from:subject:message-id;
 bh=DsRW5tkZ6diRrwXjD7idk+LJtFj52wR2CBdnJw45x6o=;
 b=H0bLVgNZSsPFLLrZ1ZDhlx6fOPy7hcrK/J5BBwSNbtH1fhTTYqOkTHi/YMIY7aSj5HdWAyB+Y
 ozYeM1IZwHrBzsuakdi1PhAOfaNf18+MhvTtBcFRLs+W4kQJQ5AxMUU
X-Developer-Key: i=shyckless@gmail.com; a=ed25519;
 pk=pMtccVGiWES3bV+7YBFuBclkvq2n2HBHQ5azaBrK2lY=
X-Endpoint-Received: by B4 Relay for shyckless@gmail.com/default with
 auth_id=1498
X-Original-From: Suyuan Wang <shyckless@gmail.com>
Reply-To: shyckless@gmail.com

From: Suyuan Wang <stevewong@hust.edu.cn>

When a jack-detect source is configured, byt_rt5640_init() enables jack
detection on the codec with snd_soc_component_set_jack(). The driver
clears the jack again on suspend, but not in its exit callback. The ASoC
core used to call set_jack(NULL) when removing a component, until
commit 7db53c21b1c3 ("ASoC: core: Remove invalid
snd_soc_component_set_jack call"). Since then the machine driver has to
do it.

Without it, the rt5640 keeps its jack interrupt and work running and
reports to priv->jack after the card is unbound, when the snd_jack
behind it has been freed, and after the machine driver is unbound, when
priv->jack and priv->jack_data have been freed.

Clear the jack in the exit callback, under the same condition as in
byt_rt5640_init(), after freeing the jack GPIOs, in the reverse order
of init.

Fixes: 7db53c21b1c3 ("ASoC: core: Remove invalid snd_soc_component_set_jack call")
Cc: stable@vger.kernel.org
Suggested-by: Hans de Goede <hansg@kernel.org>
Acked-by: Cezary Rojewski <cezary.rojewski@intel.com>
Co-developed-by: Kaixuan Li <kaixuan.li@ntu.edu.sg>
Signed-off-by: Kaixuan Li <kaixuan.li@ntu.edu.sg>
Signed-off-by: Suyuan Wang <stevewong@hust.edu.cn>
---
Compile tested on x86_64 (W=1, no new warnings). I don't have hardware
with these codecs.
---
 sound/soc/intel/boards/bytcr_rt5640.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/sound/soc/intel/boards/bytcr_rt5640.c b/sound/soc/intel/boards/bytcr_rt5640.c
index 623d98f382ae..679959bb910b 100644
--- a/sound/soc/intel/boards/bytcr_rt5640.c
+++ b/sound/soc/intel/boards/bytcr_rt5640.c
@@ -1502,6 +1502,7 @@ static int byt_rt5640_init(struct snd_soc_pcm_runtime *runtime)
 
 static void byt_rt5640_exit(struct snd_soc_pcm_runtime *runtime)
 {
+	struct snd_soc_component *component = snd_soc_rtd_to_codec(runtime, 0)->component;
 	struct snd_soc_card *card = runtime->card;
 	struct byt_rt5640_private *priv = snd_soc_card_get_drvdata(card);
 
@@ -1509,6 +1510,9 @@ static void byt_rt5640_exit(struct snd_soc_pcm_runtime *runtime)
 		snd_soc_jack_free_gpios(&priv->jack2, 1, &rt5640_jack2_gpio);
 		snd_soc_jack_free_gpios(&priv->jack, 1, &rt5640_jack_gpio);
 	}
+
+	if (BYT_RT5640_JDSRC(byt_rt5640_quirk))
+		snd_soc_component_set_jack(component, NULL, NULL);
 }
 
 static int byt_rt5640_codec_fixup(struct snd_soc_pcm_runtime *rtd,

-- 
2.34.1



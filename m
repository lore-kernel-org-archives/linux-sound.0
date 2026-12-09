Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796819945;
	b=bEQKmbhS3O0Glgd+VGfCV1IllNqZ+rJApzkjxsvqbneTN2Zv4z2+FPfAWpEaVenHgOrA
	 Lqi65Kvp/SQ6pWb0eahrzxD/QOS7zPWQ1gilAUsk17L6JPRecT6riGy29RIuhI5DX7kLn
	 di3GVhvBvCHJIHpsTcMg7tx8f8QzF+1H2XCUMbV4fUk9/+sPbJwVARtg8UAIJRDJcPbPr
	 zuDLuzArcUJAWOgKbknNyzgUVFvVfuWsM/wK4t61lFL1Bs6XDw0I51+XPYouzKfttRPPh
	 eK+O1pdVrf3+UEzXvpwBgKsKZ325VJ8cSwfeBRjDD5E5YRCY7gHEGmapsN+U2EBIW/Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796819945;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=8Mbtt5SrDEcf5UaJSJdAgPNh9QdpCocj2U8j4mFBndQ=;
	b=Hp1oV/bMDowedJwqvlp7XLUgH6Jte9T9bz4nvo62xs6JylDn/diN0WC0BvO4i8f8g6v3
	 mVuA4D6ykdOQAAjhnBHJqrjljBg4X39zAemPpGJdG1y8vmyBXm4s0eP9mh2AtqqQnSOVW
	 WzODN14ZH1w/r5XX29ErvaoJUIA8p8Ytj1CabzKQyO2MeU6RHv6tZ33VtdQsnSUbgo0IX
	 42WPalvJ9GiTO6WGE3ZpNiESu/eJTglq0G1+LCP7xJSB+RHHeypK46JAFxFQQ+uORqUNW
	 KwPM+NKYghWp6CbHafqHIw9yUVMMECuzzyQgqwqYL5l5pELcN7xMtNjHWyDfGXTcqIQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=o1S2zN51;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 17F3F606A685;
	Wed,  9 Dec 2026 12:39:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=o1S2zN51
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796819944;
	b=aQxCv+c8mRsPQ7wgQprL2S6A83fUHazJOoj8Q+Dw+O+KtX3dRr8M/24p7plH/Zgdtge/
	 0h2a0VfdM1wBduey8lsQ51vGoEsGlYR6028ELEUhVkXFaFFsJo0VM8oycb/bZYXasfNId
	 B0GaPXYfpkhfzkQEwUgDWrWu/ReBoWy9jrVbl/fglxYHuGZEaD55flBKKEbfpfyAmMvii
	 9y+EErQLcl/QH60CvdIpusA6WNB1zcMsXhIyR8qIYtjHGFqq4zzyEGS8P7u7ncF8MFRf2
	 OA9Fn/eA4W7m2IkodiwjRko3jj7eDGghhnRkRWFG3p3GejPMGubxZLxGUxLz23t+EVg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796819944;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=8Mbtt5SrDEcf5UaJSJdAgPNh9QdpCocj2U8j4mFBndQ=;
	b=rxlUnki6auntM8sEd+TE39vLZ/BwnnZ4yYrzlrpE6mvAUnxkXOyl/d1Omb5MxUyBDucQ
	 7iDGUDgamkvEmQubiZdNgjNQv8ho9+TZ69n1Rr8+G2xoM0is4BM7XOsXtVqdjG/9M4tEN
	 wCu3MzQN1X9uvspdqnuCL2dn4t5NsZQfIiTcUAkVgWbRXL/nZwgJEsQav1DycyczX6cmW
	 la5IhEbT1P2USM/G7hRz8Je3/BUT1xT9PDOoFwVGKFNEoBzqYQ9xkA3udO7TXSCDaMsZ+
	 J+N7S+5JhG4aKaj9PpmPrjPgUm35SLGqlxfNh99Do1mQS1QcW8Rv7tq41K/hEvg4Qng==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 6E9A01F00A12;
	Wed,  9 Dec 2026 12:39:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796819944;
	bh=8Mbtt5SrDEcf5UaJSJdAgPNh9QdpCocj2U8j4mFBndQ=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=o1S2zN513kpUWvFLwFpJjLsG3i4+3kx5nVggBty0rncqtkxdWr3wIhleuZIpciHvU
	 qpmdHYeNlVg8UL2NzfQnDmTsv85x52izr9S1ZcrNgMiWdl1HICh7WJykvhCMTLV4T8
	 pSjnyLZ5MDaHjnnjR1t7hbNnTVhYaokchH1TPUEDBvLt2m6TlDQi7tHukGxE/nNlAM
	 C14VzeOHCfD5ywXN//cG98Iwb3Hmv29jT5ZNcMM+X906dWDYd+dOP0yXvYdDl7AVK2
	 4xTRIZtRbPqlpBqWzNP+kUfQqe97lHH2eWpFQ514sYX9eDWnjj0cIx9tTbxmKrlVo6
	 967QUllNoPGfA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id EFDFD51929;
	Wed,  9 Dec 2026 12:39:02 +0000 (UTC)
From: Suyuan Wang via B4 Relay <devnull+shyckless.gmail.com@kernel.org>
Date: Wed, 09 Dec 2026 12:39:03 +0000
Subject: [PATCH v2 4/5] ASoC: rt5651: Don't disable the IRQ twice when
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
Message-Id: <20261209-intel-jack-exit-v2-4-cb56a8ceec71@gmail.com>
References: <20261209-intel-jack-exit-v2-0-cb56a8ceec71@gmail.com>
In-Reply-To: <20261209-intel-jack-exit-v2-0-cb56a8ceec71@gmail.com>
To: lgirdwood@gmail.com, broonie@kernel.org
Cc: liam.r.girdwood@linux.intel.com, yung-chuan.liao@linux.intel.com, 
 hansg@kernel.org, linux-kernel@vger.kernel.org, cezary.rojewski@intel.com, 
 tiwai@suse.com, pierre-louis.bossart@linux.dev, 
 kai.vehmanen@linux.intel.com, linux-sound@vger.kernel.org, 
 oder_chiou@realtek.com, perex@perex.cz, peter.ujfalusi@linux.intel.com
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796819940; l=1802;
 i=shyckless@gmail.com; s=default; h=from:subject:message-id;
 bh=irrijEh4SIY8Ac6OgSKJYxjFTzao8ChRu9LdSKal4H0=;
 b=vmPkiOTMBFKD9v/+0dBjL5jGfDB/feeZhi5x5wQXWBBe4qFlcyG0XdvHPloAjFGJq88DaX1QA
 EXiBYOP/RWKCkKtceTTThi6X9N0A4GA+uXXFnKeHLCV5Ry47Isp78qx
X-Developer-Key: i=shyckless@gmail.com; a=ed25519;
 pk=pMtccVGiWES3bV+7YBFuBclkvq2n2HBHQ5azaBrK2lY=
X-Endpoint-Received: by B4 Relay for shyckless@gmail.com/default with
 auth_id=1498
X-Original-From: Suyuan Wang <shyckless@gmail.com>
Reply-To: shyckless@gmail.com

From: Suyuan Wang <stevewong@hust.edu.cn>

The rt5651 IRQ is requested with IRQF_NO_AUTOEN and is enabled only by
rt5651_enable_jack_detect(), once a jack-detect source has been set up.
rt5651_disable_jack_detect() calls disable_irq() unconditionally, so a
set_jack(NULL) while jack detection is already off leaves the IRQ with
an extra disable depth. The next enable_irq() then doesn't enable it and
jack detection stays dead until the driver is reloaded.

This happens with bytcr_rt5651 when the card is unbound after a system
suspend, before the deferred resume work has re-enabled jack detection:
the suspend_pre callback has already called set_jack(NULL), and the
exit callback added by the next patch calls it again.

rt5651->hp_jack is only set when the IRQ gets enabled, so return early
if it is NULL, like rt5640 and es8316 do.

Sashiko pointed this out while reviewing the bytcr_rt5651 patch.

Fixes: 34c906ddacd2 ("ASoC: rt5651: Allow disabling jack-detect by calling set_jack(NULL)")
Cc: stable@vger.kernel.org
Co-developed-by: Kaixuan Li <kaixuan.li@ntu.edu.sg>
Signed-off-by: Kaixuan Li <kaixuan.li@ntu.edu.sg>
Signed-off-by: Suyuan Wang <stevewong@hust.edu.cn>
---
Compile tested on x86_64 (W=1, no new warnings). I don't have hardware
with these codecs.
---
 sound/soc/codecs/rt5651.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/sound/soc/codecs/rt5651.c b/sound/soc/codecs/rt5651.c
index 1115a1b14d1d..9983d81806cb 100644
--- a/sound/soc/codecs/rt5651.c
+++ b/sound/soc/codecs/rt5651.c
@@ -1971,6 +1971,9 @@ static void rt5651_disable_jack_detect(struct snd_soc_component *component)
 {
 	struct rt5651_priv *rt5651 = snd_soc_component_get_drvdata(component);
 
+	if (!rt5651->hp_jack)
+		return;
+
 	disable_irq(rt5651->irq);
 	rt5651_cancel_work(rt5651);
 

-- 
2.34.1



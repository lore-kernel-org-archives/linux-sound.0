Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=210.118.77.11
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797959241;
	b=hX0rkBvsKUaSgR1+za5rnWcr+L0GNE26mRaPCZ7GebtO0ILmePb0o21AapwqblvO0ckH
	 EVF4NnagcI+otqKdLwDEyFgycyDGD0UKS0kFbLXlWJjMQzhD409zz9R/XEdVTnxmgta8A
	 DllokBTwOlneuFhTjqflSNoOFCyEugh6U8thtJOY88N4gc7CefQLe1o1O9TU/msAG/ZsD
	 d0z6mEvt1yWZBrC00BCS663eQq2sAJAmGslqNaK5MTrmX3xE1lCKUZzVmkWWV9Jdvc/Mv
	 Kc2lF0Z0MUxro1oe6f8uZXpmakE17UcHCfKCeMqBGtbDAwQlhEi0eGMeouHMOhCeHXg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797959241;
	h=DMARC-Filter:Received:DKIM-Filter:DKIM-Signature:Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:MIME-Version:
	 Content-Transfer-Encoding:X-CMS-MailID:X-Msg-Generator:Content-Type:
	 X-RootMTR:X-EPHeader:X-CMS-RootMailID:References;
	bh=JRCQXEe8QWG0Re4j0kP5ws7Z5mnle6rBtFarJRwDEfs=;
	b=Ul5YXS1m9kLMNZA9DJnHOJcGhyALvDywPAdX+Pfhke88XWIbNqQwxDSQdEmHY0EvsDTE
	 gW+UXyq+7rFu4jc9uTOLG+CYJWZ7ws+ruL1Ee00cYk3uLI67snZ586lCmLNkGynk+dTUm
	 dROK4qaheFRl04r6UTYcPt2MOunVHgrUb+Z40GaLvJ+l1TMd8oEm/mXgH0YOMYgtMsr24
	 OzpAe8UTXHUFaUlWX46usqYzonKrFcJZy4hUDL8q8uXjggNxpDA0+fQkvVz5mR7cxOr6y
	 Kfart27HEg3hEWAtfrXfAmt4557UEiS1H+q11olF1j3HKB+9SzBcKCIndKkwKEU943A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=samsung.com;
	spf=pass smtp.mailfrom=samsung.com;
	dkim=pass header.d=samsung.com header.i=@samsung.com header.a=rsa-sha256 header.s=mail20170921 header.b="ubxqg/Th";
	arc=none smtp.remote-ip=210.118.77.11
Received: from mailout1.w1.samsung.com (mailout1.w1.samsung.com [210.118.77.11])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 176A9606A31A
	for <linux-sound@vger.kernel.org>; Tue, 22 Dec 2026 17:07:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 176A9606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=samsung.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=samsung.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=samsung.com header.i=@samsung.com header.a=rsa-sha256 header.s=mail20170921 header.b=ubxqg/Th
Received: from eucas1p1.samsung.com (unknown [182.198.249.206])
	by mailout1.w1.samsung.com (KnoxPortal) with ESMTP id 20261222170718euoutp017bebbb16f0f7e83ca92c51fcc54c570f~zombEVd-o1408114081euoutp01D
	for <linux-sound@vger.kernel.org>; Tue, 22 Dec 2026 17:07:18 +0000 (GMT)
DKIM-Filter: OpenDKIM Filter v2.11.0 mailout1.w1.samsung.com 20261222170718euoutp017bebbb16f0f7e83ca92c51fcc54c570f~zombEVd-o1408114081euoutp01D
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=samsung.com;
	s=mail20170921; t=1797959238;
	bh=JRCQXEe8QWG0Re4j0kP5ws7Z5mnle6rBtFarJRwDEfs=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=ubxqg/Th223CAaBzYqhxL71Bc/VazRACWDpinGyAkbBHdR1R/PxWBuuhUEwC9z1IU
	 t+TU17KGZ4d0O+7DkZqWAgpkRnftzXASjjxbE6dkaLHUQqSaN13U/lOLoOrsv46jEg
	 ofdFf2OQhK3XQKuAZ52cU7jdxILLrJFGA9qqWUFw=
Received: from eusmtip2.samsung.com (unknown [203.254.199.222]) by
	eucas1p2.samsung.com (KnoxPortal) with ESMTPA id
	20261222170718eucas1p28ad7cd180ddfdf890ba297be3df76ee7~zomao7vX32831928319eucas1p2P;
	Tue, 22 Dec 2026 17:07:18 +0000 (GMT)
Received: from AMDC4653.digital.local (unknown [106.120.51.32]) by
	eusmtip2.samsung.com (KnoxPortal) with ESMTPA id
	20261222170717eusmtip2ffb423b895a868b64d4c33350481510f~zomZ8uneI0249202492eusmtip2h;
	Tue, 22 Dec 2026 17:07:17 +0000 (GMT)
From: Marek Szyprowski <m.szyprowski@samsung.com>
To: linux-sound@vger.kernel.org, linux-arm-msm@vger.kernel.org,
	linux-gpio@vger.kernel.org
Cc: Marek Szyprowski <m.szyprowski@samsung.com>, Srinivas Kandagatla
	<srini@kernel.org>, Vinod Koul <vkoul@kernel.org>, Bard Liao
	<yung-chuan.liao@linux.intel.com>, Pierre-Louis Bossart
	<pierre-louis.bossart@linux.dev>, Liam Girdwood <lgirdwood@gmail.com>, Mark
	Brown <broonie@kernel.org>, Jaroslav Kysela <perex@perex.cz>, Takashi Iwai
	<tiwai@suse.com>, Bartosz Golaszewski <brgl@kernel.org>, Bjorn Andersson
	<andersson@kernel.org>, Linus Walleij <linusw@kernel.org>
Subject: [PATCH v1 1/4] soundwire: qcom: Honour the irq trigger type from DT
Date: Tue, 22 Dec 2026 18:07:07 +0100
Message-ID: <e3b383f2364363a710ef5e971f3749c4e4f14c05.1797612032.git.m.szyprowski@samsung.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <cover.1797612032.git.m.szyprowski@samsung.com>
X-Mailing-List: linux-sound@vger.kernel.org
List-Id: <linux-sound.vger.kernel.org>
List-Post: <mailto:linux-sound@vger.kernel.org>
List-Help: <mailto:linux-sound+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sound+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sound+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sound+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CMS-MailID: 20261222170718eucas1p28ad7cd180ddfdf890ba297be3df76ee7
X-Msg-Generator: CA
Content-Type: text/plain; charset="utf-8"
X-RootMTR: 20261222170718eucas1p28ad7cd180ddfdf890ba297be3df76ee7
X-EPHeader: CA
X-CMS-RootMailID: 20261222170718eucas1p28ad7cd180ddfdf890ba297be3df76ee7
References: <cover.1797612032.git.m.szyprowski@samsung.com>
	<CGME20261222170718eucas1p28ad7cd180ddfdf890ba297be3df76ee7@eucas1p2.samsung.com>

The controller irq is requested with IRQF_TRIGGER_RISING, while all the
DTs and the binding describe it as a level high interrupt. Requesting the
irq with a trigger type changes it for good and freeing the irq does not
restore the original one.

When the driver is bound again, of_irq_get() compares the type from DT
with the changed one, fails with "irq: type mismatch, failed to map
hwirq" and returns 0, so the probe ends with:

  qcom-soundwire a610000.soundwire: error -EINVAL: request_irq(0) ...
  qcom-soundwire a610000.soundwire: Failed to request soundwire irq
  qcom-soundwire a610000.soundwire: probe with driver qcom-soundwire failed with error -22

This happens e.g. when the audio DSP is restarted and the controller is
probed again.

Do not force a trigger type, so the one from DT is used.

Fixes: 02efb49aa805 ("soundwire: qcom: add support for SoundWire controller")
Signed-off-by: Marek Szyprowski <m.szyprowski@samsung.com>
---
 drivers/soundwire/qcom.c | 1 -
 1 file changed, 1 deletion(-)

diff --git a/drivers/soundwire/qcom.c b/drivers/soundwire/qcom.c
index e882052201cc..0b2c2461f4d3 100644
--- a/drivers/soundwire/qcom.c
+++ b/drivers/soundwire/qcom.c
@@ -2044,7 +2044,6 @@ static int qcom_swrm_probe(struct platform_device *pdev)
 
 	ret = devm_request_threaded_irq(dev, ctrl->irq, NULL,
 					qcom_swrm_irq_handler,
-					IRQF_TRIGGER_RISING |
 					IRQF_ONESHOT,
 					"soundwire", ctrl);
 	if (ret) {
-- 
2.43.0


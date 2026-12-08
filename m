Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796768755;
	b=jrfnG15ztElKGoKCUkDWGxffUfR/jEr9JgEcalR3kUB30dekTOhSB7A2I0MnZ5UuFm89
	 mH27I3OfjCESE7pfiCABcWAxZYdjxWgHnOYuoumsuX5A3Eny5ROouI/WJmOGQrVtCdEaW
	 XuZVJpYczj/zYLQedt2t0p0usembSK908BZImjr1MwiJmHiv/qk1WP0C8FdmfSH0ZxWKH
	 spbrc25tTgroPwmPzICpQ7S/jK+3owJVJb8y6m6eVGc3ihm0yoaTR6mzJJK9vZ/TY0gRC
	 OtRLcCcLN55SGwQVX45sIb8dXZHq4socjsZJJcr0ZyzcmOhz6S8QvtLgDngKOjESyaQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796768755;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=87S3ff2eBKwTg/mmFhXw/bkeeOB3GG28PIf42H0l3KI=;
	b=GjwhUTX3zAVHuGRfppJTKV7UHyC2X/zzoYmoZ514N69vqCu6WXRJZA1w+l5lmzt4TA72
	 EopPsAkN5N6kiZojDTIf9pe0f1FEXdASDzXPGPOoaV5LcQeO/ze9fm1Wv4oDAvtnCEOC3
	 NIj8ZMkEasmPLl/bZyG4ylgfwi/EVr4blXr6caTEmq1VTEEcE529yzJAQy3mMgt7xT/IF
	 3VW0hRDTqq2e9EaiJ4uS+Kkp6Qua5Y3fkkm8nxahnC/ct30+JrKIHurzDhrclAsEHtwO2
	 Fv89wSmfnKB60soYxD1dCnyVJAVR+GHFjwmFA2zkkQnh6Ia9W9tioW7iCgXSxBJSuXw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=sung-woo.kim;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=209.85.222.171
Received: from mail-qk1-f171.google.com (mail-qk1-f171.google.com [209.85.222.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9C7AD606A31D
	for <linux-sound@vger.kernel.org>; Tue,  8 Dec 2026 22:25:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9C7AD606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=sung-woo.kim
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-qk1-f171.google.com with SMTP id af79cd13be357-94958650b09so31554685a.1
        for <linux-sound@vger.kernel.org>; Tue, 08 Dec 2026 14:25:54 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796768753; x=1797373553;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=87S3ff2eBKwTg/mmFhXw/bkeeOB3GG28PIf42H0l3KI=;
        b=1NJLGJhF5vSaWSwXqUEIV56nvhakR7SuyCq9t5WTgA2ksTBDIz+aiZ1dkCwUbDK9F5
         CMnY7j0R4TkNPsm/kp5mI0PNndiWf/e+39KQp/j4RbriwD417T5ow4Rp8P4rCCJd2dqI
         jnvQHmEqI4sorR18V506odcmRqN1WyO0WC5SHqGZ1TV5E3ZJ5/4VWTWyShMzllJJULpn
         JLsI1dxLFJeRTEqMDzuSSXep3qwCAJFUvwEWuHIELI4p4d4iXEzg+aMhWLLqWUIxDQyV
         BEesDTddUELFd2l31XAqlyebR8Ei/314TThlpOKPHHziJYHT0MVgpTcqHBhS/8QWMcYj
         gA1w==
X-Forwarded-Encrypted: i=1; AL+hErH/2bP7Qi4GIioVvA0s7a/Xjd4M0haLUBSvrXz1deomKpfusCDI7FjNLGqHpgGIvkKNeY1GhbnwDninPw==@vger.kernel.org
X-Gm-Message-State: APuU4Z/oR+dOlxfJGAPNWyps/gYTJaa7IJx2+J4eHb1BiDG+Nmxdg5Uc
	iZ+0Q/IISxHgJb5xTFN9XDvtaFYkKQWplVgb3nSjXlo//xeDJtxwryta/phw1mzV
X-Gm-Gg: AZFdTZc8rymmI8WyMkKfq3A764jcqWS38aJlJ6TUO3FlRXOBDiy+ldTo9D8qjqfgnxD
	5p73Plz+MtviukmN4TH0eHfNe2eryxxqspvFxJla7Yb4BhZVw6bfP/E6eu1XpfaxGSkF/KTfIdx
	vaABifyikRvxtwLUbANRiASnft8NouVxoG4Zebe9vD4giMPmuEP+i0my9fJYDiZKfYYzMl1gTQN
	gdhwjthUQd1JYv5EAzG4E+1CR4WDOr0rxBQ2Le1Y4hxQVl04TDsMUqK93JdDEtXJnC+91gKV5NH
	Sq5dzYyUEBVAtKurVqnZgChKq0uH5Ygnnq15eU8G4laPDcEq37oVd0M485Xgm52OA5j0v+QcNzm
	pt3cFprxP7ikkPx1IN0kX5fs698X2EyVUYG83tgoBfZT2z2k4ORvr7ezBFVfs30iaHLCv3dizKZ
	WxgCt9ki1sGzRh56mJyvBaMdmX0wNGcAQHauBTFXSGTvSk6kvsZAnGpyBOQtgSLiqUs5OBl16vv
	EbLxuNSAm48O0Pl2kPN/WZyngmc87RvweDXIBQ5iEkbzo0Cvx5j0yxPWeN8hhP8Nnzdj3/jpPNL
	MJXBVbJQbv2jfS3stqVMdU5GsHI2PlhV55PDKnAkghLEjB/n3aOF+D6BPsItU2bZvdv9vg==
X-Received: by 2002:a05:620a:2b93:b0:949:c86f:886d with SMTP id af79cd13be357-94ac2ea78b1mr173892985a.12.1796768753379;
        Tue, 08 Dec 2026 14:25:53 -0800 (PST)
Received: from tofu.taila6b446.ts.net ([128.210.0.165])
        by smtp.googlemail.com with ESMTPSA id af79cd13be357-94ac451f62asm28785985a.42.2026.12.08.14.25.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 14:25:52 -0800 (PST)
From: Sungwoo Kim <iam@sung-woo.kim>
To: Cezary Rojewski <cezary.rojewski@intel.com>,
	Liam Girdwood <liam.r.girdwood@linux.intel.com>,
	Peter Ujfalusi <peter.ujfalusi@linux.intel.com>,
	Bard Liao <yung-chuan.liao@linux.intel.com>,
	Kai Vehmanen <kai.vehmanen@linux.intel.com>,
	Pierre-Louis Bossart <pierre-louis.bossart@linux.dev>,
	Mark Brown <broonie@kernel.org>,
	Jaroslav Kysela <perex@perex.cz>,
	Takashi Iwai <tiwai@suse.com>,
	Mauro Carvalho Chehab <mchehab@kernel.org>,
	Hans de Goede <hansg@kernel.org>
Cc: Dave Tian <daveti@purdue.edu>,
	Sungwoo Kim <iam@sung-woo.kim>,
	linux-sound@vger.kernel.org
Subject: [PATCH] ASoC: Intel: sof_es8336: Fix missing GPIO mapping terminator
Date: Tue,  8 Dec 2026 17:25:17 -0500
Message-ID: <20261208222517.2989727-2-iam@sung-woo.kim>
X-Mailer: git-send-email 2.47.3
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

The acpi_speakers_enable_gpio1[] array lacks a terminating empty
entry, which can result in an out-of-bounds read when traversing
the array.

Add the missing terminating entry.

Fixes: 6e1ff1459e00 ("ASoC: Intel: sof_es8336: support a separate gpio to control headphone")
Signed-off-by: Sungwoo Kim <iam@sung-woo.kim>
---
 sound/soc/intel/boards/sof_es8336.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/sound/soc/intel/boards/sof_es8336.c b/sound/soc/intel/boards/sof_es8336.c
index d86e4aa940ec..a20f3a4b7596 100644
--- a/sound/soc/intel/boards/sof_es8336.c
+++ b/sound/soc/intel/boards/sof_es8336.c
@@ -82,6 +82,7 @@ static const struct acpi_gpio_mapping acpi_speakers_enable_gpio0[] = {
 
 static const struct acpi_gpio_mapping acpi_speakers_enable_gpio1[] = {
 	{ "speakers-enable-gpios", &enable_gpio1, 1, ACPI_GPIO_QUIRK_ONLY_GPIOIO },
+	{ }
 };
 
 static const struct acpi_gpio_mapping acpi_enable_both_gpios[] = {
-- 
2.47.3


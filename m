Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796643847;
	b=mTEo6tqo99tFQUjXsj5YCIkkFrKtw+/B1Ov9oUU3mR4I7+OlpZJWFOPNhg1bZa0iYTsR
	 b/APaS1lE9GMLJ01ZYZv8D3+g9E7qy1vw8tZW85M/sxxlHeI8GWajEOmGO3c4F3OKldwc
	 qwG0+KOTulfE6pbDCxXqSjaO2uzOhwD8eN3zA3eePcpwWq/yMxqNfIbep+XaySmhvnl9O
	 TEeBYUQ37hHL3D6JCbfOONYZyZG9U/ZqdpvFJwKnyM84h5qbnlb/G3CmD7xSGwdTJcqr0
	 ece7voVtlC1vpYmxkiYA63P0tgJSI3VXAeRZBL3Nr9C1ykYl1rqTsNpZEHsyq5o40Rg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796643847;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Ootd4KUNxyWjv1tNvi+7NDa9PFhLMUgbwroaVATxNdg=;
	b=knN9ecjYrJV+naBbH6898mAuMgMT+Amv+dVGTmXmlvNi2D6cKGhgTeTHVwP0QPID5Wy/
	 JXr+rHdth7TY/ikECepBICL1LYV85B7ipXAiYPo/a8uyHi3PyQLOMcSkhTojZi1bPU0ZZ
	 8BpcrlM5BSVzV9R5qHNVwyVj3IxpdcS3fmJdrgTMrnvlleZBg6gKNQ57zm5Maf2P2QMb0
	 nZZaEhPRltwf4OWvfG7p3pnpdPYefSU9GjNjO4QB0A997nOwIri6itBNQgppl8EWyeeNi
	 0aUsXj1v5i1onK7p/CsvfK1C/G2ZjQaYxDja49r8OGBmHS4mfA8nAkTwPad8Cu0/0Kg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=V6GSweAr;
	arc=none smtp.remote-ip=209.85.214.171
Received: from mail-pl1-f171.google.com (mail-pl1-f171.google.com [209.85.214.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C75BB606A333
	for <linux-sound@vger.kernel.org>; Mon,  7 Dec 2026 11:44:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C75BB606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=V6GSweAr
Received: by mail-pl1-f171.google.com with SMTP id d9443c01a7336-2f04b676219so20209675ad.0
        for <linux-sound@vger.kernel.org>; Mon, 07 Dec 2026 03:44:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796643846; x=1797248646; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Ootd4KUNxyWjv1tNvi+7NDa9PFhLMUgbwroaVATxNdg=;
        b=V6GSweArlrj2O2oIzuBhGkJVnWxYGv2oBH8KiVdgfkWI5wbJC7vIs+fckTvT8y4XDV
         09AhU9IrlKCaPh9XpMEwGqO709c2h+4AMqr/aj8EgUryygvY/jdu573xUlRscfaP5ZFP
         rqzZw8YRwYuYGl2L40JtGgRDqUBNdUcCWhA9UjQDYpwqpRt+O1foKTEXTUewKnbZsS3a
         uSpUK+nWvcRXV6ZsBZx3mzcQFV1zgibZATNoCpW/cXNUjfwnGKzPp5C/7XwBKsYC5HBr
         9/4OzPpeurwD2+SbpGWYFlEXFxVPpnuhIfBgXskGetPT3ViAMZKOJhTay2p8HftTkbjV
         EN8A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796643846; x=1797248646;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Ootd4KUNxyWjv1tNvi+7NDa9PFhLMUgbwroaVATxNdg=;
        b=iZfwhlAXF9zQISBN574pcBk2yDOMb0IfHOZKqdU1OXQ3oztnCmMXlresDmS8/6eINY
         hrDEv9WLNPj06Doqykv6WNEPk8NOGTe/I8HPxgHmPpwx7F30hDsWnQzBl9qy/nH4dJ9O
         nP7F+Hcy/YAqK6cesUehuTNfqJAZJCfZ47sRksmYzfW35LQ8f78uISh/zm7YL6OneiLK
         knfWZBn3za184ZIh9XtdsO0TczR9+vnEX+9+UzdJKWbKXhXGQm394j+LB+xtU5R7NVG4
         DZn6GbHS2RyaFfln20FbPOYtdaug3Imakl+66tdB+wKaQ7X/sATi98R8yK5ZoRmrxtD6
         +zBg==
X-Forwarded-Encrypted: i=1; AL+hErHLJqCK4eFbudEjXlp2LJXfAi7Pc9Lz1ofTejtAoc8wfW0NDqlbnkvI/Q6/W0xfwSeKm5Lhn5VBwfgjVQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uGAOZz49EmVCfjSca0aeosQPiR6E24Zw7IxlnkqYZbGmmiMzIqw
	TTyB6kGmhByIP/yxlgZjVCVfiZgof0RnOuZwCezymGBrUjhI5AVGTSUO
X-Gm-Gg: AZFdTZe8Yot2oWfTr5a4Q6l5oJ0V1k3mvr3ToAkhD0dPkcyipzvRerfP0PVnujWV3T9
	/mN/1rn4rXxec2xOIrHyX1d5+UmNYNGYosgxiERd42njelEVHJ7AxMh4fRPJPHUk9cnLG0DEsna
	kOgluD4VSegMzThmMs29LTrf1k7OieSKMSGjFLGrzvL+48zSmwNI1h7MHe6gb1hr7gDZR5KWbwJ
	xUEs7MTHvTXCE/E/9oncjIDULGxTpVN3gNpMeH4azMIHfWPGFkU4zNV7mFzYFkmV0gYnQbNrf4k
	NEVJG3T6pg4H9lUdny7L+pjOxTT7/ue1WEyqTaBflUguM1cocN4dLB9SiRzYjwauXSPFdq9SXbv
	SvqyM05zvyYrVokuwjF0DQnRco/5IdDFSTbDoi9NJXo/wSQt+KnbgCTuvtpMgVjgKn6ywn1nnuN
	I48XB+N/NRHpJ9UH2sOFgBIga1GD/6kLrqQZshet37nxGjO00RxovgY7UtEl0Coamhqqeh/bxhD
	LTl7PhCW4L48rGWjMr8XpIUkr3l0Wb4GlCKKW8coUeR7N3TibAgick6criBhZwJ+I5dg7yd0Yfp
	Ae4vnI4yGPNF6VOyCH90D0MAR/xDLhWCVShhLGx5U507k8lErulAGKu0NUsiDrMJ+S0jdgLcomw
	dED8N5kSkzuQUqxwSxw+516d9eDpkCPOgLoT2NUZoSzl3Tw==
X-Received: by 2002:a17:903:b86:b0:2ef:f312:b842 with SMTP id d9443c01a7336-2f1ba1c0f76mr100875495ad.46.1796643846019;
        Mon, 07 Dec 2026 03:44:06 -0800 (PST)
Received: from phuc-desktop.. ([183.91.15.56])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f1b784da61sm48522865ad.1.2026.12.07.03.44.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 03:44:05 -0800 (PST)
From: phucduc.bui@gmail.com
To: Mark Brown <broonie@kernel.org>,
	Shengjiu Wang <shengjiu.wang@nxp.com>,
	Xiubo Li <Xiubo.Lee@gmail.com>
Cc: Liam Girdwood <lgirdwood@gmail.com>,
	Jaroslav Kysela <perex@perex.cz>,
	Takashi Iwai <tiwai@suse.com>,
	Shengjiu Wang <shengjiu.wang@gmail.com>,
	Fabio Estevam <festevam@gmail.com>,
	Nicolin Chen <nicoleotsuka@gmail.com>,
	linux-sound@vger.kernel.org,
	linuxppc-dev@lists.ozlabs.org,
	bui duc phuc <phucduc.bui@gmail.com>
Subject: [PATCH 0/2] ASoC: fsl_mqs: Improve resource management and error handling
Date: Mon,  7 Dec 2026 18:43:51 +0700
Message-ID: <20261207114353.491662-1-phucduc.bui@gmail.com>
X-Mailer: git-send-email 2.43.0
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

From: bui duc phuc <phucduc.bui@gmail.com>

Hi all,

Use dev_err_probe() for clock errors and devm_pm_runtime_enable()
to simplify error handling and runtime PM cleanup in the
MQS driver.

Compile-tested only.

Best regards,
Phuc

bui duc phuc (2):
  ASoC: fsl_mqs: Use dev_err_probe() for clock errors
  ASoC: fsl_mqs: Use devm_pm_runtime_enable()

 sound/soc/fsl/fsl_mqs.c | 37 ++++++++++---------------------------
 1 file changed, 10 insertions(+), 27 deletions(-)

-- 
2.43.0


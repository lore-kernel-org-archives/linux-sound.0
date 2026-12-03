Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796287912;
	b=dxUcpk+/ByKmY3i042N4ABYA46fxdscOQfX98f84370x6xAGWlQzIErvL2Tcp4NscFJU
	 courJ/DFDN2QDMU1i40HYpesFuCkoXI2oYahMUR+zYPjCE++I1hLGah1jYYShYGNlGdW/
	 uFWFGQ04JN0seEm+xlo2jR1eMXcjJXEPZCk8/1QqCwyuk7AJJVnIJu/l4TEeEWWr39Lum
	 0yGTHyoDXNbeZhtLvRKv40ajjpmKodia23biS/R5S8DQ+HwyLHlrUJE3eN8mGDArLYLQo
	 kTpKXmomJ0OMmtNQJ0OSltegHJ6L4LGnvlkygKQihjSfKnDlplnFdkzqxOuJdut4qJw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796287912;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer;
	bh=eH9fEIIWFfSNtv3D41dIGLGngG/JNJPelZO5HeTwr10=;
	b=30C4oWvT1mLnKFq8Bmo3TU0EBqAnmOlgShSOwvztYDAdV/sOnFGC68ST5LaOfaWKRPYX
	 E0u5i6Tta06xpPfGYLMAgHlaIYJMAG0+hS0wiYvmrn5LUEs4DU6NQFdvXzD9h55LNQ3wN
	 HAFakG75sp8my/FKjyGyDFXDJNufdZ56vzGmv3j/cl1b7Dfzyg7pdPKPnklkwWL+4Q5X+
	 kC7k6PV7nV54QOtiAq3JNRnxNG0BrGGsk0uekV5AX2KCMJuvoh+rp8H5FCCYZgkvWkq7F
	 8NTGIij6U1kftugvh97xlucqvB66qESMrW6QdveokhKMeCLmirekzd/tXh/G5YSnFmg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amarulasolutions.com;
	spf=pass smtp.mailfrom=amarulasolutions.com;
	dkim=pass header.d=amarulasolutions.com header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google header.b=QG+xSOpA;
	arc=none smtp.remote-ip=209.85.128.42
Received: from mail-wm1-f42.google.com (mail-wm1-f42.google.com [209.85.128.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 421B1606A32F
	for <linux-sound@vger.kernel.org>; Thu,  3 Dec 2026 08:51:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 421B1606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=amarulasolutions.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amarulasolutions.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=amarulasolutions.com header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google header.b=QG+xSOpA
Received: by mail-wm1-f42.google.com with SMTP id 5b1f17b1804b1-4a1fbd52ab6so98664825e9.0
        for <linux-sound@vger.kernel.org>; Thu, 03 Dec 2026 00:51:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=amarulasolutions.com; s=google; t=1796287910; x=1796892710; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=eH9fEIIWFfSNtv3D41dIGLGngG/JNJPelZO5HeTwr10=;
        b=QG+xSOpA96zTFL0T1oCJxkq3sqH29I6qbyykevuLNfI+gxpojtE+cMdMlG6tHTYHaZ
         LwE6dB1wu5YvicSZ03eN7za4ZBe/nYqj3vpw4ncLK3+M69Crx9p1P741FjflvQaRGtTu
         IJ6SHNd71gomiOt1hI23atCOOEi4TCleTKPBE=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796287910; x=1796892710;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=eH9fEIIWFfSNtv3D41dIGLGngG/JNJPelZO5HeTwr10=;
        b=WDLrIuIQ3llTI1XoXaFsb4lZ6LyBf8aGZ89YhY9YF1QwQR5cQIpC5+HY0ssxtlQEev
         kniJqXqjNJR0obsOo3WJk5mxcj2G87E8oDyB1i28oKHDFizRApwiveG9SMl0hVJPhuK8
         E+xcoqgGdjK1Dh0DNFbIjC+Rsf2ah0dw8fSwCUOnE1gMI0C6SMMxf0FW8ZWSlBtDZuHb
         NDbwy0fDq6ANtfOYEWXkwX3z8P15V0b1gpYnxTL6NEAeDP0sbRberLcpLcd14s0iJMXj
         qQWzrxeBgA55Ef+IEJjoHsTR8K/5W/emoE7UG7PjQZEO+Rbhi/i2D1Jv03lssvRUDOIC
         uMyQ==
X-Forwarded-Encrypted: i=1; AL+hErE4jynvJeOnOmbuipnx4zxmbJbj1lvjGssgX0QTq/gLMu/Jxf2i81OkGT+0mxtV05L+oEIlvqDAcKblxQ==@vger.kernel.org
X-Gm-Message-State: APuU4Z858LogaoVskI1EliLNwELBhfp63g0HmWa7hmbHPGp5gB7BKrn3
	H9xAB0bE4iETlrZw8gXCTRAxb8Gjg2iSSuHvOE7U4OIcDp7ov8IX2DM5zA9/HFBA5QY=
X-Gm-Gg: AZFdTZcWP9NZtsAwUZ8e2ja5nBq7S1IXLTRhUBidG+YqacPUjbcQ1b9R70b9a6ZPNb4
	3/0/phzqhxMlTL9cwAZw9GumsetgF90e/lw1QanLVCDN+UwtQyVfZ0Q8LF4UL7njriFQXRoom/f
	qzwpudT4ySeqfrjc4OSdCIElcZoH7ZZklIjTXsZYIM+GeZUtX0+e/61v9E8r9cxu1nW7fHl9FaS
	SslYY7q2llqW9JVEQz/aqzWR3giqZiYHJv4Q0Ss58pmLJzEWijp7QlZ6m9Cr+2ZEsHBJQ/7Nu4i
	wavPiDdfcTfdoLErwgI69wVs5Bp7q/QxzA7dvkmkf4EnQ1k3XessLjqIDyldF/E60oWDB6S7n1s
	LqKpYVACzkURxc/j/cIYubK12wwa7e0fsxCrxyvEtidPuUuo3Gklsd3xdqdqi61sNeG5sdfQJ3l
	LDAmIiLWwBPOXywq+PmCrOItkhs6nKFA6BBvbrnwZsXef9K+ukOaS6rpKMV1lOO82PJ+t6bHHm1
	ussK5QzO+rMNQ6piqNy4+o/6ChD0/QroFKwMjGwcRs0CuOYrE3gGrlDLMBLQXhzv4w5f5MjcZab
	t/ebk8azBXdBJDAYiE0wVskQBdGUqQA1u3IbGqBNXbv5HeLKxKkmHInHwDjh/xlFtuJC9kuJlVF
	+/LC/UKvA1g==
X-Received: by 2002:a05:600c:4fd6:b0:4bb:aa4f:c027 with SMTP id 5b1f17b1804b1-4bbca9a47f9mr203333315e9.0.1796287910462;
        Thu, 03 Dec 2026 00:51:50 -0800 (PST)
Received: from localhost (dynamic-2a00-1028-8382-0206-0000-0000-0000-0a68.ipv6.o2.cz. [2a00:1028:8382:206::a68])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbe0030c6fsm62650705e9.2.2026.12.03.00.51.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 00:51:49 -0800 (PST)
From: =?utf-8?q?Roman_Smr=C5=BE?= <roman@amarulasolutions.com>
Subject: [PATCH v3 0/5] ASoC: pcm179x: Add support for pcm1795 and pcm1796
Date: Thu, 03 Dec 2026 09:51:27 +0100
Message-Id: <20261203-work-v3-0-e8a96f1c44e8@amarulasolutions.com>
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
Content-Transfer-Encoding: 8bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/3WOwQ7CIBAFf6XhLGaB0lpP/ofxAAgWtcVAi5qm/
 y5UD8bE40tmZndCQXurA9oWE/I62mBdnwZbFUi1oj9pbI9pIwq0IgAU352/4Bq4oSAroJsSJfT
 mtbGPJbM/vHcY5VmrIbuZaG0YnH8udyLJ3E8yEgzYgOZMqpoxYnaiE368iuCu45C+CmvlOpTrk
 X75pPr4NPkNK0E2nHMj5R9/nucXVw5LCPUAAAA=
X-Change-ID: 20261002-work-705f20b60284
To: Peter Rosin <peda@lysator.liu.se>, 
 =?utf-8?q?Martin_Povi=C5=A1er?= <povik+lin@cutebit.org>, 
 Lars-Peter Clausen <lars@metafoo.de>, 
 =?utf-8?q?Nuno_S=C3=A1?= <nuno.sa@analog.com>, 
 Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Shenghao Ding <shenghao-ding@ti.com>, 
 Kevin Lu <kevin-lu@ti.com>, Baojun Xu <baojun.xu@ti.com>, 
 Sen Wang <sen@ti.com>, Jaroslav Kysela <perex@perex.cz>, 
 Takashi Iwai <tiwai@suse.com>
Cc: asahi@lists.linux.dev, linux-sound@vger.kernel.org, 
 patches@opensource.cirrus.com, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-amarula@amarulasolutions.com, 
 Michael Trimarchi <michael@amarulasolutions.com>, 
 Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>, 
 =?utf-8?q?Roman_Smr=C5=BE?= <roman@amarulasolutions.com>
X-Mailer: b4 0.16.0

This adds support for the PCM1795 and the PCM1796 to the pcm179x driver.

The PCM1795 is register compatible with the PCM1792A, but it encodes two
of the register 18 FMT[2:0] values differently, so the format encoding is
described with a per-codec table instead of the width switches. Only the
PCM1795 has real 32-bit formats; on the PCM1792A and the PCM1796 a 32-bit
container keeps the 24-bit code, as it always has. Left-justified, which
the driver accepted but never programmed, is added on the way.

This series is based on a work done in 2016 by my collegue:
https://lore.kernel.org/all/20160311232856.GC27257@panicking/

---
Changes in v3:
- Fixed entries in pcm179x_spi_ids.
- Use the same FORMATS list for all variants.
- Removed no longer needed startup callback previously used to apply the constraint.
- Removed no longer used format field from pcm179x_model struct.
- Added missing left justified 32-bit format for pcm1795.
- Link to v2: https://patch.msgid.link/20261016-work-v2-0-9340b9555fbb@amarulasolutions.com

Changes in v2:
- Added missing entry to spi_ids.
- Added SND_SOC_POSSIBLE_DAIFMT_LEFT_J as supported format.
- Updated description of devicetree bindings commit.
- Link to v1: https://patch.msgid.link/20261002-work-v1-0-f0e53bc7331f@amarulasolutions.com

To: Peter Rosin <peda@lysator.liu.se>
To: Martin Povišer <povik+lin@cutebit.org>
To: Lars-Peter Clausen <lars@metafoo.de>
To: Nuno Sá <nuno.sa@analog.com>
To: Liam Girdwood <lgirdwood@gmail.com>
To: Mark Brown <broonie@kernel.org>
To: Rob Herring <robh@kernel.org>
To: Krzysztof Kozlowski <krzk+dt@kernel.org>
To: Conor Dooley <conor+dt@kernel.org>
To: Shenghao Ding <shenghao-ding@ti.com>
To: Kevin Lu <kevin-lu@ti.com>
To: Baojun Xu <baojun.xu@ti.com>
To: Sen Wang <sen@ti.com>
To: Jaroslav Kysela <perex@perex.cz>
To: Takashi Iwai <tiwai@suse.com>
Cc: asahi@lists.linux.dev
Cc: linux-sound@vger.kernel.org
Cc: patches@opensource.cirrus.com
Cc: devicetree@vger.kernel.org
Cc: linux-kernel@vger.kernel.org

---
Michael Trimarchi (1):
      ASoC: dt-bindings: Add ti,pcm1795 and ti,pcm1796

Roman Smrž (4):
      ASoC: pcm179x: Refactor regmap value lookup
      ASoC: pcm179x: Add left-justified formats for pcm1792a
      ASoC: pcm179x: Add compatible string for pcm1796 and spi_ids entry
      ASoC: pcm179x: Add support for pcm1975

 .../devicetree/bindings/sound/trivial-codec.yaml   |   2 +
 sound/soc/codecs/pcm179x-i2c.c                     |   2 +
 sound/soc/codecs/pcm179x-spi.c                     |   4 +
 sound/soc/codecs/pcm179x.c                         | 103 ++++++++++++++-------
 sound/soc/codecs/pcm179x.h                         |  10 +-
 5 files changed, 88 insertions(+), 33 deletions(-)
---
base-commit: d06ce6f1eb5eeffd4ebcfde345dc34a98131d106
change-id: 20261002-work-705f20b60284

Best regards,
--  
Roman Smrž <roman@amarulasolutions.com>


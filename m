Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798558060;
	b=wAZF3VkBLD/xeZoYYn9+JTydRB2sLzYAKCsyhLFIBFhEk0kRIlIil0++HRSo2IZthB4z
	 Es2BAza10G8RTnA0uq0IGmVNw7NtaCPzA4nRe8rIQvXVz1WceZqvPD68agbCn3fGfRm5g
	 +z5cRkI1kcfjymnHQvTATq1yMJuzuaVHexIZDohlUPD8jfFy616ElJcS+PQRqo9/XJHgE
	 rcTUd9d8fiXjv1iy/uy7Rojjortr7OVHgipWEzoNekLGOvCnvfIh0M5hHAkuurRupONO2
	 bEJJkZ4XBICUjDk1rCbPmjYCM2zJ/UdBS1GOa9HBVQtKZUytjZdm7lbhtcDxqBGu5kQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798558060;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Subject:Date:
	 Message-Id:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:
	 X-Developer-Key;
	bh=1JkFDjLBnOme6cnYukNyECfug2WUgISPm9NQNiHdMrU=;
	b=n7PEDXar4DLGoCN24K8KgA8eb73mZ6N33x6R+8BcApyKmBnznw7Xl2zbyJy4OVljKLpR
	 8r3NN5JqIT/9hkiBoWUXBvGJl4Zzk+kDGDE7pWS/IBSDYjYqMgQoZQSyVNo9kO0H/0Wpi
	 0Z8A5mSiHbw+AeOZLaFcbjdoS5be/nRZwQpw3VqStp/tVnsMFMjLrqUHtev1ALIQ7jq2a
	 SmNP+MxlCk+ikd4pZWiGE51eWiFDUBRg92qHTJQTBecobKoAFEC7w+d5cZo9hy27T5MTU
	 +656jY6hGPflMeex0qQFC+Q9HwzsvPtHXKkHsuJZxUuzNpSNUceHz+BgdsYfHyiqh4g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jUftPcWk;
	arc=none smtp.remote-ip=209.85.128.47
Received: from mail-wm1-f47.google.com (mail-wm1-f47.google.com [209.85.128.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1094E606A335
	for <linux-sound@vger.kernel.org>; Tue, 29 Dec 2026 15:27:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1094E606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jUftPcWk
Received: by mail-wm1-f47.google.com with SMTP id 5b1f17b1804b1-4bc2a925194so51250615e9.3
        for <linux-sound@vger.kernel.org>; Tue, 29 Dec 2026 07:27:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798558058; x=1799162858; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=1JkFDjLBnOme6cnYukNyECfug2WUgISPm9NQNiHdMrU=;
        b=jUftPcWkmaSO68v9u0Ma4zSQhyyMGMr/4G7xi7+KEbUPiUeq+WHh+ZkmRLaHfWB7zL
         hGKnwMGq/usj/8SaRaIREC32jHD2uN7i1hYsVAlTUSmRVBiY2OijDrR/aTXLBf6zcOtI
         qv30Uth3641bIk0X/mw2hSzbZ9czAZrbCtA6BlmDktQs7uimDrRk7GNenWJ8D+vGmF04
         V27B3F2U+BdrR3tBlr7kkVb7YKJ7KqiJvSO9Xc28F/9iRIy2ZnWpwjc5zSee4pXv3Iol
         kAtX0PwLA84I7a1ER6L2Ldg46uhchUlSmw+KYnIfEckgFSnIprcPHDWub6/VSD44mi2A
         bc0g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798558058; x=1799162858;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=1JkFDjLBnOme6cnYukNyECfug2WUgISPm9NQNiHdMrU=;
        b=PL6627Xg1Q1qGNlLpEB9J9T/nHO5e3YlLiW+BEDLBPUX2ICuQq+iJk57csmsBNq0dh
         EW0MXA3TmGe4yZLj5MDETue6AjOXReErg1pNEkXHmZcbwTR7mkvDonWWmCkhW30ceSdl
         HFVxJIASugyeCcfHXdT1JpALV0/NjkBu094s+LPqtI4w4YeswJbSfLRUgM/j5r4UmVO/
         xlFrxMLUSutpMT4DrkEDact0Hj7QYMHAKj2VLHfu/UwI4AFoIJ9ty0jUqLj+qtuabb8J
         lX62WRMPaVz7szkHRuauykCopwqUA06T1qQui0xaG+YRsLs7NczC75j5LzBzfSJovTHW
         cSeg==
X-Gm-Message-State: AB4q+uH45eBoB6bnLg0SJVx17B1EXIJXk8kQHorK6GsC1J8AdbdMBcDd
	sxyJ0fjEEIQPEQ2Wj0fwzD8g/tok4kSj2vuvtehVwY5saXRx+Tq8hf8d
X-Gm-Gg: AZFdTZdugBA/wTJkKAjheMDvwRODme0D413RWN9cmw/gu0hg6AiWqlObMQOQZYSD/R6
	7xn9duK7JgjUx7fqzf3wQQx8apcP6VmZylzdSkMSNl7PzhFiZqWWhalwhd9NMj96baP/GgKISAS
	tJAyqbPk/y8BTYuijPRH0yAKsBnJ4YGewAVTGXAZ4DPzFbWn7Hw3t0Zqfn2fPCxWcty5u+8NP3p
	6nL5K8rUFlmBZ5HIZ+3oLL+RrL+bPm64brJUbXzf+Y1P6ddKdipFvyDxz0FV4vI+AnDEmdz9NNF
	cyOfZpRQKRoIys1Ahz6b9c6jFIDi1CAZXVdTNdV0dLT5SuvT9XwNy3kJttOiZGAP0oC9ldPAGAe
	Kj05rPsw43XQEzSQoEX1zQCmjJyAYQpIRSq65p9zl1OGyPu2hSnjTRBwugJPnf5MHuZ/GvSoYCJ
	Wgt6cf1604BNn5JuqAs3g2EYwJeo8Tf7KrgN+77PpQIBznTLFkhjPN2Rvf9LVoLgPEh5EXmfl7i
	cDujM8OMLlcxqJ3zafKi/9nwMZbhFryOgoHJGqXrpFXBlSEhCvOa1wCrRgtju3zhbLkRV6Dh2pa
	2FYkHVb51B1ZD4DcXUPhivt/sMkXNifrr72G+h8HNqtXGXggIuKManM=
X-Received: by 2002:a05:600c:8b32:b0:4bc:549a:d69 with SMTP id 5b1f17b1804b1-4bdcf8958efmr346030115e9.8.1798558058311;
        Tue, 29 Dec 2026 07:27:38 -0800 (PST)
Received: from [127.0.1.1] ([2001:861:3201:3d10:21d4:3664:9500:2a70])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bda46d19f1sm351781875e9.2.2026.12.29.07.27.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 07:27:37 -0800 (PST)
From: Gary Bisson <bisson.gary@gmail.com>
Subject: [PATCH 0/4] ASoC: mediatek: Add MT8188+WM8962 support for Tungsten
 devices
Date: Tue, 29 Dec 2026 16:27:20 +0100
Message-Id: <20261229-mtkaudio-v1-0-07b0e52667f0@gmail.com>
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
X-B4-Tracking: v=1; b=H4sIAFjRM2sC/6tWKk4tykwtVrJSqFYqSi3LLM7MzwNyDHUUlJIzE
 vPSU3UzU4B8JSMDIzNDIyNL3dyS7MTSlMx83WRjSzMLi5RU05Q0UyWg8oKi1LTMCrBR0bG1tQA
 pKubCWgAAAA==
X-Change-ID: 20261229-mtkaudio-c39688de5df5
To: Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>, 
 Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>, 
 Matthias Brugger <matthias.bgg@gmail.com>, 
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
 Alexandre Mergnat <amergnat@baylibre.com>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Trevor Wu <trevor.wu@mediatek.com>
Cc: linux-sound@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-mediatek@lists.infradead.org, 
 devicetree@vger.kernel.org, Gary Bisson <bisson.gary@gmail.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798558057; l=1339;
 i=bisson.gary@gmail.com; s=20251201; h=from:subject:message-id;
 bh=bb6v8uFagz6VxJ7h2uhnUgO/m7+KKYlUcjP4vObykIw=;
 b=KpES0IbaPyvGlzx0UnI+ULKtP5fWLHxNAcyz/yVV040NYN+IDdo/Mz+96KjSlTkae2Fn/UA+H
 b/TIQIZo5ECCb2Q/t4kUCp4/7Q77kgrchhdZ3rzvRxiGuyOcUBnmedY
X-Developer-Key: i=bisson.gary@gmail.com; a=ed25519;
 pk=eaOrLwovHUZBMoLbrx+L1ppj+AH+TfgxkVhIEyrhkeE=

This series adds support for the WM8962 (I2S) codec with the mt8188
soundcard so that it can be used on Tungsten510/700 devices that are
already upstream.

The series includes 4 patches:
1. small fix to allow probing the soundcard when the adsp is not enabled
2. dt-bindings addition
3. wm8962 support to the mt8188-mt6359 soundcard
4. tungsten dts update to enable I2S and HDMI audio support

With this series I was able to verify playback & capture over I2S as
well as playback over HDMI.

Signed-off-by: Gary Bisson <bisson.gary@gmail.com>
---
Gary Bisson (4):
      ASoC: mediatek: mt8188-mt6359: drop SOF links when there is no ADSP
      ASoC: dt-bindings: mediatek,mt8188-mt6359: add WM8962 sound card
      ASoC: mediatek: mt8188-mt6359: add WM8962 support
      arm64: dts: mediatek: tungsten-smarc: add audio support

 .../bindings/sound/mediatek,mt8188-mt6359.yaml     |   1 +
 .../boot/dts/mediatek/mt8390-tungsten-smarc.dtsi   |  50 ++++++++++-
 sound/soc/mediatek/Kconfig                         |   3 +-
 sound/soc/mediatek/mt8188/mt8188-mt6359.c          | 100 +++++++++++++++++++++
 4 files changed, 152 insertions(+), 2 deletions(-)
---
base-commit: 87b69755cfd30f028f8f8822a7f1ea88036f7d88
change-id: 20261229-mtkaudio-c39688de5df5

Best regards,
-- 
Gary Bisson <bisson.gary@gmail.com>


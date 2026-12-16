Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797419795;
	b=mUEt2oZXCIL7jTrqRnvXwpGk828QdilcEhH2jTvVc6J8zAgiDR7I68c9+vJRJSJEojB1
	 um5Nx7UUigCY26j0NSf4ew410DxtRdJRo55oaZS+hv82i/gZnGEezciNHEvd1AX2TA/KW
	 svq1EDKv00cajKtpHQ2J4XWhNXMUOtmQ9OSOAPNo1ZS9abiKvWnq1AHk3bgTOb+FoPZP/
	 vouqk2EXajzBRvttB5yYJ9sbaS89b6qEKVNPu4KZjQfNihVIUepq770EXX2H4qhfuPSqh
	 NsnQAXCd7P+jlJ/uiJSOwFX+Rf1K39oq6rQKZv6csa3cwSKGPhtaays1SDMJTbfbWeg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797419795;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:
	 X-Developer-Key;
	bh=cVwx+REo4oP2hUQJEGirJO3Ud/RFSvEUaWEM/krdDAM=;
	b=P3yRWCqnITdxUdfCjtJ+oQWIQjofoXjfduo0FG52QPxeVwZ9xiM34AWzQZMXrtFB34yM
	 1AzczknAR+SYhVeJ7pXNNwjZSrNZ1JWjXCiQx7dSov3EjGSl7MLnjYTU3Z3QICLyI2jiV
	 QVDnNf/MQwEvWNuMbUbeYcbJSUk41RorsQpQ1ZidQT2YwK45/J4QjDmDjgmDFQvGcJH4V
	 LShsJ/V/K0NQiZzgvD1e5PC0ff8k6Lqm3FSQ8BlLVqwdSVtfK9GjBp4QoNsvNonv8DTHu
	 uSeo3xKP3Lx5W51buoJG+P6gecgiYnCr2GmuPJ2tnL56Hs0VH5ddUVKPMvx6Mwq1ZeA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=JGFwKqFI;
	arc=none smtp.remote-ip=209.85.218.51
Received: from mail-ej1-f51.google.com (mail-ej1-f51.google.com [209.85.218.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1A184606A680
	for <linux-sound@vger.kernel.org>; Wed, 16 Dec 2026 11:16:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1A184606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=JGFwKqFI
Received: by mail-ej1-f51.google.com with SMTP id a640c23a62f3a-c566b9e2899so153845766b.0
        for <linux-sound@vger.kernel.org>; Wed, 16 Dec 2026 03:16:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1797419792; x=1798024592; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=cVwx+REo4oP2hUQJEGirJO3Ud/RFSvEUaWEM/krdDAM=;
        b=JGFwKqFIRIUBdOYTfg8+S5ClTqOjjcC75z1ldXeGhj7zrXnalpILHJZWaY9l0l9mMg
         NTWivruGs6vhIO9qjd4zZztz7SuorOygy1ktO+/v/XmEaQLf9Z1bxCJyHC9MJ074E0A6
         4OaO5t6o366eJc/tr2DdFwItgJJWJ04ounFKL+fwf4OGJy7e+sn1RLjv52kDY7DOIYLZ
         fV19YOuuxes1fiwgfNMWqcY9ijMEAoYi4GKh8nWkBNze7yV71MzAfaVDoSkl8EXWsNdu
         qIH6u0P/GQswdPQfBJW7oM4wHXJSBZXFOIeIt19doYrcv3LENcaUWE4YKz1LwPoSG80U
         6brQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797419792; x=1798024592;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=cVwx+REo4oP2hUQJEGirJO3Ud/RFSvEUaWEM/krdDAM=;
        b=mZBxXHWEQ5O4JJEM2SHsllVDbA1WY/1eFAho2lvNp6b2ZUqIypVySX6KUCLmopVqen
         sH1Wa7mRDDo/yCZJ8LMc4gzVPGrtiQVBILDqMh0UbQ8O3qEPgr1akVyT9i90KPt4wZfr
         +cyQ45o/Vy+d+AGSzUXuu+258yLW6zF2Cts5+lW8Tqf7u0yvLHn8XD7MWplPG/2W2Ffk
         sMUXw7BRss9oG0LnstlAdVvD5yFhh02byFZtqbTr18/WK0Op0OBxDQ9PgcRQQIbvAabt
         r47Nn78M4rgKYqtLlm9IcLHvRZHHspUQQnNr9QBNCCuGeRzU/J8W7EW5oGv1FVW6bEUD
         g8ig==
X-Gm-Message-State: AB4q+uGmRRqDPuIJwQlXuatFFxTTR/DDVyA3VBuBpqE78kPntMPiuRUU
	DdoPWUZKZFbekh7JLDWVuj+N6+d+O3Hq7hKpCRw7Nvdc2BV348TveAdwkEhnMc9Hm6Q=
X-Gm-Gg: AZFdTZfeX75CPh9rzbFy4r0GrLCtdFyy4YXAfOEv1XeLWZTkfn4WDfyZWslVcPGjNwq
	/pwTPU0/ZLl2ziUwFRVOkMteJdz3RYfNyso6nuCyq9iCheHfQqNB7wWyZ3wzrOrzDoWVCoLsMe/
	+BJTKBdjl/uoqnMIUBlG1VXerAqHW0o4D+j4oVDgWsLSNpICVUtDWGLMw17+IVMrcM2iUYzXM1l
	k46jIi8btUhfGMoxUJntAdgrKkLBUuyVc7lXTNMiYmCBxdimLlAQEiLRR5GdwO7mhaxw0wS/gd2
	5SJL7E7/XtzLDEA+0zfxlMBvMaFGkt6CJfa8vfWMaHYRemIdWwETFCQOwp/N2y44tw/+Jku8fAh
	5laVsTCJDnp22yHGTvWWZTtb314WtMe5hE0/fqj3vn6g6hR6OHwbja3ghxsIA+fQyVz/bG5DyiQ
	FTmWKxwTHC1OXzuhdXny9kJscE/9qMU9gfj7j4m9Wj20xanEIbdExgPyRycsDC6yh5Mrualae0t
	1cJDkr4ik0AOMWgv6blDFam8aTcd4AG6Bq/vYEwtbaDxUwbQkfgyuKsbZJWWRuCAryWKPfG9rBO
	qFxu7P0u5c3x9xk8vWJrCyARRvBXFVf2AlPVwDhA9i7lX0Q=
X-Received: by 2002:a17:907:e113:b0:c55:8a3a:6410 with SMTP id a640c23a62f3a-c566e4ef363mr166792666b.12.1797419792450;
        Wed, 16 Dec 2026 03:16:32 -0800 (PST)
Received: from [127.0.1.1] ([151.42.79.162])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5be5c7fdsm5015937f8f.30.2026.12.16.03.16.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 03:16:32 -0800 (PST)
From: Valerio Setti <vsetti@baylibre.com>
Date: Wed, 16 Dec 2026 12:16:20 +0100
Subject: [PATCH v6 2/7] ASoC: meson: build gx-formatter as a separate
 module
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
Message-Id: <20261216-audin-v6-2-8589dad916ff@baylibre.com>
References: <20261216-audin-v6-0-8589dad916ff@baylibre.com>
In-Reply-To: <20261216-audin-v6-0-8589dad916ff@baylibre.com>
To: Jerome Brunet <jbrunet@baylibre.com>, 
 Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Kevin Hilman <khilman@baylibre.com>, 
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>, 
 Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>
Cc: linux-sound@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-amlogic@lists.infradead.org, 
 linux-kernel@vger.kernel.org, Valerio Setti <vsetti@baylibre.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=2235; i=vsetti@baylibre.com;
 h=from:subject:message-id; bh=gp+vPFwKoObTRx5uxmOtEsBDwa0AS9lRbJLhcbnAOLQ=;
 b=owGbwMvMwCV2z3ty7kUrRgbG02pJDNlKxdzCGncqm+fufvrOenq8nD5r4N62vbXHXRt/Cnpee
 H3/hXtCRykLgxgXg6yYIgvL9Hu/C0rVHhonnCyAmcPKBDKEgYtTACayqoqR4Uz/j3jtCd+KFdfF
 emcwcQW/XPJEKMB2oun/TqFQBf0L3xgZlr7LiD512UihcGfec16nYJUbhW7BNgGn8zY7zfvQcky
 JHQA=
X-Developer-Key: i=vsetti@baylibre.com; a=openpgp;
 fpr=0497DEFB707526E13360C970DE4B936DD13A0100

Instead of including it in 'snd-soc-meson-aiu', create a separate module
for it. This way it can be independently selected by either AIU or the
(upcoming) AUDIN.

Reviewed-by: Jerome Brunet <jbrunet@baylibre.com>
Reviewed-by: Martin Blumenstingl <martin.blumenstingl@googlemail.com>
Signed-off-by: Valerio Setti <vsetti@baylibre.com>
---
 sound/soc/meson/Kconfig  | 5 +++++
 sound/soc/meson/Makefile | 3 ++-
 2 files changed, 7 insertions(+), 1 deletion(-)

diff --git a/sound/soc/meson/Kconfig b/sound/soc/meson/Kconfig
index d9a730994a2a..4c40bf60dc4e 100644
--- a/sound/soc/meson/Kconfig
+++ b/sound/soc/meson/Kconfig
@@ -2,10 +2,15 @@
 menu "Amlogic"
 	depends on ARCH_MESON || (COMPILE_TEST && COMMON_CLK)
 
+config SND_MESON_GX_FORMATTER
+	tristate
+	select REGMAP_MMIO
+
 config SND_MESON_AIU
 	tristate "Amlogic AIU"
 	select SND_MESON_CODEC_GLUE
 	select SND_PCM_IEC958
+	select SND_MESON_GX_FORMATTER
 	imply SND_SOC_MESON_T9015
 	imply SND_SOC_HDMI_CODEC if DRM_MESON_DW_HDMI
 	help
diff --git a/sound/soc/meson/Makefile b/sound/soc/meson/Makefile
index f9ec0ebb01f0..1b1fbe8a0458 100644
--- a/sound/soc/meson/Makefile
+++ b/sound/soc/meson/Makefile
@@ -4,12 +4,12 @@ snd-soc-meson-aiu-y := aiu.o
 snd-soc-meson-aiu-y += aiu-acodec-ctrl.o
 snd-soc-meson-aiu-y += aiu-codec-ctrl.o
 snd-soc-meson-aiu-y += aiu-encoder-i2s.o
-snd-soc-meson-aiu-y += gx-formatter.o
 snd-soc-meson-aiu-y += aiu-formatter-i2s.o
 snd-soc-meson-aiu-y += aiu-encoder-spdif.o
 snd-soc-meson-aiu-y += aiu-fifo.o
 snd-soc-meson-aiu-y += aiu-fifo-i2s.o
 snd-soc-meson-aiu-y += aiu-fifo-spdif.o
+snd-soc-meson-gx-formatter-y := gx-formatter.o
 snd-soc-meson-axg-fifo-y := axg-fifo.o
 snd-soc-meson-axg-frddr-y := axg-frddr.o
 snd-soc-meson-axg-toddr-y := axg-toddr.o
@@ -29,6 +29,7 @@ snd-soc-meson-g12a-tohdmitx-y := g12a-tohdmitx.o
 snd-soc-meson-t9015-y := t9015.o
 
 obj-$(CONFIG_SND_MESON_AIU) += snd-soc-meson-aiu.o
+obj-$(CONFIG_SND_MESON_GX_FORMATTER) += snd-soc-meson-gx-formatter.o
 obj-$(CONFIG_SND_MESON_AXG_FIFO) += snd-soc-meson-axg-fifo.o
 obj-$(CONFIG_SND_MESON_AXG_FRDDR) += snd-soc-meson-axg-frddr.o
 obj-$(CONFIG_SND_MESON_AXG_TODDR) += snd-soc-meson-axg-toddr.o

-- 
2.47.3


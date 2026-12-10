Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796909002;
	b=Y82oowF5lqgwnhEMdvP/P/PXvIUmq5M6nyuwGQcGVDw+U8T0cVwOqb0KzcsRS3Htx9Dj
	 jj3fszxZgEj6+oQiVhl5RiMMS0bx7vFS/n1l/uA9O8ovp2ZfFk/ole2FHS6iH7nLk1iWs
	 zVhez85l4+4MLK53hzTrw9y+ye49IQuY7FOGI1do+ItoCw35Ejgul1nEoOYUpgEF4WRWU
	 wjuSMxzzRyLn4w3S1LE82hfc0Y1okZr/66KvlPtnha8AItNWv8DVQwCV0mcovc2B11FTE
	 OjsdPTUTmQ/FLQxRDkubDitMbkDkMOVenIcdFNx6H8klUV5rt1S1t9wWagD31G5Ro9w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796909002;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=BedPE2baU/5zpGI6+ww0LnajF8WsivmJ9QCLlpuFWQQ=;
	b=rxnefINzUDfCTN8ygQz2TSY3IhRLWP55G+Chv1vGtBs0+LC8PMws8Ah7c9hkWy540FjT
	 sGEMhK+ZFwdlbCNsoz02SI5THs7+UOmUx8oRuTHT1CRlxZlfKSAZqhxa3Q7g8k7+5e+Y/
	 oM4bR4Kiug5SeGZhNKo6l8nFc8Y2QIgiEzWPm7JBL3Sgk55wu6gnJHR89XNp2F77Amn2C
	 BoBq3kN+6UD3o5Rw2y4I2W1pLCtrt1XVvz+yje0I1hfIiWdKP0t+pikKEWOFUh+tBlofP
	 OMLRFphrTpDdI1vV5XXhhglTGkFEIqzGE79+GtulXTQIUkdGRdEUtP27eRpfhR4doJA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=G4sr92Tu;
	arc=none smtp.remote-ip=209.85.128.44
Received: from mail-wm1-f44.google.com (mail-wm1-f44.google.com [209.85.128.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B63DF606A336
	for <linux-sound@vger.kernel.org>; Thu, 10 Dec 2026 13:23:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B63DF606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=G4sr92Tu
Received: by mail-wm1-f44.google.com with SMTP id 5b1f17b1804b1-4bc08ef4666so8726185e9.0
        for <linux-sound@vger.kernel.org>; Thu, 10 Dec 2026 05:23:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796909000; x=1797513800; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=BedPE2baU/5zpGI6+ww0LnajF8WsivmJ9QCLlpuFWQQ=;
        b=G4sr92TuX6ddBejncQBbN9/xPbDMIYNOKnD+IozHessFPlsKWZpQE+IYgkzaIY2MR6
         WIkZDYGl7k+I8VNpqk25+CjNOhr9TsACzAk5X4gJWfPfICSUBY4HGaMjypx1PyW88/eX
         mPFIN49EGC9DkF3T0Q4VBBHIrOTXNerttNHSSP7N4kzLQFLsdbrZYyQu4LMcVs7K6QIh
         53Joh/8oDz1nmGNst2p5HMH+fLC88otRUHZ+9krV3w9IpDX376PYHAekVu/iLDO6ra2T
         sB4FSsPmdswjgzi0KOiz0MzsQAlzwhX+Tvcl2u1E6ADMU/z02DIbgTlyuZAsspgmwbAg
         R+7Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796909000; x=1797513800;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=BedPE2baU/5zpGI6+ww0LnajF8WsivmJ9QCLlpuFWQQ=;
        b=bZni4Xz0GDJGxbIMYkeHVNNca528nLNRhDuPTC+3xkWG8iWfHabS2eNabf9QAdumFy
         g2Kb5Yif2HeseOpNHiyWD8Y57dzIxlH9pkcs0niCoeubzRoZRR05unwilez8SC9D05Qn
         PObLc8bO5B8hrugXWnBxyL4v4QJL707I0FQvL3Dhdskom9GEnWQjFp5NgIieh4yID9ua
         dDXt5+tUCc2cYycKZ6rIhI9p8Xton/OdBSthK83VnH3othWHisDEkvG/qGx02pMby58H
         2MJuL+lPLSMwBlEbX16O0BrR1I0/Pka7fS8oAbmeWa4u7AkODJE96FOhhJJRAziv0xIy
         G5Uw==
X-Forwarded-Encrypted: i=1; AL+hErEbas4FW8w5FRba43DG9Ox62gkuDb0ASqVaAOS01x+LCOGS91sZ4hZlHvuE9vJDVFWaG/pWyVW+hIG1nQ==@vger.kernel.org
X-Gm-Message-State: APuU4Z+yYBkBcJvtDDdstNzOMRd9C9eIFklSXpo/wYH0nt/GurU6vt8Q
	UB/9EqbTJG3x55AASIFvvfEG1LIh6jZqHIw1NMzKsVSWU2u8aVKtqwZ8
X-Gm-Gg: AZFdTZeFJ9OZx6IvILCs20sz2oDM/kegSDwbGg5iexS56McBqVi0Gx91Q0xqQE5ns4Y
	5MINl5PWa4jZ7QPjGgoJCve+0tl9C3KB3jT5AYh00j/62Y+c2Bie5tHWbhrgZ7kZye0GyNUZBLf
	3sPynNhILx3l83kHSNwJnrS0c378ICnCA5/yXooPlLLQU5KQvNXE2SY0JMUiPFwc7wj/FMmhCR1
	SMB2v0VOYDI2dgMJMxSYh9n1+2bbDz+L+ruDw3WBMw84cde+5ZjI/SZ3UVU8LLG5Rs9N2LKUJRA
	+bIVF6oZjZE7bxRbgW25YfhXNfT4A9hyjtFK5IsYC7Gec+kdznm3UGbanRNY5AQ8JLpxZVQGztn
	fGWttPs5neVnEMFfEgHlF9WsUJeuSh3EgSPdNuyGulpyHs7gH73poKh+lZjOLzlYTYdZk2wAXQu
	XJR1YlE78nPM+RmqJ6oMYlybQiwgxGFiQiEow9H2RvVczvT2K7afN4Eh/W81Qgo3m3z7h0L72CP
	1htV/VStDJkzs8scCu1Gvr+A621hUVhmjQaqlNtep+l4w+Cp/Jprjt8Iz95+tOb7q8DlmF8io1i
	KdudcjNw5tlhGBR2k5NhE8dvw+vac8QROs4=
X-Received: by 2002:a05:600c:6216:b0:4bc:237b:f2aa with SMTP id 5b1f17b1804b1-4bc237bf432mr19379465e9.11.1796908999978;
        Thu, 10 Dec 2026 05:23:19 -0800 (PST)
Received: from deb05.proceq.com ([213.160.61.66])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc1b4551bbsm58157695e9.2.2026.12.10.05.23.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 05:23:19 -0800 (PST)
From: Mehmet Fide <mehmet.fide@gmail.com>
To: Mark Brown <broonie@kernel.org>,
	Liam Girdwood <lgirdwood@gmail.com>
Cc: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Jaroslav Kysela <perex@perex.cz>,
	Takashi Iwai <tiwai@suse.com>,
	linux-sound@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	mehmet.fide@screeningeagle.com
Subject: [PATCH 1/3] ASoC: nau8810: Turn the PLL on when it is programmed
Date: Thu, 10 Dec 2026 14:23:15 +0100
Message-ID: <20261210132317.3605139-2-mehmet.fide@gmail.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261210132317.3605139-1-mehmet.fide@gmail.com>
References: <20261210132317.3605139-1-mehmet.fide@gmail.com>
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

From: Mehmet Fide <mehmet.fide@screeningeagle.com>

Only the PLL DAPM supply sets PLL_EN. With pmdown_time the codec stays
powered after a stream on MCLK, so a stream that needs the PLL and
starts within pmdown_time runs from a PLL that is off.

Turn the PLL off while its dividers are written and on afterwards, as
nau8822 does since commit aeca8a329502 ("ASoC: nau8822: Add operation
for internal PLL off and on").

Fixes: 04618f0ed2b1 ("ASoC: nau8810: add MCLK support")
Signed-off-by: Mehmet Fide <mehmet.fide@screeningeagle.com>
---
 sound/soc/codecs/nau8810.c | 3 +++
 sound/soc/codecs/nau8810.h | 1 +
 2 files changed, 4 insertions(+)

diff --git a/sound/soc/codecs/nau8810.c b/sound/soc/codecs/nau8810.c
index 311dfa8eea74..1b462042a110 100644
--- a/sound/soc/codecs/nau8810.c
+++ b/sound/soc/codecs/nau8810.c
@@ -581,6 +581,7 @@ static int nau8810_set_pll(struct snd_soc_dai *codec_dai, int pll_id,
 		pll_param->pll_int, pll_param->pll_frac, pll_param->mclk_scaler,
 		pll_param->pre_factor);
 
+	regmap_update_bits(map, NAU8810_REG_POWER1, NAU8810_PLL_EN, 0);
 	regmap_update_bits(map, NAU8810_REG_PLLN,
 		NAU8810_PLLMCLK_DIV2 | NAU8810_PLLN_MASK,
 		(pll_param->pre_factor ? NAU8810_PLLMCLK_DIV2 : 0) |
@@ -597,6 +598,8 @@ static int nau8810_set_pll(struct snd_soc_dai *codec_dai, int pll_id,
 		pll_param->mclk_scaler << NAU8810_MCLKSEL_SFT);
 	regmap_update_bits(map, NAU8810_REG_CLOCK,
 		NAU8810_CLKM_MASK, NAU8810_CLKM_PLL);
+	regmap_update_bits(map, NAU8810_REG_POWER1,
+			   NAU8810_PLL_EN, NAU8810_PLL_EN);
 
 	pll_param->freq_in = freq_in;
 	pll_param->freq_out = freq_out;
diff --git a/sound/soc/codecs/nau8810.h b/sound/soc/codecs/nau8810.h
index c0f81402f293..2f29a5d12a9c 100644
--- a/sound/soc/codecs/nau8810.h
+++ b/sound/soc/codecs/nau8810.h
@@ -71,6 +71,7 @@
 #define NAU8810_DCBUF_EN		(0x1 << 8)
 #define NAU8810_AUX_EN_SFT		6
 #define NAU8810_PLL_EN_SFT		5
+#define NAU8810_PLL_EN		(0x1 << NAU8810_PLL_EN_SFT)
 #define NAU8810_MICBIAS_EN_SFT	4
 #define NAU8810_ABIAS_EN		(0x1 << 3)
 #define NAU8810_IOBUF_EN		(0x1 << 2)
-- 
2.56.0


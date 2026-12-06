Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796580118;
	b=uj/mBEAQvDhBf5qH8xKuO8Bij+70hPImGlis/d1x15Ciogu6mvcEqPiBBDRexEExseSA
	 3eneIP5WCrhGA86m5eDOxwyz/e3kuoEq5UPd1iaemXhIKePEGhVV8z1gv5WRLrXBUZN5f
	 CHff0mN1cAxYkv0SrzbfOnOvKP9GG2U+kYd9rcMvAaFJptURj4xXPoH4K3q4x7QXatH+n
	 vhOx4X7kydK8lh3Q4SnZx5h38dOdHwD2VsIavgA/KCxp7XSQUNELuwSSs/foqKxv352z2
	 dq3aMZDovJgTstnHKIcA6+WxoLvq2ERdRESh3Hvvf/cvJaxaGoTiHI/aid6WQNf4F2Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796580118;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:To:Cc:Message-ID:In-Reply-To:References:
	 X-Developer-Signature:X-Developer-Key;
	bh=Qnw07nkPlSH6qRl4LNf4uc/Ze6wFDwszbSOoZilJVsI=;
	b=Qaklr0vGWun6zQeafajYm7AXm1Oww56ehjgurMOZD8qkNgxfjG+f/eWY5BEYfbWqK/Oi
	 eDWQvqHpjths6nCbLq6D+QFcYyd8Wq+ZvsTp60DHDQH1Z55TvfCmDI5o9nrUfTrGlFiqM
	 PKO2n4O4CH/5fUyTgOP3pd3S9miuFgSCMALoO7u3r5pRNrt48eC1oLdUi1/3B9P9d7UoB
	 E41xt5owJezYPuv+LVcqHZgDpTa/LooNY5y9mobv/T8MC/5KYvhJp/DRoTOEcBd9PSKJG
	 8WnL6mqkI2cpSNI59gCD1me+KcRl9AcoUNyMy3XHKKDrHR3ntW0IllD4OREVp/TRN/g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qf6rk8RN;
	arc=none smtp.remote-ip=209.85.215.181
Received: from mail-pg1-f181.google.com (mail-pg1-f181.google.com [209.85.215.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 27EE5606A31F
	for <linux-sound@vger.kernel.org>; Sun,  6 Dec 2026 18:01:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 27EE5606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qf6rk8RN
Received: by mail-pg1-f181.google.com with SMTP id 41be03b00d2f7-ce1304755b3so848151a12.2
        for <linux-sound@vger.kernel.org>; Sun, 06 Dec 2026 10:01:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796580117; x=1797184917; darn=vger.kernel.org;
        h=references:in-reply-to:message-id:cc:to:subject:date:from:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=Qnw07nkPlSH6qRl4LNf4uc/Ze6wFDwszbSOoZilJVsI=;
        b=qf6rk8RNvo23sNzBPZnFhhDtwa7a/0xdGilFpPz/AfgkNEm1/vM5qId5E0TDikoe2B
         Squj8YHVTwQYtsQqJ9/ky/j1wJVHk/YQxFP+e0z9Zhr6i1ZXH9NC0NEY9c8/fmqBTy+V
         jhD3R6tdegOB7neiqcS/tLVaNjHyoNNklG9bnPt6bDFVVznT1w+ykxgdKxLjEF8DI58E
         9ZsIo9oPcyxq6gA3S3fBYLibGl3ViF9He6VhYGa19Ek5m0Fb5g4aH1s6pfNKIZ5ISzJ+
         i/aW08BxPRYJsgVSbbTZRi1wVI3HLN1wqcw6wKI8sNibqVAoNMfcr/pzE+IRLTWPowz2
         Iqjw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796580117; x=1797184917;
        h=references:in-reply-to:message-id:cc:to:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Qnw07nkPlSH6qRl4LNf4uc/Ze6wFDwszbSOoZilJVsI=;
        b=olux8Fkum9bbC1iYH+ruKq0KHQngwsd7+/M2rxFoQIqtAd1bOU9ojkJ5U+gCWNQlxT
         Jb3wFA8FTVF88C/eAA1l1i7aWju4nkHE9AB3+pM5h5RRFIWwXCAnTEWhmLquLwYj3Usr
         1gAl2b7WryBQQCjPTuS4kyp1jIGrMN4PHgpRioheOsV0q+49ZtShGEQC92MzeITrZXTO
         22Pwn6DRekKFSJfpv43gInjJRlvz6S+jE3Gyv3ANApD2v/pCW9WIuNqZ1/4N2j6elwve
         OLmJfY2WxF+AyoyPxUX26TaKy8gGmzCGs/Az5GveG95XJc6IWsOVpwcahYc59O8cxmyd
         JJcQ==
X-Forwarded-Encrypted: i=1; AL+hErGVPmrKuVoE+Fs4qb3bVysmlr3dR0/4gXghxewV6y8aHF3g92Oh7WwdwVFRo+tqR14hF90f4Z+Ek/ROQQ==@vger.kernel.org
X-Gm-Message-State: APuU4Z+8sb/VbhBjs96XAK1wniTN68KLrEeD2UFG4WmT/QiB59B7ulvT
	WyvN1dhLLePOGI6eACso1/Hi2pzRnK98LOZ4gGiqHgDNK0krjMmczKdD
X-Gm-Gg: AZFdTZfvKzawKJ6amktoxRyMr+G+gWZtkYipsZUpNx80TgghcQl78ZRnDTZ2aRT/QDK
	WlKUVFckUuAIuW2nzfv7sohn49bablPf0H19kT77Dz9mR/QVlDonnUjOgHBTe7nD1cYvzKkj12n
	NZnDjkJBKL7JwSftBdOviAlgTXrkNKsCptpP74GkN461uZLubbBHvM7m5zxpxfjJfm16WvHf1cr
	cIvLbODlRc8IWE1TaB04oVFZXWwAtMG63o8Ef4TEvX/ZRJ427lCtHJ+POYyiz11xuer75jv/xwz
	d7N6xAtaa35HY7KTWuhPS2Yuy0jOrbPD03bJc5A2Lp1pO5aLJwzkK1TxoxsdonxwIdukUl3GYjw
	5Wt8lPdbUKBxtkjlno3oDO8KxbilxT3wkgJaTXRMFykz+UEw//ZM/bnFAQLD9E3Ca9zvWG1iRYd
	atTUKeTR1wGQc7aHHQNoktBRyzhdWezmQxxS5NoUCQhGVNkgLfWd+D6gB5XX1uXr7ofekHSlnoG
	uenGcdmnYG3dc313IWh1lSE8Tl+xyn027FDtqjbwAaic4ADDcENPM9MctZGfaxYAC0Sr/xW9I1N
	NePgFZ1mcPWktrtm4cgCl/wscIDfxZV4itNqDqgiiMpkSDgXy7CBcQ==
X-Received: by 2002:a05:6a20:a108:b0:3eb:39fd:bacc with SMTP id adf61e73a8af0-4156262168emr8582582637.50.1796580117489;
        Sun, 06 Dec 2026 10:01:57 -0800 (PST)
Received: from 0003.eml (n058152058253.netvigator.com. [58.152.58.253])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce1237e25adsm3986278a12.25.2026.12.06.10.01.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 10:01:55 -0800 (PST)
From: "Binye Qi (weearc)" <qby19981121@gmail.com>
Date: Mon, 07 Dec 2026 02:00:45 +0800
Subject: [PATCH 3/3] ASoC: es9356: Fix jack detection on MECHREVO WUJIE
To: Mark Brown <broonie@kernel.org>, Vijendar Mukunda <Vijendar.Mukunda@amd.com>
Cc: Venkata Prasad Potturu <venkataprasad.potturu@amd.com>,
 Liam Girdwood <lgirdwood@gmail.com>, Jaroslav Kysela <perex@perex.cz>,
 Takashi Iwai <tiwai@suse.com>, linux-sound@vger.kernel.org
Message-ID: <179658004571.33712.5436983664220341835.mechrevo-wujie-audio-v1-3@gmail.com>
In-Reply-To: <179658004571.33712.7775028229985749120.mechrevo-wujie-audio-v1-0@gmail.com>
References: <179658004571.33712.7775028229985749120.mechrevo-wujie-audio-v1-0@gmail.com>
X-Developer-Signature: v=1; a=openpgp-sha256; l=2297; i=qby19981121@gmail.com;
 h=from:subject:message-id; bh=LpX9KW4ayGrvGEf+I2s9LreI3txdVfr0gj7ML9wuhD4=;
 b=owEBiQJ2/ZANAwAIAYHYt9gnm0ZDAcsmYgBrFaLfxOuLgYvwUskKfbIUVotGFZWcyyyvE6l3h
 e12oChdDKyJAk8EAAEIADkWIQQXHgiXcGtpP/nT/t6B2LfYJ5tGQwUCaxWi3xsUgAAAAAAEAA5t
 YW51MiwyLjUrMS4xMiwyLDIACgkQgdi32CebRkMZnA//UDBPfs1Pr3Oj9c6cu9TgFayQyk4a+6N
 nfgLqiCz2JSXedF3n6qyPBNRZEbf316NPRFmtV4OEnMJnNwafhZDfvg6wwMmCELDWaTKdavYjCg
 X8m/teLd7KC/xHoEor7OQRuRllDgMgalvccOdHBBTN2g6rk25mrT3P/Zv2i9pfGZs9ppRJGaW2/
 yC1gPBRJMATC5+ZCyBytDb22Tfe3IZesDmSRhGLW+3p2YO9JWIdM7GjJP3MRcLjfseXS0Yttyxv
 idaVe521Ox0OXtfv65OCZVOX5kSHBGhO1pm/4cwG5qIc6gb4tPHiFZqkOsUb84QA7I03LD+k4YS
 xa+o3hePskVUtTdWqmDJ0SIoqWolTL7IatZknb9ZhFAsjl1qplgQX+bWrN8NtfYrFg18hdVwXZF
 ky0WUFwE8QM4zisL5ej3JDSf1fXbQ8ygP2rgRUiU1ZwVn2vBIXxxyp4OG1TJOwRB4GhvxgL9Slx
 X/ENvt8sgSBr6RTsCs7fMwSLN+E0/NITL7baesnjyx9Q9Cbb+QgjO1P6WjZtQIcQky4uxpLlM52
 Jqal+svL/92wmpmE7xvf3stkbApa+Qu9q2l+HW1bkfJnlxFwcSOjuKSbtmxlb7Au3LI0rERWss5
 RJSKoUislt2XIZulyhqC1kII80U9YhUFYIRqGYedNwHKRlokWZk0=
X-Developer-Key: i=qby19981121@gmail.com; a=openpgp;
 fpr=171E0897706B693FF9D3FEDE81D8B7D8279B4643
X-Mailing-List: linux-sound@vger.kernel.org
List-Id: <linux-sound.vger.kernel.org>
List-Post: <mailto:linux-sound@vger.kernel.org>
List-Help: <mailto:linux-sound+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sound+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sound+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sound+owner@vger.kernel.org>
Precedence: list

Headphone insertion and removal are not correctly reported
on the MECHREVO WUJIE U4GPLNAV board.

Setting bit 4 of ES9356_HP_TYPE during codec initialization
restores correct headphone jack detection on this board.

Apply this setting only when the system vendor and board
name match the affected hardware. Preserve the existing
register value on other systems.

I investigated the incorrect jack detection behavior
through repeated headphone insertion and removal tests,
register inspection, and comparison of experimental
results. These tests were used to evaluate candidate
changes and verify the detection polarity.

Headphone playback and automatic switching between the
internal speakers and headphones were verified on the
affected machine.

ChatGPT (GPT-6.2) was used to assist with register analysis,
interpretation of the experimental results, and generation
of the board-specific code change and commit message.

Signed-off-by: Binye Qi (weearc) <qby19981121@gmail.com>
---
 sound/soc/codecs/es9356.c | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/sound/soc/codecs/es9356.c b/sound/soc/codecs/es9356.c
index cc69336df..0b01444fb 100644
--- a/sound/soc/codecs/es9356.c
+++ b/sound/soc/codecs/es9356.c
@@ -8,6 +8,7 @@
 
 #include <linux/cleanup.h>
 #include <linux/device.h>
+#include <linux/dmi.h>
 #include <linux/module.h>
 #include <linux/soundwire/sdw.h>
 #include <linux/soundwire/sdw_type.h>
@@ -841,7 +842,12 @@ static int es9356_register_init(struct es9356_sdw_priv *es9356)
 	regmap_write(es9356->regmap, ES9356_ADC_AMIC_CTL, 0x05);
 	regmap_write(es9356->regmap, ES9356_STATE, 0x0e);
 	regmap_write(es9356->regmap, ES9356_CSM_RESET, 0x00);
-	regmap_write(es9356->regmap, ES9356_HP_TYPE, 0x08);
+	/* The MECHREVO WUJIE 14SAG uses inverted jack detection. */
+	if (dmi_match(DMI_SYS_VENDOR, "MECHREVO") &&
+	    dmi_match(DMI_BOARD_NAME, "WUJIE Series-U4GPLNAV"))
+		regmap_write(es9356->regmap, ES9356_HP_TYPE, 0x08 | BIT(4));
+	else
+		regmap_write(es9356->regmap, ES9356_HP_TYPE, 0x08);
 	regmap_write(es9356->regmap, ES9356_DAC_AUTOMUTE, 0x31);
 	regmap_write(es9356->regmap, ES9356_DAC_AUTOMUTE_WINSIZE, 0x3D);
 	regmap_write(es9356->regmap, ES9356_DAC_AUTOMUTE_RESULT1, 0x80);
-- 
2.56.1


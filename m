Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.225.132
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798453510;
	b=2eHPJGrdKRGC70cR3DIUNfDJOb180kn/cz/C3MndodpZzwKiWt0YTDQ4SPDcWr3uXlOG
	 C4xMgtzYNWKqgvkKnrqAuKoKzp703t2Wap3/t4pcaYMyyWE83NWZPZoqn8FdfxL3F+Q+4
	 FC/ULHfe4//fd7wOhaMKDnqS+hIWur19cbc54l80jL748EFyTi+HX7gMgO7fNO6OXMYhI
	 gioftL3IRg4SN8iyecVsmHrHd+fOF21AWGPAjWu8iIvaphcCRLyzH0+d79K89S18nsqpX
	 zQp1Nr3ePsfv+r+lcvM9N5K/TeHXI0u/Z2u69hkuMr7N7bf18WayfJkri6ugDnGWu9A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798453510;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=c3WMg+76kDRy0jEoBXgp9itCEYgP7iRZV7mT4eG/N+I=;
	b=kKexarM+5RUKki5u7iLG1LHzWmjQX6+DS76E3qlrOMg4Mskxhhh2H0TRooRGwm244mss
	 YW1exuj18pd+5S1v2/Sh+5iLBfu0WBsnt0Q2eUVkAwrdqacPI86kDiz0Hhl9+GdEIekPc
	 u+bPimZDOmc3BdQOV/mlMzpB6CrbtbaqtbkpE87Rz0AM7lA/KcqnK1n4+wF1Cd5mqD/fI
	 QaSSI8yhIwacqaIEIvoVLdZsuHRnST5433aOMFixrvKpyw2JscrCQ8SMD2Bsnqxh5SLAr
	 XaZbioc87J19tPhppIQdPtDpSpfBYgArai9iYYAcV6BJOCrlMvJuQQiBrtOZ6xcB6Sg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bYYlZKQ8;
	arc=none smtp.remote-ip=74.125.225.132
Received: from mail-wm2-f4.google.com (mail-wm2-f4.google.com [74.125.225.132])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4B374606A689
	for <linux-sound@vger.kernel.org>; Mon, 28 Dec 2026 10:25:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4B374606A689
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bYYlZKQ8
Received: by mail-wm2-f4.google.com with SMTP id 5b1f17b1804b1-4bd84a945fbso11058145e9.0
        for <linux-sound@vger.kernel.org>; Mon, 28 Dec 2026 02:25:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798453509; x=1799058309; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=c3WMg+76kDRy0jEoBXgp9itCEYgP7iRZV7mT4eG/N+I=;
        b=bYYlZKQ8Lzk3t5mBzg7lXpC1nItnKTiAeMLsXN+NlfkgWobhz4zGGVdZV/r6TDyx3+
         4bXAqjw6+UFEouD70rH51zkfaA+gA0J1RQLf+SHedCcBmyV2jOgFVtlXAtEXhnOM3R+s
         D+wxkoq5c/Jg4z9bMtRpSXsut0mvO6VuXod0n8CbLf7avPpBsycC4AeiDivxkAbZGfA7
         dLmPmXFfymy3hPHQDCwnRuot+W1QI4p6Zo4Mf+OUSw+sSWGP6Ja/EElXV4C+bRvagqWH
         PoKiVMbTlyVIE6j/FkU7wJgrPHTdJRXNtQo3dOa+5x754lJFn1Ag4yc6KCvzzOV895O9
         xfbA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798453509; x=1799058309;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=c3WMg+76kDRy0jEoBXgp9itCEYgP7iRZV7mT4eG/N+I=;
        b=FMckldwM5SazP/qCE7WpivccBLzowfH1IP/voxpyYBynXyLua3YSIY7ZNR8E1uE4Hl
         bzrdOH0+NBIp2fSenWuz7AtFVjexX/nQ1kZmR7Bvtum8rdoPbHZiiY7wGJrRVdpsHHAu
         2yDCUa1nx6mg/J8uLQAsu2aTR3A6rq/ssc7ag1z05MdzR59Pk0pnEsMgp0Ie+nWCJRdf
         VKhJP3/1mPZDPdNM9maGt/CcsNditYEpy5uVABaiLm/wfeAbXlxpWTQuqtmYslM1nSQt
         tFHm8+vQLjgFEKRK4sw2iW8xg/JPZrTehRVOXpGwjPqT2sG3T/nD60psZ1uEPHTR8up3
         MfXg==
X-Forwarded-Encrypted: i=1; AL+hErE8uTimoJWj7KdtBYgK3VR3XA5w+s9j7tl1ZeoIdDwG3vVD4jm8+81HbyFonhRwyvygDcmckk422o8yww==@vger.kernel.org
X-Gm-Message-State: AB4q+uGhImfcm9ljiv5e2jAtguSmBUaQoJ8wARuQFGjJof1IiQo5LLlz
	UOOdw+t6n0qwz4Gvu5FUFjwmUyNPTXi3DDbpoI9PsWpAGPkZcJwz0rSLRXbkV5DZ1j58uw==
X-Gm-Gg: AZFdTZcICJU/qUC5+Y0a1kFGo3ko0vD+K4HnijbSksJCWAXPxuwXDRD88zlQenWan/Y
	EZjA8xUaV3DZVMYq+L4gzbMMS3g96XubmQJGb2FXzqmPkM6sdWtW4VdhpBV4XVfpI3stuObsGdL
	lb3MVOZNvy7GTpxNwvcf5DUBRiCO4sLlocUrdkmiCDB+2ZKoPSqyUrpiVoptzGfGZjqUXE1eDTq
	K98uCZc7S6pBBES0SmbCjt7tSEuIvu5CP+ait/CKmn2imkFQS0x5uFJmOEel/A3cvSh2WY2+D4U
	JszFNxpjsmhJ0hcBzrIWobXyuyPadEX++Dt2M1iqiIAfOviEtaPX1B2aASLqUX9U5GP3iCvPyMK
	xNh+qUPZHtKRNupgCp3O+BLP4lnUiFPTXCM7bxTG2lkVfPizHaRqmHf0v3IIZXZaWQWRrVzssaq
	J0jPJk2jV2GLH9U3bjzKFwgWGaIBiCVh/Vo3d3o8MZKtXrQECcCHKSkr0A7BN7k6mwXg1OLb+uE
	3ZZRSJSAU2Y9PZZbCZrTE9xF06A4TIfqZRg8I39ASGINENdp5Hk0+1Lb9aSoDfzxQUnQT9XdHog
	Q4ZGfMKfBAWb8Y7UWKtCjTaLAYIoCT4b9Jz+y6hDqiiOqvFltchryemuCaqZiVWlHLp+ZkquZES
	E8E1srkKR1Bck/zQUrRBNtBFP8beexXZA2w==
X-Received: by 2002:a05:600d:82c4:b0:4b7:6a8b:9df2 with SMTP id 5b1f17b1804b1-4bdcf8d7c60mr302276785e9.25.1798453508530;
        Mon, 28 Dec 2026 02:25:08 -0800 (PST)
Received: from lenovo-5-pro ([188.25.171.11])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdcc57fe06sm541115185e9.1.2026.12.28.02.25.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 02:25:08 -0800 (PST)
From: Alexander Grec <alex092lap@gmail.com>
To: broonie@kernel.org,
	zhangyi@everest-semi.com
Cc: lgirdwood@gmail.com,
	perex@perex.cz,
	tiwai@suse.com,
	linux-sound@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Alexander Grec <alex092lap@gmail.com>
Subject: [PATCH v3 1/3] ASoC: codecs: ES8389: keep the I2C address on power-down
Date: Mon, 28 Dec 2026 12:25:01 +0200
Message-ID: <20261228102503.3804047-2-alex092lap@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261228102503.3804047-1-alex092lap@gmail.com>
References: <20261228102503.3804047-1-alex092lap@gmail.com>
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

The last write of es8389_remove() and es8389_i2c_shutdown() clears
ES8389_PULL_DOWN. On the Orange Pi 4 Pro the codec stops answering at I2C
address 0x10 right after it, and its chip ID (0x83 0x89 0x01) reads back
from address 0x12 instead. The next probe then gets no answer, until power
is removed.

Write 0x10 instead, as advised by Everest Semiconductor. The codec then
stays at its address.

Found and fixed with an AI coding assistant (Claude). Tested on an
Orange Pi 4 Pro (Allwinner A733) running a 7.4 kernel with out-of-tree
board support, over repeated rebinds of the sound card and a warm reboot.

Fixes: 0319c26889f7 ("ASoC: codecs: add support for ES8389")
Suggested-by: Zhang Yi <zhangyi@everest-semi.com>
Link: https://lore.kernel.org/r/03df01dd96b0$ff868780$fe939680$@everest-semi.com
Signed-off-by: Alexander Grec <alex092lap@gmail.com>
---
 sound/soc/codecs/es8389.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/sound/soc/codecs/es8389.c b/sound/soc/codecs/es8389.c
index 40de047d1872..c52aa111bfb4 100644
--- a/sound/soc/codecs/es8389.c
+++ b/sound/soc/codecs/es8389.c
@@ -1101,7 +1101,7 @@ static void es8389_remove(struct snd_soc_component *component)
 	regmap_write(es8389->regmap, ES8389_CSM_JUMP, 0x00);
 	regmap_write(es8389->regmap, ES8389_ANA_CTL1, 0x08);
 	regmap_write(es8389->regmap, ES8389_ISO_CTL, 0xC1);
-	regmap_write(es8389->regmap, ES8389_PULL_DOWN, 0x00);
+	regmap_write(es8389->regmap, ES8389_PULL_DOWN, 0x10);
 
 }
 
@@ -1147,7 +1147,7 @@ static void es8389_i2c_shutdown(struct i2c_client *i2c)
 	regmap_write(es8389->regmap, ES8389_CSM_JUMP, 0x00);
 	regmap_write(es8389->regmap, ES8389_ANA_CTL1, 0x08);
 	regmap_write(es8389->regmap, ES8389_ISO_CTL, 0xC1);
-	regmap_write(es8389->regmap, ES8389_PULL_DOWN, 0x00);
+	regmap_write(es8389->regmap, ES8389_PULL_DOWN, 0x10);
 
 	regulator_bulk_disable(ARRAY_SIZE(es8389_core_supplies), es8389->core_supply);
 }
-- 
2.56.1


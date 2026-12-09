Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796819795;
	b=OuALMX8UhpBbp8swq3M5CbzWWmIcdOcIU/SA9sOWKWOf9YZYzC8uqnVVr4ykZIU4MP3c
	 yti8RNv8n5CTgB4UBO13rhU7vTcfi2y4lusgwKKxizON+SpFlFK/mga2oEj91dqOngaSN
	 PsTlUQ4pS+qBDW2Ds6yXm4DkcxvYL6FgB8/7JEl2DCQwO8r+nIVHVuJVyUNXwi/jJjZVj
	 wqrJhabpdGm6qaOhuLdxNF7H1H/IeohP/jfk1APp4y7BNt+OiBLIytQP4eVqzpphJBgsF
	 Z+1SBxR/K88SYj3QgpTMK5dvKQ0hrV8ndXHjPDCVnGrCqpPXAmo3h0JW4giADziDWyw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796819795;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=GhsxFP8Xuj5qprxG4jOG0GcExYhc/YeGG0I7XLsu5m8=;
	b=oJxj8+8FAV4SyJz5pWjVTvnP2GLSD7SuDKlR60YDSaNgKaDwHWg589F7XmkGeFYojSmT
	 oNtCnzvop0W5bNQu3d3GTtevl3j9vTYQ8rTKGdYqin/ZnMUPCFTO52teUKR30OD1tq52M
	 Wqi6uxNiy/9xygA2nKR/qJ4iTLwQrEEXaZVhA8BlL08hDCLmM4yelomdDcv+2QSH7UHEu
	 CnmbSoUhtG9zTWn60IA+mxxNimadzSUbTqHhQ5VIsoLllFtjAjqhbzxn+Yno8MPtLGZL8
	 ZK4U9xBw8e216Pvt6NeiFs8d9zOOm8LXo7L3qAMmEjyZXtWjy6qqmHWz01Eaj7/zQLQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fw0Z0h7c;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 94B0D606A338;
	Wed,  9 Dec 2026 12:36:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fw0Z0h7c
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796819795;
	b=GyWe4uXorA/jLaHH1PK6hd1Yx0fOCCjmf21Le+wTaVU1fPtSAKHYmpsZ8o8KE05qZHrn
	 dPONkPOMSsKa/+6V0FrZgdhKFct5ge907a71gRKy9E9NgLlCGgRyaMcIj51iilORrt0AO
	 tnMhRgR5yI2TmiPxNHUnFiOb6WNylyu2m6++LHu1sMQQ/RyycZf0zt0Ie/azjJwplIaUd
	 gohAMfN6LdVfxwYEFpjShopAj3L3zYdgO4V99E+sARfA0xdeB8XIao81EHU25WgaD2tb7
	 aGap00hKhiOTvZtDf3px26OXHeK3ysC2BMZ4P4epkqiS65v8nJ1GIYN4Pe4tClu2hOw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796819795;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=GhsxFP8Xuj5qprxG4jOG0GcExYhc/YeGG0I7XLsu5m8=;
	b=ukZHM8N5IDXaIaQowO6Qd9A7YAUD9TOexW5LxGobFQnZ9+v8ctNkKgI/ySP0GVeMOF68
	 DL3IX1PwaCiMgWDUreAZ7kAtikc2H3wDBZ7Gt81ue55al4Mk16o8Gw4+kzxtQrfJnJjFK
	 +o75PkkMj/+3DprQqLETSCujH3nJXj+JuwIC99vhd5RiNJIcSIsDOZ0YB8uWxpNqxZoGR
	 FoG2WrsP4eejzN/pRfm7seCfGSc12oHjo9XpxBpcn4h8BNfVgcsgrsyrI6aTktamOZZr0
	 Gye5dd260YtvD/GboXbZ+35DEHPy8M6rUFga1W8vhybWjqHFy6mKjk3zir3VsUEDgaQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 428CB1F00A06;
	Wed,  9 Dec 2026 12:36:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796819795;
	bh=GhsxFP8Xuj5qprxG4jOG0GcExYhc/YeGG0I7XLsu5m8=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=fw0Z0h7cdUde+q6+vX7jFqVKxLZWpuhZqNKnjZFj2bxUDBkOfHYKjT3fTLs/K7RFV
	 XZHH6gkdlkjTbMkAGZ+nAf+tyPmY84oIY2UkC5qhGOKsrNdESLVjdCZlJ1M+RrBPON
	 bWz0mUXgZRwmcYLaot20kqr+/7q4QPyB23r4TDBZDrXzu8ZH6HQ9IekBUPPpG6TLFL
	 9l+OBukpzGdMmvMoY8RUmNHKLUZFnYlp21vT/xTtUBB+5FMGNCFYvg9tHyHEr0pdFu
	 4RZhZnRQq5GZJjZxMtjPNWizLchsYC2dT7lzkiJ8BTCEgrT+dtU4KKgIRu/bu5OT2j
	 GIZCQlcaOx8KA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id C239A5190F;
	Wed,  9 Dec 2026 12:36:33 +0000 (UTC)
From: Suyuan Wang via B4 Relay <devnull+shyckless.gmail.com@kernel.org>
Date: Wed, 09 Dec 2026 12:36:32 +0000
Subject: [PATCH v4 2/5] ASoC: arizona-jack: Keep the device resumed while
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
Message-Id: <20261209-arizona-jack-remove-v4-2-a4873503303d@gmail.com>
References: <20261209-arizona-jack-remove-v4-0-a4873503303d@gmail.com>
In-Reply-To: <20261209-arizona-jack-remove-v4-0-a4873503303d@gmail.com>
To: broonie@kernel.org, hansg@kernel.org, lgirdwood@gmail.com
Cc: linux-kernel@vger.kernel.org, perex@perex.cz, 
 patches@opensource.cirrus.com, linux-sound@vger.kernel.org, 
 peter.ujfalusi@linux.intel.com, tiwai@suse.com, 
 kai.vehmanen@linux.intel.com, yung-chuan.liao@linux.intel.com, 
 pierre-louis.bossart@linux.dev, ckeepax@opensource.cirrus.com, 
 cezary.rojewski@intel.com
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796819791; l=2393;
 i=shyckless@gmail.com; s=default; h=from:subject:message-id;
 bh=de4XPcpwLn9P2KlFkWjuI8M6iL/3+R/vvstlfklESzY=;
 b=ic3aFwAL371+zzR5gmkr/n0UifVPvuIJUJK8LFPm/IXgk/sjfHhHeRMypivM1yysICNPF1TZ8
 xxe9Gcpjv18A51gIRzYy+14mXOdzj5M9qUdHwjyu+mLcCPIFgc8YHZa
X-Developer-Key: i=shyckless@gmail.com; a=ed25519;
 pk=pMtccVGiWES3bV+7YBFuBclkvq2n2HBHQ5azaBrK2lY=
X-Endpoint-Received: by B4 Relay for shyckless@gmail.com/default with
 auth_id=1498
X-Original-From: Suyuan Wang <shyckless@gmail.com>
Reply-To: shyckless@gmail.com

From: Suyuan Wang <stevewong@hust.edu.cn>

arizona_jack_enable_jack_detect() holds a runtime PM reference on
arizona->dev while it sets up jack detection, but
arizona_jack_disable_jack_detect() takes none. When jack detection is
disabled while the chip is idle, arizona->dev is runtime suspended and
its regmap is cache-only, so clearing the IRQ wakes, masking the freed
interrupts and clearing ARIZONA_JD1_ENA and the MICD clamp only update
the register cache. Jack detection and the AoD wake-ups stay enabled in
the hardware, and the MICD reference is also dropped before the last
writes.

Take a runtime PM reference for the whole function, as the enable path
does. If runtime PM is already disabled because the MFD is going away,
pm_runtime_get_sync() fails without resuming and the reference is still
balanced by pm_runtime_put(). arizona_dev_exit() powers the chip down in
that case anyway.

Sashiko pointed this out while reviewing v2.

Fixes: ffcc84b9e814 ("ASoC: arizona-jack: convert into a helper library for codec drivers")
Cc: stable@vger.kernel.org
Reviewed-by: Charles Keepax <ckeepax@opensource.cirrus.com>
Reviewed-by: Hans de Goede <johannes.goede@oss.qualcomm.com>
Co-developed-by: Kaixuan Li <kaixuan.li@ntu.edu.sg>
Signed-off-by: Kaixuan Li <kaixuan.li@ntu.edu.sg>
Signed-off-by: Suyuan Wang <stevewong@hust.edu.cn>
---
 sound/soc/codecs/arizona-jack.c | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/sound/soc/codecs/arizona-jack.c b/sound/soc/codecs/arizona-jack.c
index e549d2eb2897..5e888c40c6e4 100644
--- a/sound/soc/codecs/arizona-jack.c
+++ b/sound/soc/codecs/arizona-jack.c
@@ -1407,6 +1407,9 @@ static int arizona_jack_disable_jack_detect(struct arizona_priv *info)
 		jack_irq_fall = ARIZONA_IRQ_JD_FALL;
 	}
 
+	/* Make sure the writes below reach the hardware, not just the cache */
+	pm_runtime_get_sync(arizona->dev);
+
 	arizona_set_irq_wake(arizona, jack_irq_rise, 0);
 	arizona_set_irq_wake(arizona, jack_irq_fall, 0);
 	arizona_free_irq(arizona, ARIZONA_IRQ_MICDET, info);
@@ -1451,6 +1454,9 @@ static int arizona_jack_disable_jack_detect(struct arizona_priv *info)
 	regmap_update_bits(arizona->regmap, ARIZONA_JACK_DETECT_ANALOGUE,
 			   ARIZONA_JD1_ENA, 0);
 	arizona_clk32k_disable(arizona);
+
+	pm_runtime_put(arizona->dev);
+
 	info->jack = NULL;
 
 	/* Start from scratch if jack detection is enabled again */

-- 
2.34.1



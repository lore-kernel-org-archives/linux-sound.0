Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796728666;
	b=UCjV8Qsg12xYz7m6AVZ3xjukkQ9LpRGIe3DFrrsrPeBvYHWvpsbBuXUPm1dhg7bHC2zI
	 bju+gBHmshwvRQv5oCwK2oPtAyJZvj9dFhFHXRZKpFYI/wZdallQb9GmR31LKRutcBFLd
	 ViD9UtCPHcGjCJ5XDxL0Km5Nw90368Wl6s3qrgVWmBX5ylcQuxkgHv5Xk1GeKpr8YM/Ae
	 Tjsc9rC0+b6zfevDjE5AxKhZKHF7WqOPLvHzbq+FXHPCIM4ka/DPv1j9kwJgPoGExotc+
	 ryMxgMPnvqWKROnlrNtMQTyzcBjbX40vRBHDoEvnecgLYwseAvkA9Pp8l0sArAw2ESw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796728666;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=OSvzmc54lBm616Z0nky7kocQaGOX6NbndD9OjmcUYP4=;
	b=aboz5h1dlqQrr8GCMjRATYRFpprUxlFlvEyTA38PL6Lae+cB3dSitOpv2hzYo/REEMhz
	 zAqLiFtQBMz0GZs6SuUBZOt3UjKy7OhYxctWpGDtL+2MMxZOVs7dtzCGGJNwyoEmeUoRq
	 4BPaXRKs/XtrqHoKpA3fyMvvOmDPTyDgkqBimJ/PcF29dNx5K5QqNxDW5PHnU9Mzi3a8Q
	 1Pr+saF1XsMlq7xrMBLgz26OpJ9qMCcdxcdDTpAzvB4Y9w5Dm74+jrDjJAzEuciKwa9oL
	 NnnuJvDiqJQ2VKIUWC91WzNx3HucbolA3jPiFoXJtbrVJpqmfym+vJkytizfLu7VuWQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rXj4ynix;
	arc=none smtp.remote-ip=209.85.216.53
Received: from mail-pj1-f53.google.com (mail-pj1-f53.google.com [209.85.216.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E2311606A330
	for <linux-sound@vger.kernel.org>; Tue,  8 Dec 2026 11:17:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E2311606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rXj4ynix
Received: by mail-pj1-f53.google.com with SMTP id 98e67ed59e1d1-3b402824d07so2879290a91.1
        for <linux-sound@vger.kernel.org>; Tue, 08 Dec 2026 03:17:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796728665; x=1797333465; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=OSvzmc54lBm616Z0nky7kocQaGOX6NbndD9OjmcUYP4=;
        b=rXj4ynixgKy+EnxkqzC0nFfw+YGTHZgJCLJ3YnxoY/vbLbuFtqEAaOTeEh7dtuXDse
         9rdIZ6VfkjsWTBV+npb9fg42lFc4nXb8/oPNwOdaHgDBXWD4XVzSZk+/1RFak+OICBQx
         E8xjCZYsCmMU3rjK0EBndZOGPmQurLBSQ6J8k+ST8tuDgZ88XuOWrGJSb2egEMdl4P7Z
         ex0DJT+mZ9IrqjIbCelLtf2+SxVSkuBiB/AlRh6SeWVflsZy/6pT92U/GTgq0Qx8/Ov4
         x8leu4om2At6CM/voj/P7qH3nltESWnvjO2jLeJo6+dBZR8bO7Scn3fBWpUdyqQUXHSD
         GmGA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796728665; x=1797333465;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=OSvzmc54lBm616Z0nky7kocQaGOX6NbndD9OjmcUYP4=;
        b=Do8fKLSpeW/RF9eDfn5Rl1TcOAbKB0ztxHBtcTui2lBMZVNXTFt2e/ltnFYf+rTVl2
         uFhtPEEjMVYhzgshYlPJx4AV07GFr0scZyhRT3Mirnoa+tSaCBO44Z2PJrqGeUVzXzIq
         Q8cQ3YTroNAGohTMPqdgFT6aQohQpgZE5xPlJaqX6dxrv6FR7JN3fK7fYlyKN09euGjK
         Gkovq1eewqbujCWeVGP5nCYWcQhMgjCG+j1RclhF1dio1UZEks6bdTkvBkBLwZDDJ+EF
         s9s2+YeTuYXU1ZUhb/XugWkDdeJnkwM4/I8HHM1VCkdU5ZcnlfmMxkwJy3JVXADVYoMv
         H4+A==
X-Forwarded-Encrypted: i=1; AL+hErEeo3nDuqiTx8T5nWu98+kpw6lNn4Kl7djpMmCidN7S71QDhx5RbOsZ68fixvMY/64qsu8eya4MF1W0Dw==@vger.kernel.org
X-Gm-Message-State: AB4q+uH3g9cvt/i9W6Hpd1gStsic/CbilFzq0ns1oNp6JctKu8Y7y4NI
	UCe+u7CR9s24OzJepgqKoL2qkqXuRBxiKaKBshUZA8EyFWjOTWN4Y3Tx
X-Gm-Gg: AZFdTZddgwZk6cXeenpqAQRRI7cAUt2Inbqkyj7cCyQJBUeTkJdGRwYr5bL79vDGQBG
	XLY6OM4pU3XAsc5synnM0xeh47RjMmEl49PDnVHuXtxqgWtVi7wh8cHQjwZOzxrSI3X39x9f4e+
	LYeszkk4qw7b5cqbC1wlqqbyEhgFb8fb2vRnrfGTZ043X0+gpcsGx4n9vTg21pl38JWcOFc8Api
	rwVGR8UAUn6KOYnr6V7Mw+iu4CwX7fKvFnbudg8Hyd/SEgL1U1YcVpy37+3+Id+Pfe4gkNSvb9G
	qXhJfpaGIIsTOD9ViZ7cgk5M5Ccfp5R0fjCpQYDvtOWGhk9lOPAuURbZ3A6zkeTrbP6kYnIRqLa
	YzzegK4gVCbJROEOKQiWEeor53RDK3bvGMFxZQInxgQDrprbNmshNSC6+aeCURxgPP+atyMclYT
	+EfYtoxERyauOIW7NELGT/Hrvsce+ht9T7w0Hu6IM6dyFQOtoDwGFBRs5FVBIj7/LKhxAeCp8Lt
	W7WHKHQDhoY9+yRDvYtmTFA6x7KAtObYF5TOFvdBlh99SAT5KHVsQpN9CmL1lW3LYKrJf66MQh2
	gtxdUb3Zx4LdOQuujW6a+emX5fhMCfOQcT6ohCsVMNTyrdXctmbneaaMN/ymW4E8BJry3fGMI7q
	6ZJrsDyOCAYS/wa5ktu5N3j8Nhi5vRPHjCgSsXG6VRHy52X3Nlm6+czPP0Tu8Hg==
X-Received: by 2002:a17:90b:1d03:b0:3b3:b5b8:1f43 with SMTP id 98e67ed59e1d1-3b5e06a49ddmr13376597a91.62.1796728665240;
        Tue, 08 Dec 2026 03:17:45 -0800 (PST)
Received: from localhost.localdomain (bb121-7-41-33.singnet.com.sg. [121.7.41.33])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8e1aef606bdsm3495432b3a.26.2026.12.08.03.17.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 03:17:44 -0800 (PST)
From: Wong Steve <shyckless@gmail.com>
To: broonie@kernel.org,
	lgirdwood@gmail.com
Cc: hansg@kernel.org,
	cezary.rojewski@intel.com,
	liam.r.girdwood@linux.intel.com,
	peter.ujfalusi@linux.intel.com,
	yung-chuan.liao@linux.intel.com,
	kai.vehmanen@linux.intel.com,
	pierre-louis.bossart@linux.dev,
	perex@perex.cz,
	tiwai@suse.com,
	linux-sound@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 3/4] ASoC: Intel: bytcr_rt5640: Disable jack detection on exit
Date: Tue,  8 Dec 2026 19:17:16 +0800
Message-ID: <20261208111717.1433-4-shyckless@gmail.com>
X-Mailer: git-send-email 2.55.0.windows.5
In-Reply-To: <20261208111717.1433-1-shyckless@gmail.com>
References: <20261208111717.1433-1-shyckless@gmail.com>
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

From: Suyuan Wang <stevewong@hust.edu.cn>

When a jack-detect source is configured, byt_rt5640_init() enables jack
detection on the codec with snd_soc_component_set_jack(). The driver
clears the jack again on suspend, but not in its exit callback. The ASoC
core used to call set_jack(NULL) when removing a component, until
commit 7db53c21b1c3 ("ASoC: core: Remove invalid
snd_soc_component_set_jack call"). Since then the machine driver has to
do it.

Without it, the rt5640 keeps its jack interrupt and work running and
reports to priv->jack after the card is unbound, when the snd_jack
behind it has been freed, and after the machine driver is unbound, when
priv->jack and priv->jack_data have been freed.

Clear the jack in the exit callback, under the same condition as in
byt_rt5640_init().

Fixes: 7db53c21b1c3 ("ASoC: core: Remove invalid snd_soc_component_set_jack call")
Cc: stable@vger.kernel.org
Suggested-by: Hans de Goede <hansg@kernel.org>
Co-developed-by: Kaixuan Li <kaixuan.li@ntu.edu.sg>
Signed-off-by: Kaixuan Li <kaixuan.li@ntu.edu.sg>
Signed-off-by: Suyuan Wang <stevewong@hust.edu.cn>
---
 sound/soc/intel/boards/bytcr_rt5640.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/sound/soc/intel/boards/bytcr_rt5640.c b/sound/soc/intel/boards/bytcr_rt5640.c
index 623d98f382ae..bb2db8cda601 100644
--- a/sound/soc/intel/boards/bytcr_rt5640.c
+++ b/sound/soc/intel/boards/bytcr_rt5640.c
@@ -1502,9 +1502,13 @@ static int byt_rt5640_init(struct snd_soc_pcm_runtime *runtime)
 
 static void byt_rt5640_exit(struct snd_soc_pcm_runtime *runtime)
 {
+	struct snd_soc_component *component = snd_soc_rtd_to_codec(runtime, 0)->component;
 	struct snd_soc_card *card = runtime->card;
 	struct byt_rt5640_private *priv = snd_soc_card_get_drvdata(card);
 
+	if (BYT_RT5640_JDSRC(byt_rt5640_quirk))
+		snd_soc_component_set_jack(component, NULL, NULL);
+
 	if (byt_rt5640_quirk & BYT_RT5640_JD_HP_ELITEP_1000G2) {
 		snd_soc_jack_free_gpios(&priv->jack2, 1, &rt5640_jack2_gpio);
 		snd_soc_jack_free_gpios(&priv->jack, 1, &rt5640_jack_gpio);
-- 
2.55.0.windows.5


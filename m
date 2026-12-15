Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797374456;
	b=y4YIVJivUfMLPiDqjVMXGftN7mwbECM3LjeDqHLjdaqdrM+3FUPdmRpgUGTUjUjPJXxK
	 rbkt5RGvLTPp5MPkyQKOvHAHnPDG0y//FlSUsUMdSDKE+1bsJMmXAfz7y8PhTK5/VKxsZ
	 CVu7eIuBnYErweFSb+rzqEiFH5xfCbskkDdpEnseXjvEquYBHppbN7JGbwxwleMCNWvlf
	 2SpLqOkjYAwKzc7pro0WbLqruVAudLb3gXwlF8JLgbKYXn5MOBM2K6uhirYuVL1XPG0wJ
	 8BuSepf42bqFVl4XRdXuZN7jJsUDwQxyhv+NbreqCrCyYQs2nk54LDtCf9PbH2kBd0w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797374456;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:Mime-Version:
	 X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=54LgmuyRp1qNf6ynYzBzLedGKmy32YS95DdOIYchk8M=;
	b=mMWTHjiWM675CWX+GMBXmZEfdU6GzkZPQof1D+BDj6+LknfNApAXYdP28zCdQsGcPN5v
	 Lsy1LJaltKpWAWW3W7grLCrnbY/SnFBkagqai4M+S2fLPd+tCZcC04oMYIRIayEmf1MbV
	 GjtBI8Yn9ep1bkC/EH73+ZeMXGTtaL6U7dli2vsjVmLc9oeDhP9ts//16vDhAFrAb0Ihx
	 1f0+5WIXadbGtP5AB2UI0iTRepR/vUWXJt9lgnyqP7jkOGi4aX8awH2UKaWWj3GF4pqpM
	 qMD0SalKvySVEWOi3pThCJWxTnhs/HMpPC8cCzG4tB61yk9riwlrDFDojEu6QUvNppw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=K0N8fuCJ;
	arc=none smtp.remote-ip=74.125.82.72
Received: from mail-dl1-f72.google.com (mail-dl1-f72.google.com [74.125.82.72])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D2C07606A334
	for <linux-sound@vger.kernel.org>; Tue, 15 Dec 2026 22:40:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D2C07606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=K0N8fuCJ
Received: by mail-dl1-f72.google.com with SMTP id a92af1059eb24-1383723dfddso1423123c88.0
        for <linux-sound@vger.kernel.org>; Tue, 15 Dec 2026 14:40:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797374455; x=1797979255; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=54LgmuyRp1qNf6ynYzBzLedGKmy32YS95DdOIYchk8M=;
        b=K0N8fuCJsnmJVO7szSiCrDnXlom4UGik06Kl106uKrYPBH98aF8teNjVAyD2HUzJa3
         FveXlz8xDYRY/NBCH2iIO5QOCUWGdaFuSbQSOznlds2gv2JL56qHSPETtf0YxDjp/Vko
         VBLRHiatcZoLI0ri/gh/ns9+uO7rjRxX+dHu7tGacbTWRX/LZ8J9TgnC/54oP+76zG7n
         +uadN589h4ehQ9SUiQwl5wPJ8jMJ+mbR2FBFgNXEb5lgaAVYz6PyTpzcWZ2SEJnf3zmy
         xHhVBn57GWkknYhqCUBwa8JmuFrFkI3wKsonhnmEMlJE8Oyw9qafO5re3T2AX/DswZJY
         wDXw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797374455; x=1797979255;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=54LgmuyRp1qNf6ynYzBzLedGKmy32YS95DdOIYchk8M=;
        b=ie0zV/m+EZXnlXgRHzQIpk/nytfoiXDi1kcEElcE6stgs36tq2j76uBQ98SDWsO1oq
         kulKYm6J3MyjFedGQDcFyW6lRVpzfOIQ8g9mZym7VccNCHYP/gX1ptR0CCDPrxMF2I0+
         TU8w16sxZudM8OVImbdNGYU5YTpeG/2zX7A3JkHXDMJf+e/NYFgnT5pQnyWx7QB8YYTv
         KVkBaKKN8wdAvyl7ZLXy9Rt8+qP4LyoQwwv5e6HLummBOghbZkbXWUxYNuY51BshL7rq
         iWFkFWMy5Rkpb2FHZCqjKomzRMI0bdfvEoin8KI9NFTBl/TApvmU5TJwtFBGbnZXKLZM
         +Zfg==
X-Forwarded-Encrypted: i=1; AL+hErG+zhfWKSo2Ztbn7WXHRqvEvYZqyPc8YF/0wZkkazXhctxMxFBIzJDhFU/KOwBwLpUKAXHSxvGnJOv/sQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uHX436RP+Haz+eUsSJFLOCDTbSFOPpaMiA45kAAR5f7Bx7nqiBx
	jptywbV/UuQ0kGkQypA9hSLkan5zTNRpktOQaVgF3Ks94PS1DIZlbaZ56KZ47fX76R1AUwLbs2H
	gmG1D9CnEQQ==
X-Received: from dlgt2-n2.prod.google.com ([2002:a05:701a:cbc2:20b0:1b6:1b93:182a])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:701a:cb88:20b0:1b7:732f:f18
 with SMTP id a92af1059eb24-1b8ebfe4908mr214978c88.11.1797374454683; Tue, 15
 Dec 2026 14:40:54 -0800 (PST)
Date: Tue, 15 Dec 2026 14:40:51 -0800
X-Mailing-List: linux-sound@vger.kernel.org
List-Id: <linux-sound.vger.kernel.org>
List-Post: <mailto:linux-sound@vger.kernel.org>
List-Help: <mailto:linux-sound+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sound+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sound+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sound+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
X-Mailer: git-send-email 2.98.0.rc1.278.g4ba0cf19fe-goog
Message-ID: <20261215224051.2181247-1-irogers@google.com>
Subject: [PATCH] ASoC: rockchip: rk3288-hdmi-analog: Set .owner = THIS_MODULE
 in snd_soc_card
From: Ian Rogers <irogers@google.com>
To: Mark Brown <broonie@kernel.org>, Liam Girdwood <lgirdwood@gmail.com>
Cc: Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>, Heiko Stuebner <heiko@sntech.de>, 
	Romain Perier <romain.perier@collabora.com>, linux-sound@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, linux-rockchip@lists.infradead.org, 
	linux-kernel@vger.kernel.org, Ian Rogers <irogers@google.com>
Content-Type: text/plain; charset="UTF-8"

snd_soc_bind_card() passes card->owner to snd_card_new(), which
triggers WARN_ON(IS_MODULE(CONFIG_SND) && !module) and stores NULL in
card->module. Subsequent control and PCM open paths call
try_module_get(card->module), failing to pin the modular machine driver
while audio devices are open.

Set .owner = THIS_MODULE in snd_soc_card_rk to match the other Rockchip
ASoC machine drivers.

Fixes: eaae2ea73593 ("ASoC: rockchip: Add machine driver for RK3288 boards that use analog/HDMI")
Signed-off-by: Ian Rogers <irogers@google.com>
---
 sound/soc/rockchip/rk3288_hdmi_analog.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/sound/soc/rockchip/rk3288_hdmi_analog.c b/sound/soc/rockchip/rk3288_hdmi_analog.c
index c6b0218a6b6a..036bb958acd2 100644
--- a/sound/soc/rockchip/rk3288_hdmi_analog.c
+++ b/sound/soc/rockchip/rk3288_hdmi_analog.c
@@ -155,6 +155,7 @@ static struct snd_soc_dai_link rk_dailink = {
 
 static struct snd_soc_card snd_soc_card_rk = {
 	.name = "ROCKCHIP-I2S",
+	.owner = THIS_MODULE,
 	.dai_link = &rk_dailink,
 	.num_links = 1,
 	.num_aux_devs = 0,

base-commit: 0c2bc7e77f8a46125d6da37a048612fe7dd4be24
-- 
2.98.0.rc1.278.g4ba0cf19fe-goog


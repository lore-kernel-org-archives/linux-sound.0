Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.231.139
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797361469;
	b=w5nRVcbSMEUaK9ZhO15cNKD3HcyEBX8c6eFrEhcuKvhKj6kMrauVHtszLzfIWJudsLUU
	 4VMlnAG/G42zFkSowR0mqZ/Lch5nqqWlwk9XtcI8AeZ7Th3KyRp8PWmsOXjGULMCi448R
	 LmQ4yVPBadJhx+cNsWi8ivSkK3V4A3Y7r/LzKjGYV0Lo9FUUFzXAyvv81ittUmu4yUkwc
	 m73iLYyTYECGfqn3PPIUS6JW6jGVzekatll8/Em0D694I7GfBQvV8wHZBCD4nUZVW6wl/
	 W0B9ojdf99oyi/S/kDBC1dQJRvwlHT2vWV5h8ezd7fmrrYxd4XadCwqNIMDltmAsnEw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797361469;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=tY2TJnEdBxMyTPdYooaHWE4mea2FSLaO3JHIkmIy8LE=;
	b=CxWMrIXI1jBcNql4CJDPFmrXv1Mv3NW2P2brHUl4euqqw42Fkzx8QXIVuxNsJzAeTGQQ
	 nsOOviChgLcb8B/BSROJ9oE90Qcac/yFAeMqJwYG/ITQIfv8L9K+WJcKHDMJGeXdip5O7
	 a0grvINwfOeubNW5J2zDj1fsBjHYRhqzudQmCV+UTgCjNDEZXF8HLOl2Np6zH6cEeIYk9
	 pQ6WxcU7+gM8oAR620zjC+8fPfv8VOEDp4y06d7JwHn8EztYUl74BZnAFvgR6UwyweLfW
	 rf/DI7ChJ7wkiUfL+YmrwHFed85X3CG5iBDNUETG3BqpKDT6UBPEbxYcqFnMQJVWJlQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nUim1aqZ;
	arc=none smtp.remote-ip=74.125.231.139
Received: from mail-oo2-f11.google.com (mail-oo2-f11.google.com [74.125.231.139])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 74A91606A31F
	for <linux-sound@vger.kernel.org>; Tue, 15 Dec 2026 19:04:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 74A91606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nUim1aqZ
Received: by mail-oo2-f11.google.com with SMTP id 006d021491bc7-71b9fb2b4beso304430eaf.1
        for <linux-sound@vger.kernel.org>; Tue, 15 Dec 2026 11:04:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797361468; x=1797966268; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=tY2TJnEdBxMyTPdYooaHWE4mea2FSLaO3JHIkmIy8LE=;
        b=nUim1aqZCY8EHVi8n6O6a3zTwvjNwbdNExP2xz6kK8h3J8+OpIy8xnQ2cz28a9ps/D
         TIlaYrkQIpABBdHNqiWHk6f4ZshabOsP5luAyi9G/kaEIreYu6VRgOhIDS+lk3haxZFV
         y5mBq3K1U38lLqI8yr5qgy7Wy0UVEkHnYJ5KCI0/gKMwyXZ0wejPOcP1RyaZPe1oI1dV
         JtCwyvK2vz7VK+5woZehvh1Hxi+JFooIULxyLAYGu+UUNkaWe4Xiw30dbvFzQ8rHjvew
         9urjFHmRzlrhNAcRuiiALQy+s6C6YjIszma+d1jJdISvPN5L3uWrRvKJ2C4ESE7X2yUQ
         xzQA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797361468; x=1797966268;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=tY2TJnEdBxMyTPdYooaHWE4mea2FSLaO3JHIkmIy8LE=;
        b=o6wE+C46nFNPJjwOtbKZMJb2ai9kvfYtD7PN+Jmw63LahKYPFbFruh4Ac181gxX815
         uLg06KrZB7ITSEYoKEfAgF13450tktLEk9RoiVDnyUUPASafPwVAe0u6p0Hd6mjF+CbV
         nLjzweivUrz6lEemz7gVnMUdXNkser548Buso72Va8zy97q9VCYhZnwmnY8ddj+9KHEo
         xIVd+iKlSRItEFWN/J7phVdKDPJe+Y7ZvW9E4S/BbbPQBl7Jo02bKZvoY7WalWrqGvlm
         FzrQcRrTQvtI2D01L/QvxVGVLIig8qL2hfPclfOmK8LB7bqdJvdLMYeq725EChayTfjJ
         lkBA==
X-Gm-Message-State: AB4q+uEIMr09jzi0MZmQKAOrU9Rb7nMCD7XmSf2LRAEgXs0sWEW0Dr8a
	fIO+gfJZGZva3GoKPAaHgjp1N+qhbAgACYQ3HoyaqjAOuSU9jon244bFLj3CXhMg
X-Gm-Gg: AZFdTZchR96zC+QmrgCv6nxXVMHCVNKVfs3+n9MmZNUEXx/9O77HfMxAxtxCIALGVxq
	ymOHaeIvESe4B5KanpKtYy7Y12vpVZh+Ehy9ISxwpEwHrWDdAr9wUvZAHolwh9snbXEI558vcj2
	R8bLgIwBUz+/vFX+ynRAAvMYbsCSRuscXFO3OtoSYJrFl0+VPv7T65P4geKgvxWGVDlbdvRo8TX
	c4ZhwiP+XT5lBswr0gdmXYiZHztJQV9XCTMqNUU/EeEVIYJQOOFQPwOnGyUCHjslEc7mx7Y7hhG
	iP+SoOtOslSeV+BedBtFUoSlK2YqtfdFrnlQpZEbEMVMgdT3xF4fiZWppCatG/GgCs4OYL1mseD
	s+rscDtETT8uRAktAYISFW5odkJQSmqVhziTuO6y3d5+6QFCx/RsN/rF5KSeto30TpF+7ObuC0v
	cwb6muRr+TxFGX43yveUmBQgfMid6Xxjm3vSz/FXsajP9zZ6K07Vdn2/ql66QJb1IHFelghyL3n
	NWLQxVUGIVc8Xit43ri/+WTT8ToGIMy1Lwno7p1wlKCDdaYAEaf4qUI7g6ewQ9KWqxaUqk9VQ+g
	Bt8z57gzJ888EJF6PlySLf6ZaSUAByqOyOnl6DZkS6RrkB88ezD0uCXMQlEXTPqTc62YCSihBwB
	Y
X-Received: by 2002:a05:6820:2303:b0:71c:5a3c:7d35 with SMTP id 006d021491bc7-71f6a12a727mr13607eaf.71.1797361467767;
        Tue, 15 Dec 2026 11:04:27 -0800 (PST)
Received: from Xinshengs-MBP ([129.79.197.194])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-71dfa2f2e70sm2452894eaf.12.2026.12.15.11.04.27
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Tue, 15 Dec 2026 11:04:27 -0800 (PST)
From: Xinsheng Zhu <xinsheng.zhu.ny@gmail.com>
To: linux-sound@vger.kernel.org
Cc: cychiang@chromium.org,
	tzungbi@kernel.org,
	groeck@chromium.org,
	lgirdwood@gmail.com,
	broonie@kernel.org,
	perex@perex.cz,
	tiwai@suse.com,
	bleung@chromium.org,
	eballetbo@kernel.org,
	chrome-platform@lists.linux.dev
Subject: [PATCH] ASoC: cros_ec_codec: fix notifier cleanup on probe failure
Date: Tue, 15 Dec 2026 14:04:19 -0500
Message-ID: <20261215190419.4740-1-xinsheng.zhu.ny@gmail.com>
X-Mailer: git-send-email 2.54.0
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

wov_probe() registers the EC event notifier before mapping shared
memory and calling dmic_probe(). If any of these operations fails,
the notifier remains registered.

The ASoC core does not call the component's remove callback when
its probe callback fails.

Since the notifier callback wov_host_event() can schedule
wov_copy_work, unregister the notifier and cancel the delayed
work synchronously before returning the error.

Fixes: b6bc07d4360d ("ASoC: cros_ec_codec: support WoV")
Signed-off-by: Xinsheng Zhu <xinsheng.zhu.ny@gmail.com>
---
 sound/soc/codecs/cros_ec_codec.c | 24 +++++++++++++++++++-----
 1 file changed, 19 insertions(+), 5 deletions(-)

diff --git a/sound/soc/codecs/cros_ec_codec.c b/sound/soc/codecs/cros_ec_codec.c
index b6f7016a324a..72ce8e043497 100644
--- a/sound/soc/codecs/cros_ec_codec.c
+++ b/sound/soc/codecs/cros_ec_codec.c
@@ -849,8 +849,10 @@ static int wov_probe(struct snd_soc_component *component)
 				EC_CODEC_SHM_ID_WOV_LANG,
 				&priv->wov_lang_shm_len,
 				&priv->wov_lang_shm_type);
-		if (!priv->wov_lang_shm_p)
-			return -EFAULT;
+		if (!priv->wov_lang_shm_p) {
+			ret = -EFAULT;
+			goto err_unregister;
+		}
 	}
 
 	if (ec_codec_capable(priv, EC_CODEC_CAP_WOV_AUDIO_SHM)) {
@@ -858,11 +860,23 @@ static int wov_probe(struct snd_soc_component *component)
 				EC_CODEC_SHM_ID_WOV_AUDIO,
 				&priv->wov_audio_shm_len,
 				&priv->wov_audio_shm_type);
-		if (!priv->wov_audio_shm_p)
-			return -EFAULT;
+		if (!priv->wov_audio_shm_p) {
+			ret = -EFAULT;
+			goto err_unregister;
+		}
 	}
 
-	return dmic_probe(component);
+	ret = dmic_probe(component);
+	if (ret)
+		goto err_unregister;
+
+	return 0;
+
+err_unregister:
+	blocking_notifier_chain_unregister(
+		&priv->ec_device->event_notifier, &priv->wov_notifier);
+	cancel_delayed_work_sync(&priv->wov_copy_work);
+	return ret;
 }
 
 static void wov_remove(struct snd_soc_component *component)

base-commit: 5e7dfc812a9e2ad339e76653347242efef077f86
-- 
2.54.0 (Apple Git-157)


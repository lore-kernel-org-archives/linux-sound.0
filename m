Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.224.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797377701;
	b=z+t7GTdITgPTh2hB4W3hAuksZ0Wss7Mw3M3NWvERm2xj6HFSpwrhGROA0lxbRXu5SL4n
	 j1KSFySISBR7F9aDI0/i+5CwbXEqMIxmos5ULnQBhMye7Cx5Sc5KBQ9osWtavYAzaVPCD
	 8X6jUtoTPtSRTZKtUBWurhI8fU9h0n4tT7C/Eql5oPAvZbXCMue0cdDTxNWCudjbJ9YJd
	 RJZoNifRlccIQV7upm9Cwq3AL0slwhnCfUQEF4chmVdJuVF3k4hg5m9RSKIkuWDEyEFHe
	 swE1Opuw8vgP5mk/mp2b+Fz5sOTBKyD2ZiLG+XJbp2VHHwaqWsp9rPPGMoLgUaym7iw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797377701;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=WNyQaYQ5ACQk/i+xk+IXsmnNNqQdnt/bgDFLuKI0D5s=;
	b=o4QRj3hYH5j9lBjkjWTxDPb1+zFCMXVg+sK/K+Bz28h8OKrE1oFHS6mXTbhnKKqI3t2K
	 K/zJWTFnEdAdkmEvP75L9Xdn9LoctPHlDznVaTL3y+tYw0inI6Ub979gJFwv5ZJX63V3/
	 F281s6QfB55LbA/K0aQP1B/NbgUb9gaMWE3EaAU9TK/aKVMstnij8NP1kQTsN5DUW9eQP
	 O4Cz2RIN76BeRiEHpZdLrSS2uxxX+/9toc+cVFWluIHXcS0MBUzfbM2g6nN2gUbGGwV7m
	 gDsf3OV2AXJNfg3C6h14hdMZRrhHqofcGkER+76U4fDQMYLGX3dX6WybZsydpDB83eg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Nzx6oe1A;
	arc=none smtp.remote-ip=74.125.224.131
Received: from mail-yx2-f3.google.com (mail-yx2-f3.google.com [74.125.224.131])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A16B8606A31F
	for <linux-sound@vger.kernel.org>; Tue, 15 Dec 2026 23:35:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A16B8606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Nzx6oe1A
Received: by mail-yx2-f3.google.com with SMTP id 956f58d0204a3-67dadb25d08so439842d50.0
        for <linux-sound@vger.kernel.org>; Tue, 15 Dec 2026 15:35:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797377699; x=1797982499; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=WNyQaYQ5ACQk/i+xk+IXsmnNNqQdnt/bgDFLuKI0D5s=;
        b=Nzx6oe1AnPs7q6bKZdnKtwJAH0xjJCzcQeSs8q+elhHQffGowWkKUqaZssgJRs9D5V
         FSYQkiUFvH9oGBPXjMVKzjuaMIQoN40P4chrocip/tc+Abd9wPj5sx4T037vHZMLDf6b
         zxA88msTCF1JWA+LzZxbA+tEd2bit1neJvRHQNVc1l6E/+xQoma5pYpk0hFnVa9WxlWz
         w36C9c4509D7l1YiTAwICwaspsqca6jFIF4QkbcFFga3sD54kLU4VKCNSF7NgzEVxt4r
         qh6g42wMTjLI+G79rPSkNUDVvgg8Oo59NTFXaPeLxFawsgCPGWjDIMuKL1kk37wCgafq
         LdwA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797377699; x=1797982499;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=WNyQaYQ5ACQk/i+xk+IXsmnNNqQdnt/bgDFLuKI0D5s=;
        b=mwIPqRf9tYPbgNu2d9e2ZgSQUkE6om1mrU1iVfjBUe0UkhDHOTsnm/ji4EGHODu/d9
         qOj1wKqqHT533JwzJHkXTWbB/DfE43oe7RlCg3wdOY9ls1ZrN2ps4jyHhvZBQxrFX0oE
         zpy8laAmShDSFlWnhefMLZpwSXrOnvEK3UVCgwoLFj5jqCwId0egkBCZMtiSP/7Dpe8x
         dLgJI/1SLK1KUboDoTTxIj2aEf0z4Ljp/ajmF6yG3MfFBVdGLEpKs4iWD+651npD3/iy
         yCrKcX0jR3HTH51QPHF2OVvk5TE8LQhqzrq2zRGR0z5PYWMjePBLjvQZylitnL5bcg3u
         tVMA==
X-Gm-Message-State: AB4q+uGsaMQDpYWLVADkACDvujRBwFakJwjMhVbBZipqEmLiCdZ+PXmQ
	r3K35oUbpo+N53NRIsik7u8myjw1PPu+opPT/uAsCUmuKEqxI6aBaMmc3ePKf1p4
X-Gm-Gg: AZFdTZeLHdbEqo9zb5Eq/CrVb7OD1kcMTXrOM0CFZ3lVayGWjdyYvP+byNUjG3/ve1T
	5Wb8kVvk8BFX9SJcT/v2o1S0TOF0uRQJ4/x+DUskG0ynGBOW6fghwvcK7Ko/vybUrfP3Ho8LRwb
	ly25MwsyFzZQOSRmUi7OxtGJM8wtuTOvaV2Vn4NKmyOCQm7XrI9th9dkBMS8nuyyY2atCOCVpQZ
	IVqjn4DJ6257O7C/pVlkN8TXet+yQaKfuB/+3cTYk2P0YqvRQ2Kna30baeFLZ8VV1F8K49iIS83
	v0p0BxV645q8taCGaZWpcv288pIWpGNpdOc6mDMrCYWYtmx3X/k0D9rb7l1OEf0hPHGHJnmqtAB
	CUoi2jhpIERWt1WtgyvCXhZlO3lYzubMaNnxvzQWNCsO0HR7JYBk/PSFhOitnBkrcGBJuNWsfPT
	NC3UsMLD8SRg7KlgoER8Rj5AdI9PQjFoD1qOuXWMeXnrUwmlDoV6RaGAQ5+KsjzTrJoeRzcDrn+
	apAvv/X2tNvpvFHT/GIjjQ2xvOndSi24La/Idd+AtKqUpaWpHC41Wh6okWjkujfhI2bpT/EHUB1
	AA7rsFMQUNLYFOYygO/CBwFQUQHqmKt2/EvQYXaZJvnJ3/4cuBwvk7IMjybvaBiAEzGdSjD/dD1
	pmQlwmS1gJFc7S+V+SBw3Ghp7YugcKmZ6sXzgB4qtGFg4mFYizw==
X-Received: by 2002:a05:690c:f88:b0:8a7:6a41:12db with SMTP id 00721157ae682-8b7bedb314cmr1134667b3.7.1797377699462;
        Tue, 15 Dec 2026 15:34:59 -0800 (PST)
Received: from Xinshengs-MBP.attlocal.net ([2600:1702:7d20:7d20:5497:db8b:7c46:96c9])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b7a8356050sm16355787b3.1.2026.12.15.15.34.58
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Tue, 15 Dec 2026 15:34:58 -0800 (PST)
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
	chrome-platform@lists.linux.dev
Subject: [PATCH] ASoC: cros_ec_codec: cancel delayed work on removal
Date: Tue, 15 Dec 2026 18:34:39 -0500
Message-ID: <20261215233439.64358-1-xinsheng.zhu.ny@gmail.com>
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

The EC event notifier callback wov_host_event() can schedule
wov_copy_work. However, wov_remove() only unregisters the notifier
without cancelling any outstanding delayed work.

Cancel the delayed work synchronously after unregistering the
notifier to ensure that it is no longer pending or running when
the component is removed.

Fixes: b6bc07d4360d ("ASoC: cros_ec_codec: support WoV")
Signed-off-by: Xinsheng Zhu <xinsheng.zhu.ny@gmail.com>
---
 sound/soc/codecs/cros_ec_codec.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/sound/soc/codecs/cros_ec_codec.c b/sound/soc/codecs/cros_ec_codec.c
index b6f7016a324a..2e3cdacb2ba8 100644
--- a/sound/soc/codecs/cros_ec_codec.c
+++ b/sound/soc/codecs/cros_ec_codec.c
@@ -872,6 +872,7 @@ static void wov_remove(struct snd_soc_component *component)
 
 	blocking_notifier_chain_unregister(
 			&priv->ec_device->event_notifier, &priv->wov_notifier);
+	cancel_delayed_work_sync(&priv->wov_copy_work);
 }
 
 static int wov_pcm_open(struct snd_soc_component *component,

base-commit: 5e7dfc812a9e2ad339e76653347242efef077f86
-- 
2.54.0 (Apple Git-157)


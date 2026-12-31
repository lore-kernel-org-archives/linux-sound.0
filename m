Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798690486;
	b=FPSeZx6OUgr2qOMcAWql/n8GogA9ThUy5tkgBVycewQDuJ2IlSVLKJxESevqg7NlcRFF
	 9YGmN9AzweAiLco9juM+8Y14HaiFGzwmtEJHIeAL/5ww1PeQoPUMq7agB35BOBBj7NRWm
	 yu3FgJkpQa+LgYQPzRCqfgbMeFlZEbzFrHD1lNAdWuJWyN2tE2xZ25Y3aVXoOWQUboU/W
	 RJhoNvID8fJjNfeRpTXKLwYdXAon2WPqbJGiZQFxMa8RXvr45EAde1ltAUA5WRHNGcDIj
	 4ltJjOq7nXTOJswW3pLbhbUUo9HGuV/jrMGOZYvAAYdhoHLfVsIK2epH5Tc2qP2q8UA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798690486;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ZOTwhPqdhybTDtIFbfllwk1KEmnzU5ytIGxLgYMeiGI=;
	b=gKMtnrk4JAlA/lZv92DXO7pyIb2aTsqffaKlm0J9KUswJamOg3dYh9auWochNB2nBF+C
	 F5Z42Cchg0guq6do0u3cFeU1n+Me6aTslDvYVGCrCfwA64fheicLoaYVA1qqmWd3Y3Crj
	 +Ytk4fgk8ypBgvVw+MpuZvjtgFm6/zcTyhW2kjZ9bF4Q5dFxpD+H/RgBNtHjNYDcvi51h
	 90+82htCp76ymzNAKV1Mq34qXfqL43gqgS5GnQaRKcOAdQTBUNe223sZmkL8K/skmdiF8
	 sbQbzF6F5ljBcVmuqq2dliOIbSdGvdnjs7QlCMMi9+ecGMqUpHLpY+5Qrpyi3j3ixVg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chromium.org;
	spf=pass smtp.mailfrom=chromium.org;
	dkim=pass header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=CrP4frVl;
	arc=none smtp.remote-ip=209.85.214.176
Received: from mail-pl1-f176.google.com (mail-pl1-f176.google.com [209.85.214.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 95B07606A31F
	for <linux-sound@vger.kernel.org>; Thu, 31 Dec 2026 04:14:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 95B07606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=chromium.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chromium.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=CrP4frVl
Received: by mail-pl1-f176.google.com with SMTP id d9443c01a7336-2f76bb5e893so67050285ad.2
        for <linux-sound@vger.kernel.org>; Wed, 30 Dec 2026 20:14:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chromium.org; s=google; t=1798690485; x=1799295285; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ZOTwhPqdhybTDtIFbfllwk1KEmnzU5ytIGxLgYMeiGI=;
        b=CrP4frVlWhPnqnTj8ggV5VYcIjjMBD+3RmwqGqWEW0CrPAixCI4iu8iYx7r/0Hrbdd
         UFtfyszfvsVL0yi3cYV+UaonDk2Y/JhpZ1/Q8KPMnmkU67vECUWb1QLCQK+mLeNPbWPh
         FV+hbFRjV5h9nMFAe99uEuC5RcBnYffqDQAQ4=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798690485; x=1799295285;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ZOTwhPqdhybTDtIFbfllwk1KEmnzU5ytIGxLgYMeiGI=;
        b=09vrTdcYgAhJ0TZvAx+1fcufTVEwreTAmPb9W8F4Svmtm5qpl7ijmlENvqkuqDp3b+
         9b8VWD2lOrLwAqfnmFMmXiJN29u/5MiJD5tfbb188eJLkycgrnZxVE+JE8ErwhMTv8PD
         Fa3H5s1AW9UvgvZdbUeqy/zvB2iKMegsnUega79W/QbDVCQvK0znYB/pzwFrnAuw9029
         Y7qjtDHbi76LivGbZ6kpUB6C2XVR4UPSde4v/a5ibN6eT2QldHu4WYYwTOzhnRCnq3FU
         jvty0dchUIcrtqrFHBBHLOhU0qsFpm2k8XE7JwcEvQ/gS6x+aGUaHx9sAOOeb9+vc/0X
         iKUQ==
X-Forwarded-Encrypted: i=1; AL+hErFWJ6Gp5HuF+e3xw8mpcHM6eCl+aHPW50vrIRnnH4bdceUIpngnn1ys6yUKEUnXaEWGNhW7Rls5tjSwpw==@vger.kernel.org
X-Gm-Message-State: AB4q+uGEj7YLLoS3wT/INB7+3zUCKI7f9TB4ql3SU6uXKElnw6qT0TIo
	AaSTD4YJqBpkuEcKFk1PTnigFB5uYoJ7K+tuH7t7NXCalvdvo5gKLtF6xjriIzuXqg==
X-Gm-Gg: AZFdTZf5SyxWvol9Vl0i8Sh2fFmKPbF0vbD+jrCz04mHe1MD6dPZnVBWo/oZkM1wCHl
	6R2ejOUFBxtS0VbW3b5LH3ZBPlLl2AJuctodZo98t8lFEZqkA5T3cQ595rA5bG1AGGQqI4NKSS7
	JigG+MD8V2qs6zOeZjRe/uZDR7v5sNL87N1s3a9HtqH7FIsc/zM26iiEpyzTSkssUdx/FXB6Qdk
	20EeaLtW22Za67/JizrNT+NR9L2k1k6IVeMLxKYw+gq4g1ljcNBAMh4+2gvHS+CM09NEXfggS2v
	2RvfCeynuC/58Pg640YIMKUtD/MZYmp+lsAP44BLXMeNLizSVmrqgAKxEn/bD2rTM0YU53paKbG
	e/VkleWSFTwYes6CLE0NGujCirRo3EsynbZDsK87dhVqfyj1ipLpQSSniViJ39+U657VRQCnDPd
	MW5QItD6YlzqTUT9IllQK9AiKdKzCNlwXzMoYW76ohecynZTkHPLRc1onHVKdK/S/Zf5Qb2UMJ0
	wLbpMx5gJom6f+ujp1M1Elr+NhIRaA//hHOku2mQS1eBsFdudNiozcLid2zas+awnKUu8mUkVpL
	+qFFvOa7sJUjd2OC7WWdcvX7X5dHuEkfqnI6r3qfDn2Soa98E5+kn+rNKdrZIXjW/5rttqOc83q
	PB8vA
X-Received: by 2002:a17:90b:33c9:b0:3bb:730b:45bb with SMTP id 98e67ed59e1d1-3bbbb499e85mr21982644a91.39.1798690484910;
        Wed, 30 Dec 2026 20:14:44 -0800 (PST)
Received: from localhost ([2a00:79e0:203d:7:6a86:ed2b:f73c:f60])
        by smtp.gmail.com with UTF8SMTPSA id 98e67ed59e1d1-3bc659bf16fsm12248369a91.4.2026.12.30.20.14.42
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 30 Dec 2026 20:14:44 -0800 (PST)
From: Chen-Yu Tsai <wenst@chromium.org>
To: Liam Girdwood <lgirdwood@gmail.com>,
	Mark Brown <broonie@kernel.org>,
	linux-sound@vger.kernel.org
Cc: Chen-Yu Tsai <wenst@chromium.org>,
	Jaroslav Kysela <perex@perex.cz>,
	Takashi Iwai <tiwai@suse.com>,
	Jerome Brunet <jbrunet@baylibre.com>,
	Lin Tzu Yang <rongh7426@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH 1/2] ASoC: hdmi-codec: Clear jack on component remove
Date: Thu, 31 Dec 2026 12:13:18 +0800
Message-ID: <20261231041320.615640-2-wenst@chromium.org>
X-Mailer: git-send-email 2.98.0.rc2.307.g244b56dba8-goog
In-Reply-To: <20261231041320.615640-1-wenst@chromium.org>
References: <20261231041320.615640-1-wenst@chromium.org>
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

Commit 15be353d55f9 ("ASoC: hdmi-codec: register hpd callback on
component probe") moved hook_plugged_cb() registration into the component
probe function, which runs before machine drivers pass the jack pointer
with snd_soc_component_set_jack() from dai_link->init(). However, the
component remove function only unhooks plugged_cb and leaves hcp->jack
pointing to the previous sound card's struct snd_soc_jack.

If the ASoC machine driver is unbound, and then the HDMI jack state
changes, when the driver is rebound, hdmi_codec_jack_report() passes the
stale jack pointer to snd_soc_jack_report() before dai_link->init() has
had a chance to update the pointer. This causes a use-after-free kernel
oops. Note that almost all machine drivers using hdmi-codec rely on
component teardown rather than explicitly clearing the jack from
dai_link->exit().

Clear hcp->jack to NULL in hdmi_remove() after unhooking plugged_cb.

Reproduced the crash on an MT8173 Hana Chromebook (mtk-rt5650 / mtk_hdmi)
by unbinding the sound card, unplugging the HDMI cable, and rebinding.
Verified on the same hardware with KASAN enabled across unbind/rebind and
HDMI plug/unplug cycles.

This issue was analyzed and the fix was drafted with an AI coding
assistant (Antigravity).

Fixes: 15be353d55f9 ("ASoC: hdmi-codec: register hpd callback on component probe")
Cc: stable@vger.kernel.org
Signed-off-by: Chen-Yu Tsai <wenst@chromium.org>
---
 sound/soc/codecs/hdmi-codec.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/sound/soc/codecs/hdmi-codec.c b/sound/soc/codecs/hdmi-codec.c
index d3bbca231729..ae897451f08b 100644
--- a/sound/soc/codecs/hdmi-codec.c
+++ b/sound/soc/codecs/hdmi-codec.c
@@ -1119,6 +1119,8 @@ static void hdmi_remove(struct snd_soc_component *component)
 	if (hcp->hcd.ops->hook_plugged_cb)
 		hcp->hcd.ops->hook_plugged_cb(component->dev->parent,
 					      hcp->hcd.data, NULL, NULL);
+
+	hcp->jack = NULL;
 }
 
 static const struct snd_soc_component_driver hdmi_driver = {
-- 
2.98.0.rc2.307.g244b56dba8-goog


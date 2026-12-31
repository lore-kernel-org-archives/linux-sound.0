Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798690490;
	b=jhwdgipRx9w8DVk7J606ilnyVjwsYH1Ag8YsaxSmmOBdXBpDthiKcuglMSaZNn7rLD1r
	 74ebp0LfH7bPJ9q8NsFVRshLnnwuI3Tkr6UrS6HdxEe3JSEzkNsJupIgZyGcAS35h3vIj
	 pXlgzffHyUF3IWo7cI2gLIakbkcOMKo/KhTQi7XXcvyQHvr0r3m+d0ocqqrvzOxTKxh6Y
	 5Ts8kCBOFf/9LogX0TvKQG1qYW13I9nM15hY2pkzE7yS+N3pqjHp/tZ2a45vfusOVOccE
	 UCPQFGN893oLmkWl0ZJF0Ec0hHUnZultDP4nOaF9A9x9qp30MIqLl3RRmr87aSHDGSw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798690490;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=+FC8lzHvSz9WK3ix1fqDNUGutVs3vrm4AREbBMZaK7I=;
	b=XUMg+Fq+7CjsWpL6WMxCZ9RxGtco0jsO3ZmemAuni00tOJhljRVnfheWKRu9JPIoWSLK
	 bVfzsTCVOKkP5CVPFQb8gVnE/9kq7yHHBIX3NvMGHGEj2xeY7xsaChlzcG7U20lT2mTeI
	 zqrMuMyzow2ZfiDQfWHLUJAiDRChihZPovlEzQMBnAD+0pY818xvw3AurbAjcQ+y8CmXy
	 WihN6xbBIebIwlouZ3dljXj8qtt0oKQUR0M5KoDqaxwmnM0g2da8/HMGhngWRyfpJ/KSf
	 kF9PzTXb2m/35R7P8LWQW5SZqPNkBqZFuKFVZ7F/tXjixq4CmkT3x+fzET6fOd/1TrQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chromium.org;
	spf=pass smtp.mailfrom=chromium.org;
	dkim=pass header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=e9fCiKgf;
	arc=none smtp.remote-ip=209.85.216.53
Received: from mail-pj1-f53.google.com (mail-pj1-f53.google.com [209.85.216.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 65958606A683
	for <linux-sound@vger.kernel.org>; Thu, 31 Dec 2026 04:14:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 65958606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=chromium.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chromium.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=e9fCiKgf
Received: by mail-pj1-f53.google.com with SMTP id 98e67ed59e1d1-3b9515fb1b8so4853251a91.3
        for <linux-sound@vger.kernel.org>; Wed, 30 Dec 2026 20:14:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chromium.org; s=google; t=1798690490; x=1799295290; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+FC8lzHvSz9WK3ix1fqDNUGutVs3vrm4AREbBMZaK7I=;
        b=e9fCiKgfgUEMJQPx98OOk3sTxlFYH186dT1YzeixffC+36qbfjQinfHER11Twy8pFX
         F5i42m8rZZbZR22PfYzCTP9qZ0HRiUPpbm2j/mrvvq3jaqUmrMxPxii9yE7JM9qBr1aP
         c1E0U/Q/P9FOua6Jti/i7VcZyPZGUMsNHqMj8=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798690490; x=1799295290;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=+FC8lzHvSz9WK3ix1fqDNUGutVs3vrm4AREbBMZaK7I=;
        b=mqOakx94w5GyFqIsqfHvNxwe44Xlp+rIEvHB7rMUYBZcJt7ijslqcgyuEj5lvOeoy1
         UXtGLHknlDTae0tdrfdofxbWYsiJmxfC0IY09LCxn65aqKPjF582poWFYok+mqNElarH
         /tYJisNDKNDuzKh7JS1SJzDueHd+sJfKPEBoDzUDsKdyqiBs7aDNrWIm05El7v88n/Nm
         kr5GLA8tQZFLpQTE5kDZNBzD9QcHgpKyWfByfvBqcBhgy79j1U5xQTSpmoDh6bPfgIl7
         2euXEy1+B+sSyudQGv58FLR67jeh/UyJ+MpDIs/dEkIdHORL+TbrOg1DggnGUgWHOZXm
         XQiQ==
X-Forwarded-Encrypted: i=1; AL+hErHfcgx/jwmmHgaHOOQdVUqTcKRDKwKMga+CtxVKSUvhIi/qvwJ7OUyxZ3YYV2H3TLCrYYAzYJVWTDnrUA==@vger.kernel.org
X-Gm-Message-State: AB4q+uFR7KgVrnnvsC3C+wAJuGL5SnCD5AFz9xovzhXJJ+8Nm30+UdRh
	msGDNbdOddjEC/aVH4+Dud+OpT4nrRF4ubVk8fkvNTcCIKF9O7ou5iCwTw6XEhpTPw==
X-Gm-Gg: AZFdTZdCkVJqvsbP9p3rCNLlXLIwIZWRjFEruE0bxrW3L17DqbVfecNn356wtei05WJ
	sxPXTZ4yszRQsIv5YcIHO9NyxF9PxklMPOZYODfGgVgTCXEwpnaP0MWmEZKnr/P4cI5NfEskOlk
	WifOkFyHdmqgDcqkxYDbm42cBtfv7nukRZavritDmySyrCPNF8gtNkHiZRypajJYDXk+CrK+la7
	5vM09HY/bnazSixTVrS+vA2FDQz0csO1uTp3rPmdtPx5aBkFAJ9vTD6B13kRtRwOv1vgrwZd+eo
	qd/nYu1l6GMmxAYO+uHBmFdIweCYH8/jKBEpATfZ1GdcUKxgGsOfoTxctGB8ObR6VpmI8tsON8y
	zIJRFTjH7DMKcteK/DJUBY/rjO0IDSDHZnxkw5Q673u6yMA2Kx8KzL8KFp1YODoiDNXkmLJi5SD
	MH3c9HRT6dP3fCcqCcAhY/E46CBDJ3yPqemKoAIV+j9rychcePZqGEKhJaEuFUzYpftDp9uDH4N
	Um/OAofhqcixqTm6Cc2PeyIyP7hHan6mIihG54rXhde4r2yEghA5VceV6yFLBl45uFa2+cTnd+K
	+swRqnZqOiTMNHXwwf1WQDTWXiHlDVpOR6spI/E77BvFO7wDn5b7S1gh57g5SeNDCJMeL7gFxrC
	UkXbXM9/O7ZyEtUp5hh4dylpuTVA=
X-Received: by 2002:a17:90b:4c10:b0:3b5:cef6:12b5 with SMTP id 98e67ed59e1d1-3bbbb8e2bf4mr21546680a91.66.1798690489631;
        Wed, 30 Dec 2026 20:14:49 -0800 (PST)
Received: from localhost ([2a00:79e0:203d:7:6a86:ed2b:f73c:f60])
        by smtp.gmail.com with UTF8SMTPSA id 98e67ed59e1d1-3bb815599a7sm54726428a91.5.2026.12.30.20.14.47
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 30 Dec 2026 20:14:49 -0800 (PST)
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
Subject: [PATCH 2/2] ASoC: hdmi-codec: Serialize jack and jack_status updates
Date: Thu, 31 Dec 2026 12:13:19 +0800
Message-ID: <20261231041320.615640-3-wenst@chromium.org>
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

hcp->jack and hcp->jack_status are accessed concurrently by plugged_cb()
and hdmi_codec_set_jack() without locking. Because hdmi_probe() registers
plugged_cb before dai_link->init() calls hdmi_codec_set_jack(), a hotplug
event racing with hdmi_codec_set_jack() can leave the reported jack state
out of sync with hcp->jack_status. On teardown, clearing hcp->jack in
hdmi_remove() can also race with an in-flight plugged_cb() on display
drivers that do not synchronize hook_plugged_cb() with hotplug
notifications.

Add a dedicated mutex to serialize hcp->jack and hcp->jack_status accesses.
Using a separate lock from the existing one avoids coupling ELD/PCM locking
with jack/DAPM locking inside snd_soc_jack_report(), and keeping
hook_plugged_cb() outside the lock avoids lock inversion with parent
display driver locks.

The race was identified by code inspection and was not directly
reproduced. The combined series was compile-tested (arm64, LLVM=1 W=1)
and runtime-tested with KASAN on an MT8173 Hana Chromebook across sound
card unbind/rebind and HDMI plug/unplug cycles.

Note for stable backports: this patch uses guard(mutex) and scoped_guard()
from <linux/cleanup.h>, so branches <= v6.1 will need plain mutex_lock()
and mutex_unlock() instead.

This issue was analyzed and the fix was drafted with an AI coding
assistant (Antigravity).

Fixes: 15be353d55f9 ("ASoC: hdmi-codec: register hpd callback on component probe")
Fixes: 025222a9d6d2 ("ASoC: hdmi-codec: fix missing report for jack initial status")
Cc: stable@vger.kernel.org
Signed-off-by: Chen-Yu Tsai <wenst@chromium.org>
---
 sound/soc/codecs/hdmi-codec.c | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/sound/soc/codecs/hdmi-codec.c b/sound/soc/codecs/hdmi-codec.c
index ae897451f08b..a57d2b1b9a9a 100644
--- a/sound/soc/codecs/hdmi-codec.c
+++ b/sound/soc/codecs/hdmi-codec.c
@@ -287,6 +287,7 @@ struct hdmi_codec_priv {
 	unsigned int chmap_idx;
 	struct mutex lock;
 	bool busy;
+	struct mutex jack_lock; /* protects jack and jack_status */
 	struct snd_soc_jack *jack;
 	unsigned int jack_status;
 	u8 iec_status[AES_IEC958_STATUS_SIZE];
@@ -949,6 +950,8 @@ static int hdmi_dai_remove(struct snd_soc_dai *dai)
 static void hdmi_codec_jack_report(struct hdmi_codec_priv *hcp,
 				   unsigned int jack_status)
 {
+	guard(mutex)(&hcp->jack_lock);
+
 	if (jack_status != hcp->jack_status) {
 		if (hcp->jack)
 			snd_soc_jack_report(hcp->jack, jack_status, SND_JACK_AVOUT);
@@ -990,6 +993,8 @@ static int hdmi_codec_set_jack(struct snd_soc_component *component,
 	struct hdmi_codec_priv *hcp = snd_soc_component_get_drvdata(component);
 
 	if (hcp->hcd.ops->hook_plugged_cb) {
+		guard(mutex)(&hcp->jack_lock);
+
 		hcp->jack = jack;
 
 		/*
@@ -1120,7 +1125,8 @@ static void hdmi_remove(struct snd_soc_component *component)
 		hcp->hcd.ops->hook_plugged_cb(component->dev->parent,
 					      hcp->hcd.data, NULL, NULL);
 
-	hcp->jack = NULL;
+	scoped_guard(mutex, &hcp->jack_lock)
+		hcp->jack = NULL;
 }
 
 static const struct snd_soc_component_driver hdmi_driver = {
@@ -1163,6 +1169,7 @@ static int hdmi_codec_probe(struct platform_device *pdev)
 
 	hcp->hcd = *hcd;
 	mutex_init(&hcp->lock);
+	mutex_init(&hcp->jack_lock);
 
 	ret = snd_pcm_create_iec958_consumer_default(hcp->iec_status,
 						     sizeof(hcp->iec_status));
-- 
2.98.0.rc2.307.g244b56dba8-goog


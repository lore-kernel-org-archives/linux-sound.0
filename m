Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796024719;
	b=q7S1OMpy0WiNZ/QN1xbON2yywX/P+1DEH7w9Kc1FiWPylFc7cUaDwTyrBbtyVcC55/1J
	 wSNajpL3POczqVzrCvCvkcTMwJQoP+0l50uNjnNovXDu3g6lVWlhNLumLUaElEeyeuZee
	 knWgjoxYMptbuta//6QWL/sSfOGZjTpLKuqZnIiWN+TIk9A0CiZ6Nna+IfH4FMrtcC+2w
	 lXA3s3Nn1moOZ6pnK4zQ/FaPAhi4C38/OIKo/CcZB8fz3WWCIAfHdF0iXYO1gWkurmw7P
	 hKIkV+fclQpUYPbMpseTiRojdG03fmKSS6t8/r9Kec3xfvodObOcQZzvkwQ5yqMmzlw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796024719;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=UW666DbGmwzGtu2QQ/xOknzIJvKefhe67eLEzik9xpA=;
	b=nIuFrenmtC0d3mXTs0wOCOApBjgkcj7v43JEiuQhU81w82mBiIg9UXwOJ88WjBOYdIYY
	 3awFUtUo4yp+AgOOLYYaW4NjIso1Ou7ar0qfh+jP8xCJBQFuS/p72H2Yx45NERnavs/A+
	 e4S5wk+q2rx9rHbcrwACOav2QFvuxoo9wsBi7H57YI2Om2SUBFlSLh0WzmTnS2GZQ/VOk
	 jSpIPDCYTFkftNon9wgdwB+KhVKF1FeK9k7A8McdI9Ac6ng65Ue3FhZjqKgjUyyce7YL3
	 z0Bnf6Xr5F7z+xsBBcEgpx3r+4UaeCDs9s1O9NOket1zEiUxxMa7YziZpslSxbCVV5A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=exEdZnIz;
	arc=none smtp.remote-ip=209.85.214.171
Received: from mail-pl1-f171.google.com (mail-pl1-f171.google.com [209.85.214.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E275F606A31C
	for <linux-sound@vger.kernel.org>; Mon, 30 Nov 2026 07:45:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E275F606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=exEdZnIz
Received: by mail-pl1-f171.google.com with SMTP id d9443c01a7336-2f01f296937so74691925ad.3
        for <linux-sound@vger.kernel.org>; Sun, 29 Nov 2026 23:45:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796024718; x=1796629518; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=UW666DbGmwzGtu2QQ/xOknzIJvKefhe67eLEzik9xpA=;
        b=exEdZnIz7mUcFc6AojtyKQIEfbPyBDehit/u631zKenVSU0kNH9RtdR4eK4RjmRxNR
         fUgTnDUbvk4KrWoAuQAsMH6Kxu1iAWcpRuTgPU44P30GhvvSLi+wPpcAZM+sBpDrWuef
         LKQo99iBJRZ5fb2Ko3SlVlOTHrqI92S0lZO76YNcOFeAEJ/L7iXC631jwa1CCNtX4T9i
         biW9eezi75/Au5XU9+EeATtwDJgYKjZuYQCJAG02zULGz4C11kYMaywuLI7CHlnmXQqB
         d1zHtHLkd04tsz3QRbG51rq+2MoWURRmYmX1oGtxjyPtrYRgUIHgo60swS9TLdOsgVeZ
         fQdw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796024718; x=1796629518;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=UW666DbGmwzGtu2QQ/xOknzIJvKefhe67eLEzik9xpA=;
        b=Xbs5dnUFku3sPE31rSbjhOiUQkonduUvytWyfCUAEO0D5iqOAZ0wp+tWCi73dhTtn1
         Q3T+2xnYZx67776/92gXYIByIvctzv6DqcIiNXk/eja3xYqFbmzKgCcAYKB/cChI3GpW
         e06bnH5wKPe+zjsx3MJOa/C1tIxCbiuCVt5nRDjX7NHgyZ45OfrjBTzeb5SQ8rfmDKt2
         rd6NsK1aNX2RFc7iAYpjjDcH/U0v4JBc+4bsNe9RSkfBgE/xA70BpyDrg5fQddqkMewo
         YvmR4D6e/4JwDjD1aqCXuNVDUK+E8KtOAYboEUE0M2mbJF2TacRySrdkK7dJ0+XZGIo6
         xBHQ==
X-Forwarded-Encrypted: i=1; AL+hErFqx40pF5nl6Yc9GjkqgjsW0+yONG6tDz6KOkq4RFmg/ZcIwA4NC4CJ7r8EJfJkf3Hi5HIkZyY29TK5Lw==@vger.kernel.org
X-Gm-Message-State: APuU4Z/djD3G07bUUhRNUigw0ENU3CcQ5HiAGpKlloITk/7dE6m0As8b
	2I6Ci+1znVEhGdcPXnXwNqe3LcTsfE3NZQrSxL+MhoKixxzWr+rT/7WX
X-Gm-Gg: AZFdTZd1T5XIt8FpfrQcJr4l9cYB8DoPjx2UWjbb3sygNBY5PBRXu2D048SaStpHKuh
	Y0pCl5c62A20OaCX0aEYU68fcCYlod6ftkPBjdPLuBA5Qc8Wqm+CMyMzM8e3MTGNHlLq7rlccQq
	Z3wPcijxCgAI9ep6+YzGcYts8x2ZW5ScmqMWpoFwbZqkDNb2AJNKDbw+GZjD0+nz4BpipWm9ckM
	YxPvgCNfW9wZkuz1rVEA/qDYT3RknBM7zePttLDkfOw8dQ1EhsoAOeLczs6aG+DIQfyUrz8o1I0
	GrsGq0z9rwA3I9eMG0MNT4Zxz/2fDdTotR3sRi7KGTv/SwHxxZIjU07gAGIlj5VK3E+i8kiwG1M
	YVVGRlEg1i/wZY4vFt1d0J7xSaMIlz1HS8otQr91iyb8aUnulm/hZ6z4S8lr1+OHUoURirwtKrT
	+RUOIXyb/PcQQ6hIaYqp8kRwj30yHYdP7wDRNGxefcxAmTzBydwwdQWchHdtkCoumGOGJzG98/3
	76I2BpC9okkKDZw930t2o6ttm7e7WnXLpSkTzA/O/vTGmxAyWqI6bHeCl0XiEydZfuk6L5fZWsN
	D18lIs/VAZPdgEu+dzOSp0KBuqTCc73QixFw0doHAegjjj9qPSQ0zOz+tWjfWxwOYq5s9ClVL8E
	mZw==
X-Received: by 2002:a17:903:3bcb:b0:2f0:44b2:648a with SMTP id d9443c01a7336-2f044b2674fmr337591195ad.42.1796024718231;
        Sun, 29 Nov 2026 23:45:18 -0800 (PST)
Received: from LDYT9Q2G2M ([2a09:bac5:cad0:1caa::2db:4c])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f0457fd68dsm149152295ad.39.2026.11.29.23.45.15
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sun, 29 Nov 2026 23:45:17 -0800 (PST)
From: Zhiqi Zhang <zhiqizhangg@gmail.com>
To: Srinivas Kandagatla <srini@kernel.org>
Cc: Liam Girdwood <lgirdwood@gmail.com>,
	Mark Brown <broonie@kernel.org>,
	Jaroslav Kysela <perex@perex.cz>,
	Takashi Iwai <tiwai@suse.com>,
	linux-sound@vger.kernel.org,
	linux-arm-msm@vger.kernel.org,
	Zhiqi Zhang <zhiqizhangg@gmail.com>
Subject: [PATCH 3/4] ASoC: codecs: wcd938x: check component match allocation
Date: Mon, 30 Nov 2026 15:45:01 +0800
Message-ID: <20261130074502.98224-4-zhiqizhangg@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261130074502.98224-1-zhiqizhangg@gmail.com>
References: <20261130074502.98224-1-zhiqizhangg@gmail.com>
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

component_match_add_release() reports allocation failures by storing an
ERR_PTR in the caller supplied match pointer. The wcd938x helper ignores
that state and can later pass the error pointer to
component_master_add_with_match(), which dereferences match->num.

The failed add also does not take ownership of the phandle reference
passed as compare data, so the current rx or tx node must be released by
the caller.

Check the match pointer after each add, drop the node reference that was
not transferred to the match entry, and return the allocation error.

Fixes: 8d78602aa87a ("ASoC: codecs: wcd938x: add basic driver")
Signed-off-by: Zhiqi Zhang <zhiqizhangg@gmail.com>
---
AI assistance disclosure: I found the bug. Codex modified the code.
I reviewed the change.

Build-tested with ARCH=arm64 allmodconfig object builds.
I did not test on hardware.

 sound/soc/codecs/wcd938x.c | 13 +++++++++++++
 1 file changed, 13 insertions(+)

diff --git a/sound/soc/codecs/wcd938x.c b/sound/soc/codecs/wcd938x.c
index 1c4833584b..7820ba6680 100644
--- a/sound/soc/codecs/wcd938x.c
+++ b/sound/soc/codecs/wcd938x.c
@@ -3446,6 +3446,7 @@ static int wcd938x_add_slave_components(struct wcd938x_priv *wcd938x,
 					struct component_match **matchptr)
 {
 	struct device_node *np;
+	int ret;
 
 	np = dev->of_node;
 
@@ -3457,6 +3458,12 @@ static int wcd938x_add_slave_components(struct wcd938x_priv *wcd938x,
 
 	component_match_add_release(dev, matchptr, component_release_of,
 				    component_compare_of, wcd938x->rxnode);
+	if (IS_ERR(*matchptr)) {
+		ret = PTR_ERR(*matchptr);
+		of_node_put(wcd938x->rxnode);
+		wcd938x->rxnode = NULL;
+		return ret;
+	}
 
 	wcd938x->txnode = of_parse_phandle(np, "qcom,tx-device", 0);
 	if (!wcd938x->txnode) {
@@ -3466,6 +3473,12 @@ static int wcd938x_add_slave_components(struct wcd938x_priv *wcd938x,
 
 	component_match_add_release(dev, matchptr, component_release_of,
 				    component_compare_of, wcd938x->txnode);
+	if (IS_ERR(*matchptr)) {
+		ret = PTR_ERR(*matchptr);
+		of_node_put(wcd938x->txnode);
+		wcd938x->txnode = NULL;
+		return ret;
+	}
 	return 0;
 }
 
-- 
2.54.0 (Apple Git-157)


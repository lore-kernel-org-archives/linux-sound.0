Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796389138;
	b=lXbNc142lTdbvaQMhH7/FLZxGLB+ys4lDBz8f9Yf1XCNkxygPWKqozujBtDsRoB8fVDd
	 GvJiyvCrlwQD+jyoEVcG6u1dOY3abQC6fLbic0sR7siWfVBBOlSax1g/6P5pmMaERoKu9
	 fYwKhL8fMHD8eoL/KQYnLAvNlg7LeEXN5JbPKTFW12dTC1B3vHBhAGp+Yboqdkeh0dIpR
	 rqGBhZcVgMpm2d5pzDXwW1LBm4d2oaEzaEHPvxKM2/rWM4Tl6eT7ZpGZ2CbXKKv1D9llO
	 iimXCal9/oKaD6xAAAuSxhFhSQ7Clv7UgiGEN1FN1zgcEjkV9dAi5qTwAprlKUy6llQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796389138;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=WKsWOmggVDKxW9qmFvEQvF1ig2ivGmfPMl5JL3JCzhQ=;
	b=2MRsV3HpBADidoNlPaFlxmn1sI8UWPPZRVzfJ0rDqblP3gQng3EVBKLyYIAD6vyQkmnq
	 60ZZvhHv8dY/eS+huzvBz5/2pCYX/SgJq1IMhIBoEIS9BdBjolSY8TK1bh4nPkDXFZBHv
	 KYtj1ciwvEBnSlu+VUvsYuWrmDbkQ3dpaZK2dD5VfeCJqvE7TyyBdwfWXZMkVoWCNKLRA
	 kAvZBe87EphT418EN8y5CQ3LVQy8PzFNlokFyHDAfk1abRMtZg6o+Zyloz8tL7OBL4J9/
	 lwTvES7vvq1Z2iy+pHhJcUliWPUMlI0oIMpUm3AAfCCAA2m3jZ5RhWCpSqnC1SNzSiw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IIkII66i;
	arc=none smtp.remote-ip=209.85.215.174
Received: from mail-pg1-f174.google.com (mail-pg1-f174.google.com [209.85.215.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 87347606A33E
	for <linux-sound@vger.kernel.org>; Fri,  4 Dec 2026 12:58:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 87347606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IIkII66i
Received: by mail-pg1-f174.google.com with SMTP id 41be03b00d2f7-cdadf7e248aso481033a12.3
        for <linux-sound@vger.kernel.org>; Fri, 04 Dec 2026 04:58:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796389138; x=1796993938; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=WKsWOmggVDKxW9qmFvEQvF1ig2ivGmfPMl5JL3JCzhQ=;
        b=IIkII66i6mqxx72YbRxzKVztdHyKtMUZkghvgMZ3FqgCLjz+AiLBkxYfgzmQSzxOCQ
         yrh0NVNN5LzME9iY+vYDJNQIUVUtFSIKjSmPheKuUeSAcgplarRgbEVRSRZnQnTzo3hv
         h1gvVi/6U9xCOHlJS98yTdHvTGkN88ZK56z/5vBgN2CJguFte2tuaSGK3H6oGkjsBcsm
         2/4D5pjauky4AIWnWsaim0YH4GcSvruUGhS0nCi2rciO78OxZ7smUq5YoS/EL3hCfBzU
         jqKYJ2LR6InOQ9PK0mUSIwwpBrPdEIPttEFKZK8Dk487sXK3jxXTrPg2n652YQujpUwE
         ur7Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796389138; x=1796993938;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=WKsWOmggVDKxW9qmFvEQvF1ig2ivGmfPMl5JL3JCzhQ=;
        b=SMeazt7wOa0F0CFDJbb8XW9f8nTUtbbSsAVque2hUXwwe9S7Vei6pAw2hd7hTCZQ63
         jWJh+TSavY7U58sIbINYr80yonGy4e1kPSCM23AWqgvazMo4tXHifGtlAk337XfDy95+
         gMuKGh9aDK5PB7u3laJKOWevYiCIZfgK+eLQkPsdJCluUEwMecx1a4zJMmmjx9VIkBLo
         7qSF3gWkp3T2aywrObsKtdykC6WSm80ODUIFzxrLy7Q9uzLdw5+CotnzlBHMNZQL3vQy
         +iI/Gr2fQ5NWu2qBI8SXWbsp4Rnvh1FrvFVpVoNHsQGmhLrBJlH09862D8ftCkToVqFM
         mbRQ==
X-Forwarded-Encrypted: i=1; AL+hErEW26ixlKcJKSbccUICN0gj+9x95Q70MMn42g18aYSggBKDMZJIw5+RpZpnd9nsb2HX0ZtcednlQJT6Rg==@vger.kernel.org
X-Gm-Message-State: AB4q+uHiny/goaJPORkx3G0hkksZXxOVIc0Lpt/2NNBBINZrpbTY2IF9
	VE7lWPsBjce7SdPLC0QepDo41KF+7cLs4dMBdFj7PdXN0rAn0vVzep5/5pTvqIZJ
X-Gm-Gg: AZFdTZervDBkOZuLmAY8PrDADFFff8tNCjrNiB+1ixthS7BhiylEjH7wX2UHGV4xwMW
	BYyyKVeTnuKN6fviSOiGIqlu0zL/tXmeqb1HStsqfsiZ+hEo1M1oshqwCd3yKbyVvMzTDNBrhLz
	LFETNozVFXE7V/xd033EPHcVESnumuBKS4pw1VmG+YottHgMuspiGoKY6u+GHuZ8EFFUtWeQ6nN
	LEmumijS/1mndxVUkTkEb+FE2RXfCvH/57cvu85+ezlxLKNpJWP/3IRk7G53cmGtczdjZ8oUJ0H
	HhizLr+dmrPMnZ03gWD7nCeCyrSzSnj4Sn7YUBTq7sBvNX7H3mNcEMMkCLvrSWDJmppBDMpLAeC
	dsBF5XJyTDbPK5DsLty4yLyfdB6JgSAyEB1ExM4f1NpPsgnO0ZcAhVI9eUpCDbtiHXNsRWSkotG
	VkkkuAWDJ8ZtYsb64Zi+7nRZkLIcEDMFuvoVE/qVlqf41cF08G7ABg4XIkSeIMzO20V0ef3FSqA
	rFwskSn14N6W0uEGy05aWf8ZLzSXYC2PSgvnK+1MhDon/d6QB0vY5esGpFdnSsL0XT/Pu3DP9hO
	brSbFXjZXxQhYtCzfa9FAi9zrFtGDVTU5fBInndSU//uLoKsRuctTfkYGsDoydMYZx8rwVbPGTs
	QCA==
X-Received: by 2002:a17:90b:1c87:b0:3b1:832b:bb3d with SMTP id 98e67ed59e1d1-3b5e06a76c1mr1636193a91.57.1796389137716;
        Fri, 04 Dec 2026 04:58:57 -0800 (PST)
Received: from LDYT9Q2G2M ([2a09:bac5:cad4:154b::21f:db])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5c7d9893asm9268717a91.16.2026.12.04.04.58.55
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Fri, 04 Dec 2026 04:58:57 -0800 (PST)
From: Zhiqi Zhang <zhiqizhangg@gmail.com>
To: Mark Brown <broonie@kernel.org>
Cc: Srinivas Kandagatla <srini@kernel.org>,
	Liam Girdwood <lgirdwood@gmail.com>,
	Jaroslav Kysela <perex@perex.cz>,
	Takashi Iwai <tiwai@suse.com>,
	linux-sound@vger.kernel.org,
	linux-arm-msm@vger.kernel.org,
	Zhiqi Zhang <zhiqizhangg@gmail.com>
Subject: [PATCH v2 3/4] ASoC: codecs: wcd938x: check component match allocation
Date: Fri,  4 Dec 2026 20:58:36 +0800
Message-ID: <20261204125837.81419-4-zhiqizhangg@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261204125837.81419-1-zhiqizhangg@gmail.com>
References: <20261204125837.81419-1-zhiqizhangg@gmail.com>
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

The codec probe also selects the optional us/euro mux before adding the
SoundWire component matches. Route later probe failures through the mux
cleanup path so the selected state is released when match allocation or
aggregate registration fails.

Fixes: 8d78602aa87a ("ASoC: codecs: wcd938x: add basic driver")
Signed-off-by: Zhiqi Zhang <zhiqizhangg@gmail.com>
---
AI assistance disclosure: I found the bug. Codex modified the code.
I reviewed the change.

 sound/soc/codecs/wcd938x.c | 35 +++++++++++++++++++++++++++++------
 1 file changed, 29 insertions(+), 6 deletions(-)

diff --git a/sound/soc/codecs/wcd938x.c b/sound/soc/codecs/wcd938x.c
index 1c4833584b..7810798ba2 100644
--- a/sound/soc/codecs/wcd938x.c
+++ b/sound/soc/codecs/wcd938x.c
@@ -3167,6 +3167,14 @@ static const struct snd_soc_component_driver soc_codec_dev_wcd938x = {
 	.endianness = 1,
 };
 
+static void wcd938x_mux_deselect(struct wcd938x_priv *wcd938x)
+{
+	if (wcd938x->us_euro_mux && wcd938x->mux_setup_done) {
+		mux_control_deselect(wcd938x->us_euro_mux);
+		wcd938x->mux_setup_done = false;
+	}
+}
+
 static bool wcd938x_swap_gnd_mic(struct snd_soc_component *component)
 {
 	struct wcd938x_priv *wcd938x = snd_soc_component_get_drvdata(component);
@@ -3174,8 +3182,7 @@ static bool wcd938x_swap_gnd_mic(struct snd_soc_component *component)
 	int ret;
 
 	if (wcd938x->us_euro_mux) {
-		if (wcd938x->mux_setup_done)
-			mux_control_deselect(wcd938x->us_euro_mux);
+		wcd938x_mux_deselect(wcd938x);
 
 		ret = mux_control_try_select(wcd938x->us_euro_mux, !wcd938x->mux_state);
 		if (ret) {
@@ -3446,6 +3453,7 @@ static int wcd938x_add_slave_components(struct wcd938x_priv *wcd938x,
 					struct component_match **matchptr)
 {
 	struct device_node *np;
+	int ret;
 
 	np = dev->of_node;
 
@@ -3457,6 +3465,12 @@ static int wcd938x_add_slave_components(struct wcd938x_priv *wcd938x,
 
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
@@ -3466,6 +3480,12 @@ static int wcd938x_add_slave_components(struct wcd938x_priv *wcd938x,
 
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
 
@@ -3491,13 +3511,13 @@ static int wcd938x_probe(struct platform_device *pdev)
 
 	ret = wcd938x_add_slave_components(wcd938x, dev, &match);
 	if (ret)
-		return ret;
+		goto err_mux_deselect;
 
 	wcd938x_reset(wcd938x);
 
 	ret = component_master_add_with_match(dev, &wcd938x_comp_ops, match);
 	if (ret)
-		return ret;
+		goto err_mux_deselect;
 
 	pm_runtime_set_autosuspend_delay(dev, 1000);
 	pm_runtime_use_autosuspend(dev);
@@ -3507,6 +3527,10 @@ static int wcd938x_probe(struct platform_device *pdev)
 	pm_runtime_idle(dev);
 
 	return 0;
+
+err_mux_deselect:
+	wcd938x_mux_deselect(wcd938x);
+	return ret;
 }
 
 static void wcd938x_remove(struct platform_device *pdev)
@@ -3520,8 +3544,7 @@ static void wcd938x_remove(struct platform_device *pdev)
 	pm_runtime_set_suspended(dev);
 	pm_runtime_dont_use_autosuspend(dev);
 
-	if (wcd938x->us_euro_mux && wcd938x->mux_setup_done)
-		mux_control_deselect(wcd938x->us_euro_mux);
+	wcd938x_mux_deselect(wcd938x);
 }
 
 #if defined(CONFIG_OF)
-- 
2.54.0 (Apple Git-157)


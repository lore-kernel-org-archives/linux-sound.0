Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796389142;
	b=Uz+9oI/SnJ8YwvbQQuondMyyv87xBR3YJoPGxdRSf3iMUEnsdwQVS5zoEH3ejfw6pLiy
	 +0WW6NQVm/SGGraGBDRybyUINl1qi60RoCCNqJ4+opEZJQN/6PNnznsDGhZY1ZGcp2Hmf
	 uWp5gNnU4GzB+vumM9R/F45KE4t3Lj5nX2ZxvSMN+RFgk7JUsKdFyCOCvq8HINW6svPZt
	 sm8J3j5fztxVHfez1MpB2OAopnuOZr5st3i5NAnJy8dWY6rEIZ1QMixYGuM7xujfoRN2T
	 bJZR3bR8Yhy4luonPS2+QD3FU5yMqmrUCiGbeYkbWXPlctf5wreKHW1ZUcmicwu7WkQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796389142;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=uKrDgVCt8t0d2ZigNbOYbAtmjmhXGucjsLXSH3ikqGg=;
	b=qID+keMEfo/lRK13CiF2gru6yISkkDbEIcuB7tU5WBBhG0uyEeQsYHXmxkDthagLkDmJ
	 YBC1Knopi8v8QbC5fKPR+s4ooWZtC85tTo4IqsaD9vtWPETST01odu4LjhtuSz98Muvq4
	 MkKjFoY3qgYRbKx/00GoKaZzLxRklMUVIutPPsZtX1/WA9dKKpU32Ycw8cfQLQrwMe/5f
	 GSyvV6r6YrV4gSlq8q5RIyNFoaqXrWJ4eIewgpfagoh1ZVL6aWFqRKakFN6q/ZPT/L9Fu
	 /WS/GjFS+olk7pREP5kXXvTAjRonxjKS4qlx5u5ZUQjYLBJfK0Q1E/7W3aq5mEGhEFg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=L17prBaE;
	arc=none smtp.remote-ip=209.85.216.49
Received: from mail-pj1-f49.google.com (mail-pj1-f49.google.com [209.85.216.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E3A2D606A332
	for <linux-sound@vger.kernel.org>; Fri,  4 Dec 2026 12:59:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E3A2D606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=L17prBaE
Received: by mail-pj1-f49.google.com with SMTP id 98e67ed59e1d1-3b564fe29cfso541695a91.3
        for <linux-sound@vger.kernel.org>; Fri, 04 Dec 2026 04:59:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796389141; x=1796993941; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=uKrDgVCt8t0d2ZigNbOYbAtmjmhXGucjsLXSH3ikqGg=;
        b=L17prBaEN/teLN+Nv/uTdxFxrOUZGXLdYHVJ4pGh9Aq9yjvuJyGGNFgiwNj2/scJVs
         puZqx/aPByHgRp/uhFr0vzwMGDecSUD22n1zQaaP/AsvG2pniRzPPlSoiiFqub+PoHQI
         O7qUfIRDKmwth0j5TmlaTdVVEBzj/9XT9r7Zd0gYsGEzG+Lb1wEZS2VvRcHW0dcQj715
         y9U/L1xooF2oB63yTXSQFjy6dgHZwIqnZNjbuMABi4AMPdLuXo4MqofiWNz8C3D1wBKs
         otiZeop5sUQpkgcN4QCcD/VOGAYy2g57KV4RGtShgVGLQif3UQTd2ohKaJXR6NX7KD/B
         dMLQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796389141; x=1796993941;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=uKrDgVCt8t0d2ZigNbOYbAtmjmhXGucjsLXSH3ikqGg=;
        b=bWWcJWLA41SZTJBz6K/xmTA49D50tJVhUAlnzR4CapvpMuhwH1PgCd0x/gutmJTpgD
         Zdm5vmbeijulyVumB+VQAuVrJeJMgTRLxO6g7pREsx3rU/1d2aCemwtAkHpUCZkY7KCp
         yYQLGPPD4jIY1N/p7iF05XrjApb03inXR6JzQsJKW7R4R7/Wq2N5YywG2Q573PQUy3Mi
         x+Xk1YF0DIIiwXnSfyM/QRMvu/scZzmajH0lPfO+1MAUfDu7FmcTi/nReMq+2eCdQotL
         mWeIbPAi2+pIXIMWIbgD4vS/PHS5m9TVXsvHSJdTMFJj/ywC69iLKgaygEOHR3Iu86hZ
         GQJA==
X-Forwarded-Encrypted: i=1; AL+hErHu96o/wLY9W7FzvqMqnImzf8ycngkuInHdiOROMVjqDKckbFCJnGtNrMBgCuJRBi3tNdPsISBqELYndQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uFNIZsO9K1UUmnwtanUzf8KCrHFOmKGHsR1fv4FKfZZrcO6BldW
	a0rvz2TniHimu/eYjeuNx+uhmboD+dDEJV8fF2e9fX23bDeBIwkQ5e2H
X-Gm-Gg: AZFdTZc+CDKFUEiOHso7opFZcfUN/mDA1sXHSab0x6QzG1Jsdz+f92q0gFd5bt2djMT
	5P2dMv/SRC991moul5gwlN+543blVfriODsN8p/FO5SLmA1Gl83suueLXj9JzNo+qR6Y+vs07gy
	7+gwyRFD2tAhFtuGFiJ0tn78SYnVOn8PyGZbQiaXParJkp2QSIPzWVbKmX4EtAKEkC0ac75lygd
	AjIB0aFezOKFo6Kd/3hRXKk4Gvh2V32B75KS2PcQE572xP4QN3wrkbA/cuEGJBcNBWeL2u12UJz
	HzBcZ1B/lUbmxwivXv2boBOmvKWpygTBNyNLt24fywfDmH62uZya7yFWs+OyER3iQHgCHe/ah2R
	rNsxkME7lzS/nRCaf7Icq0LxHDiXCKxc+SHXYc+YJSMBvflv1zUSbNtA63NWyQKo9vnmrF/7TLi
	KyS9w/CWqQADhp0HRBnugq/T72LFJoZe+0e23njLqFJW/wuA9ZAfLeIDZ5W1B/jXM0jN5F5umdr
	dMs210k3WrcbpxwyrwO2k7E0WjmHN3Fak4ZG5Hi2+9kfsyRNy0hg3/vwyMpHj8ZeNjLwjYx13dT
	KqAWNYy+GnLPFcxxnx+PQ2zni4TO40CEwG3oADGu5keZ170c7KYSbWXW76ih0AiUwMmG/iVvoDt
	w2g==
X-Received: by 2002:a17:90b:1e53:b0:3b5:32db:117 with SMTP id 98e67ed59e1d1-3b5e063e1f3mr1538728a91.53.1796389141184;
        Fri, 04 Dec 2026 04:59:01 -0800 (PST)
Received: from LDYT9Q2G2M ([2a09:bac5:cad4:154b::21f:db])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5c7d9893asm9268717a91.16.2026.12.04.04.58.58
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Fri, 04 Dec 2026 04:59:00 -0800 (PST)
From: Zhiqi Zhang <zhiqizhangg@gmail.com>
To: Mark Brown <broonie@kernel.org>
Cc: Srinivas Kandagatla <srini@kernel.org>,
	Liam Girdwood <lgirdwood@gmail.com>,
	Jaroslav Kysela <perex@perex.cz>,
	Takashi Iwai <tiwai@suse.com>,
	linux-sound@vger.kernel.org,
	linux-arm-msm@vger.kernel.org,
	Zhiqi Zhang <zhiqizhangg@gmail.com>
Subject: [PATCH v2 4/4] ASoC: codecs: wcd939x: check component match allocation
Date: Fri,  4 Dec 2026 20:58:37 +0800
Message-ID: <20261204125837.81419-5-zhiqizhangg@gmail.com>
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
ERR_PTR in the caller supplied match pointer. The wcd939x helper ignores
that state and can later pass the error pointer to
component_master_add_with_match(), which dereferences match->num.

The failed add also does not take ownership of the phandle reference
passed as compare data, so the current rx or tx node must be released by
the caller.

Check the match pointer after each add, drop the node reference that was
not transferred to the match entry, and return the allocation error.

Fixes: 10f514bd172a ("ASoC: codecs: Add WCD939x Codec driver")
Signed-off-by: Zhiqi Zhang <zhiqizhangg@gmail.com>
---
AI assistance disclosure: I found the bug. Codex modified the code.
I reviewed the change.

 sound/soc/codecs/wcd939x.c | 13 +++++++++++++
 1 file changed, 13 insertions(+)

diff --git a/sound/soc/codecs/wcd939x.c b/sound/soc/codecs/wcd939x.c
index 6461501993..27c5eb4074 100644
--- a/sound/soc/codecs/wcd939x.c
+++ b/sound/soc/codecs/wcd939x.c
@@ -3512,6 +3512,7 @@ static int wcd939x_add_slave_components(struct wcd939x_priv *wcd939x,
 					struct component_match **matchptr)
 {
 	struct device_node *np = dev->of_node;
+	int ret;
 
 	wcd939x->rxnode = of_parse_phandle(np, "qcom,rx-device", 0);
 	if (!wcd939x->rxnode) {
@@ -3521,6 +3522,12 @@ static int wcd939x_add_slave_components(struct wcd939x_priv *wcd939x,
 
 	component_match_add_release(dev, matchptr, component_release_of,
 				    component_compare_of, wcd939x->rxnode);
+	if (IS_ERR(*matchptr)) {
+		ret = PTR_ERR(*matchptr);
+		of_node_put(wcd939x->rxnode);
+		wcd939x->rxnode = NULL;
+		return ret;
+	}
 
 	wcd939x->txnode = of_parse_phandle(np, "qcom,tx-device", 0);
 	if (!wcd939x->txnode) {
@@ -3530,6 +3537,12 @@ static int wcd939x_add_slave_components(struct wcd939x_priv *wcd939x,
 
 	component_match_add_release(dev, matchptr, component_release_of,
 				    component_compare_of, wcd939x->txnode);
+	if (IS_ERR(*matchptr)) {
+		ret = PTR_ERR(*matchptr);
+		of_node_put(wcd939x->txnode);
+		wcd939x->txnode = NULL;
+		return ret;
+	}
 	return 0;
 }
 
-- 
2.54.0 (Apple Git-157)


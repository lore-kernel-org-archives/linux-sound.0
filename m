Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796024722;
	b=juNkXTfNUq3TgUfSrJhR7xL9zwNEnJUguDW+y6W0V08xiAHyfDeZrui7vd9u03jsYQ9S
	 MYAn/B8G29NQaeDrSdhw93T1n63kL7nLgZmrrF8n63CVarAZv9QWTlQ+nDXQ2//y6arDN
	 2HhnPKzltWDDNm0cDIjqrjuNxAlhGhdxICqKkTKVKNU3HdviepLTgpEwDCRGFiEJoa8kf
	 8vzoc7njQCX7vhRNugUk6oroEtrXJCvejSn+vOr2KC/J7sSb689njvanO2dE4yEW+f+oE
	 rjL7hsdr+QiAjlU2zNYyuAUQL/1TuN8N8tEVyNJYb7kTdTDy5fPwAtol88WGc1VIffw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796024722;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=55KUkPgZEAgGOmzZphwtY3CYXIlbYQxBWsasW+Wv/K8=;
	b=3r9w6Iz8RFb4oc02fkQXPNS9Lo8Ujiar3JW5A8e5A5xYgNcpis6Ma+CD45hqH4FihnI/
	 nG1SxdKl/5YUy9xt8kskuPSf+3VfhWzVWBmjtR0mUxvPRhWSD7MR9rka8OfX+gckVOxNw
	 gvdbsLb0x3Et/yueY0M3tJwrJOvC6uEqu1Hvuwx/ZAOIgdvQfBzf7UaB10zkNnSpyqVJG
	 Fg8THkt6Fq20EwYVQajaMaap2A2tiitdfa/FMwuc+vmjYi/iM4YW+Q8bZz8+WAv1XhcMR
	 wPyraKH1zm5kWpCfIfsuVZmsA37wyCKDl1Iy3Tz8Dgg593snl1Yl4HOTrsSiD9ezVzQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=n2lQ3C3y;
	arc=none smtp.remote-ip=209.85.214.180
Received: from mail-pl1-f180.google.com (mail-pl1-f180.google.com [209.85.214.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CC843606A32A
	for <linux-sound@vger.kernel.org>; Mon, 30 Nov 2026 07:45:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CC843606A32A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=n2lQ3C3y
Received: by mail-pl1-f180.google.com with SMTP id d9443c01a7336-2f046b0adc0so57382855ad.1
        for <linux-sound@vger.kernel.org>; Sun, 29 Nov 2026 23:45:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796024721; x=1796629521; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=55KUkPgZEAgGOmzZphwtY3CYXIlbYQxBWsasW+Wv/K8=;
        b=n2lQ3C3yYlyNBOaR4Hs54YI3vt3OufyXLFV+k9LtE4ee4UkWyeTXS9+kcajbHBgep3
         PrzdLPTg4wi8ER6SJUS/kz7iftts0ldOog0NSh//Tp4E2uT90dMAlv/wBGtN68CH4+SX
         VXpLZ5DofoV0W4XAsB67ouM2jWPc8ai5AFi70kkaeoWeW38iypL8XMoUhuGPCMji60dR
         JpBMBq7YADvUxo6lWZ2BSlUK3SKO5xP7qpbvNx4Px3bZIlkdRhhrgrRl87SQ8T4a6I52
         tQl4VzavvGpSbwe1KHxlLQPG5boMdLpScUZqYgYRBq3cJaItPf1cnGRvUGPMufVkmHBb
         D2lQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796024721; x=1796629521;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=55KUkPgZEAgGOmzZphwtY3CYXIlbYQxBWsasW+Wv/K8=;
        b=YrCh10ME3RT00V2x6cA3oIdGRaQnAGhX/lNVZkaAcJ9uy4nCnZmnbrEi/ZEXnUHgmK
         s2TqvD2ap54yOWsuXjMfiTgSQQ0D+6M0jHRobSYi5cjtBKa7ptyp+N+EuIw1Of/jvxYr
         +dyxBxLjgRvurDHoVxmJc0wRPc4Gs7d0ct2wIyxsRoIlXGIcU9WuWd750+sFno5Olt6H
         qZnA47KmVTSR6hXSuFcMKPnvnXludVAZpqXjlCM/WPhYNZESMcm3f61Hc1BGq7RgBIPx
         vMDk959TgOBUzwRyhvkTEx6qES2fE1OQqz28/oSnypwJnzXTkNHiXY5mtjtDma7LIwvM
         Weog==
X-Forwarded-Encrypted: i=1; AL+hErFtGR+zbVkEzsIeldfDFTwhhNi8kB2ReYmUo1Ve8SMWZL+oTjEx+jC00JMaP27FJ3f8iKELHWDN59qDCg==@vger.kernel.org
X-Gm-Message-State: APuU4Z/3Rw0hBLtvvcIXnKiWOg4WFu2wYQFGW4YgT86bjh9HxEgpHXXB
	5TTtvwogs1G69jAqew0K97ufqxShn/lW+H2SpH6iAHEMCIdX9EtBFDDD
X-Gm-Gg: AZFdTZcnM9LxeB6l+0FRJBoBHXe110WIF18lydPZoH/WlS0IxfEpub2l0upwf9uIh+Q
	1E4pm8fTjzuVnkcWuc9O390wgO8FSzbGwVIHIPBfTR8Se9Wcr7MKogmiPAePHWjiUuyTLhqfj0K
	zn7OPH98QQfyHN659FeZmmEZSni6L0iBNhL7Pty8ntWwHxDreRZqJmirneBynuutcjIrkmRCuBY
	cPxBNGltxoYRfql6eXYc0TbRnlXP+EPgewjEgxZouoo2jUQGy0bhVD2TvISFf+Y/F4o6YfnkxQx
	HoZzp1DIndUPB/vSd63MJiXXxDbjwaenVOfdMHm7KK33v5HWBBczeNmuVxfJZjk3w5sz/cO4yW3
	e8iAEUj2jH9X8pInL97bGIDEGvMQnB5uXP+JSRJ9jVEuRJFUhlMrvTUVxYwAS5tLiFffWAHGYu+
	igODoy94Pi4ZvbutBxuq6HDB0HyMX45vq04OQZK1MV3aZLmxF0maAo9iP5+b9Q/5F0jOphJWoHA
	ev9r4e+C9MPcTASlyluv5sTCZ077Bj3nygIElC5OHVe3ZmhCUxpZOwg53F/ds3QfZk0GqtLWxZh
	Z1bPdkcXNkpOZzm9P3WbsBJuC/QA2nAxMM5WTF6cB0BfJpcoxrs37qMdSNBpYL8aLhSlHi8Iamo
	VY4mVbipPuOOil8S+JfIY7NQL
X-Received: by 2002:a17:903:1d1:b0:2e9:9a19:c5b with SMTP id d9443c01a7336-2f0f482a070mr143545355ad.47.1796024721129;
        Sun, 29 Nov 2026 23:45:21 -0800 (PST)
Received: from LDYT9Q2G2M ([2a09:bac5:cad0:1caa::2db:4c])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f0457fd68dsm149152295ad.39.2026.11.29.23.45.18
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sun, 29 Nov 2026 23:45:20 -0800 (PST)
From: Zhiqi Zhang <zhiqizhangg@gmail.com>
To: Srinivas Kandagatla <srini@kernel.org>
Cc: Liam Girdwood <lgirdwood@gmail.com>,
	Mark Brown <broonie@kernel.org>,
	Jaroslav Kysela <perex@perex.cz>,
	Takashi Iwai <tiwai@suse.com>,
	linux-sound@vger.kernel.org,
	linux-arm-msm@vger.kernel.org,
	Zhiqi Zhang <zhiqizhangg@gmail.com>
Subject: [PATCH 4/4] ASoC: codecs: wcd939x: check component match allocation
Date: Mon, 30 Nov 2026 15:45:02 +0800
Message-ID: <20261130074502.98224-5-zhiqizhangg@gmail.com>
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

Build-tested with ARCH=arm64 allmodconfig object builds.
I did not test on hardware.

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


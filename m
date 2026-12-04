Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796389130;
	b=E71FW5fLte3eotxtUE0g/ALPvGXUdpUFJ3nRVnQdL+0i/w+YgWrI9Qi9CfKt7zLolb83
	 ZZ91+B+llkFLH0mUTEHhqkS1b/dqDTCLMDBaNti2eQm6aWDb8XKj6UOh7TeWYvHGba36U
	 hsZS80EfON1zEic02G4G8sKoAz6oilPB5kFHy1TAyWqNySNCH4r/BiU0oI4Oq1mUjtZCg
	 h8rRQdS08zfyUvTbXhrLHPQXXCvU+AL9UD8F6TzZUdVFDwb7Km1ISU/O8Eq9M8fcgfYXo
	 lVYoDpkTkEIFKA2UCUwNz9O9/IkI6JQkBk/F5JKnMvEc1kG4/e4VNN55d8CcIrDrgXQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796389130;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=DFedfuUcdAMDCTlz6aZ6pFKvOthOJExRutr1Bbtmcg0=;
	b=skBMQqNzpRmOc0iVdTB3f2DopOgQ4G/yU13BMi5/qK3xpjG9M58hy5vqBLWukbVkZhLE
	 +j9V/2vagObMJy+r4ulBzz9q+3xC2wIFv51bzjoN1TTlEeUH2RDKEy7MtGsBxd5AebFbu
	 gRa4I+4BNN/37kX+rPMfYrtsThHmbPTest9eeOa6K1LP+66LPBx2K799lt/fHlmp8MYWZ
	 uzKDuTH9ld1hQNBLiiY00h1qL43bNWJHW7E9o3V4V9Xn5t+Fk1Hi+bl+JeDdgSwi0Ba2P
	 t4Z7FhRA+OjBGwV2+fTd4kXFTskU6OrurOMXKfhwwRbEV5nGRQM37Zp3fTBEOQkTaRw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=suL97jp0;
	arc=none smtp.remote-ip=209.85.215.174
Received: from mail-pg1-f174.google.com (mail-pg1-f174.google.com [209.85.215.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 24D42606A337
	for <linux-sound@vger.kernel.org>; Fri,  4 Dec 2026 12:58:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 24D42606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=suL97jp0
Received: by mail-pg1-f174.google.com with SMTP id 41be03b00d2f7-cded3aee68bso513345a12.0
        for <linux-sound@vger.kernel.org>; Fri, 04 Dec 2026 04:58:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796389129; x=1796993929; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=DFedfuUcdAMDCTlz6aZ6pFKvOthOJExRutr1Bbtmcg0=;
        b=suL97jp0iOT1QcBffeLLpJ+TaD3DlaTFwHK7DadXL7dNmhbn+BAssKrzg0S9rqVfy9
         qBn4ffiDx6TBD01EZVBOs3Q07h6GyRQVDlabDIkw+vUviOU68fdgbytLcmXm8BVw/4//
         Gt4gGF+MQdFRsBdliBstd9Lb+2GP4fne9i3rcZw02XYk7k+i6CHe9FqGk6KzMJnHaLnb
         CGxbamUSmVlfxSz+h7I8bk6+nj3UEehfRVDSlI/myK63YYQznCculQ4Mo0z9woXuvV4M
         oo8/3XOkPwsRZ6cXqW9Bc9cd4yQNKdQLo007BMT9fKbMQHss09i0FZoqxOVvEkXOCV+2
         Sa7Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796389129; x=1796993929;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=DFedfuUcdAMDCTlz6aZ6pFKvOthOJExRutr1Bbtmcg0=;
        b=emDfbzmppeTUYD75upbefRP0RO6VzFRH+zEMOvZ+w+mPxlMEYBxOqdYvqZ98L/P7b6
         w/1a7usK2zeQ0sGT/5TmwlxR5D61NYq8m4fbP995z9dBB7cviOG//6GyIuySWahxcRd3
         Vaz9+TKPIKKb9ZQmdkNPWdiu64jBzodIpmYHPSjoNcLEJa5SKU/6DKvYHJ7PfaUMEcw3
         ybmB2+FT2yyMWIECTphNWW7W5mLm3VeRK8HSXVvDYHojfTI8MPOWNgA5+YV9Rw6BVGsH
         mE0FXQLN4eIyGNZ+ir1+6LoxHoOSMCT2edRAakUOffz2NkjoGTfmKVLDzMc5lxTGEHvR
         HKWA==
X-Forwarded-Encrypted: i=1; AL+hErGd866B0g7cmJ28qVNhFO9xlhBXF2ZEQF4ZwRFxsa41jAefRaKVkK0MbDQ1hMqKu1fCz8PZT+KQ6WZKZA==@vger.kernel.org
X-Gm-Message-State: AB4q+uGF+MlUxAS7WJ2AtZvRuDSmUFw+fbh3eoKElQtNYWpN5yPCsfQa
	0RVw7pYl7YFyfq7H9hGNCIoMbK+mH7LVKhlCPg2GxuHWI3aQ2K7jBJ8L
X-Gm-Gg: AZFdTZfZ97pgl7u+Q9hs5+hBdycD/so8vKq6Tr0O0y8JysB8kl6Ve7pShkYkPuLIhzk
	+KZ2mcXGd3V3MY4eYEqKoB7uyg2u01GWP4JZfrlxv0pIJcC2hKsSN60ZEj8qiqHDNKWJeZkQwc1
	TK2XkoT0Vgl9huZzbKCrpyzrQRdHIuINxUdyvND6c0KrTwR5R2Ywwr91lqXMm4GISHngrl7j6oX
	RJ0EvBF5ME4ckek7XiXv+eXbK8lgds0zELlziiPTESY/9H3X13ixLtJpZQfsobjkBiasg+gWNVU
	+cDSOVxs1JZnNKiE8iqliuiTskAnZZbOor7jFQPDuErmSbg+KFHjKhbsxh38wPWVs3cyHCpBb7U
	kXE9opOEAFtZ4kGvTAmfB4lRGkGxowWIKakIPKuGdeIZ6i+w0uPJnUmcSFMnC4d0xDdgXj5I9OV
	Ho348NxbKKGAsvfTtjmA92lkuOR74Ql36gknDRDEFss15rh/5m3ILGhUtLYO/VQhd6xk3WEUAIl
	1oA7pSmX5Q/mkTol+6xHYt75ZO88ofD3tsKTMmWmxy4wRAMz/S99siAHDXd/dFebuZuaOsqXb8m
	zuZ9EYPEw2gm+uTIPhCyXbVU7zQjDfOAh5BBVZHu6RQ+IJFdaeTMxz/7qQUMPVBPAKdXMrbFOsj
	d1Q==
X-Received: by 2002:a17:90b:50ce:b0:3b5:35eb:5ea8 with SMTP id 98e67ed59e1d1-3b5e0631c6bmr1242526a91.24.1796389129307;
        Fri, 04 Dec 2026 04:58:49 -0800 (PST)
Received: from LDYT9Q2G2M ([2a09:bac5:cad4:154b::21f:db])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5c7d9893asm9268717a91.16.2026.12.04.04.58.45
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Fri, 04 Dec 2026 04:58:48 -0800 (PST)
From: Zhiqi Zhang <zhiqizhangg@gmail.com>
To: Mark Brown <broonie@kernel.org>
Cc: Srinivas Kandagatla <srini@kernel.org>,
	Liam Girdwood <lgirdwood@gmail.com>,
	Jaroslav Kysela <perex@perex.cz>,
	Takashi Iwai <tiwai@suse.com>,
	linux-sound@vger.kernel.org,
	linux-arm-msm@vger.kernel.org,
	Zhiqi Zhang <zhiqizhangg@gmail.com>
Subject: [PATCH v2 1/4] ASoC: codecs: pm4125: check component match allocation
Date: Fri,  4 Dec 2026 20:58:34 +0800
Message-ID: <20261204125837.81419-2-zhiqizhangg@gmail.com>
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
ERR_PTR in the caller supplied match pointer. The PM4125 codec helper
ignores that state and can later pass the error pointer to
component_master_add_with_match(), which dereferences match->num.

The failed add also does not take ownership of the phandle reference
passed as compare data, so the current rx or tx node must be released by
the caller.

Check the match pointer after each add, drop the node reference that was
not transferred to the match entry, and return the allocation error.

Fixes: 8ad529484937 ("ASoC: codecs: add new pm4125 audio codec driver")
Signed-off-by: Zhiqi Zhang <zhiqizhangg@gmail.com>
---
AI assistance disclosure: I found the bug. Codex modified the code.
I reviewed the change.

 sound/soc/codecs/pm4125.c | 13 +++++++++++++
 1 file changed, 13 insertions(+)

diff --git a/sound/soc/codecs/pm4125.c b/sound/soc/codecs/pm4125.c
index 22fada77b2..f5b37ec038 100644
--- a/sound/soc/codecs/pm4125.c
+++ b/sound/soc/codecs/pm4125.c
@@ -1625,18 +1625,31 @@ static int pm4125_add_slave_components(struct pm4125_priv *pm4125, struct device
 				       struct component_match **matchptr)
 {
 	struct device_node *np = dev->of_node;
+	int ret;
 
 	pm4125->rxnode = of_parse_phandle(np, "qcom,rx-device", 0);
 	if (!pm4125->rxnode)
 		return dev_err_probe(dev, -ENODEV, "Couldn't parse phandle to qcom,rx-device\n");
 	component_match_add_release(dev, matchptr, component_release_of, component_compare_of,
 				    pm4125->rxnode);
+	if (IS_ERR(*matchptr)) {
+		ret = PTR_ERR(*matchptr);
+		of_node_put(pm4125->rxnode);
+		pm4125->rxnode = NULL;
+		return ret;
+	}
 
 	pm4125->txnode = of_parse_phandle(np, "qcom,tx-device", 0);
 	if (!pm4125->txnode)
 		return dev_err_probe(dev, -ENODEV, "Couldn't parse phandle to qcom,tx-device\n");
 	component_match_add_release(dev, matchptr, component_release_of, component_compare_of,
 				    pm4125->txnode);
+	if (IS_ERR(*matchptr)) {
+		ret = PTR_ERR(*matchptr);
+		of_node_put(pm4125->txnode);
+		pm4125->txnode = NULL;
+		return ret;
+	}
 
 	return 0;
 }
-- 
2.54.0 (Apple Git-157)


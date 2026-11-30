Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796024712;
	b=DuyHS+vwKD1ahbSBnee3BJBbuWzMAPco8/Pg6uYza9bWDFU8eOaThajG34ohp2BDfYZr
	 gl2iu00NCH1ZPSOCw9HtviJZhNNHrT3x0he/6w8YKqBf4hJGuopgVZqFLxrJ0WVvpsMfj
	 VSJRVNofKWDfgt2zpXeP8xD8Heq4rpmTcEwB5Fxsi873byf1LCCsNRLbXICSTPf4so3b2
	 EyeLmM7AuyaGjk16eX0vgDqw+kNDOaRb1fsIassXg6ZDaeUzB+Sdn06chqzDXf/qzaD6o
	 Iabwlu6h6N9pL47F76QqNUtpXL3Pt6RXP1q9a9q3tfoXf1Bd/myGc2WCFV/7PpPZkYA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796024712;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=/gzkOjEU7UMSAtqjRPjMMlHNfeA1gfJigcwCFFLXBuA=;
	b=bTZngnD/IeYB1GJiBf6DyH4eo2M4w8Pn1rbSmRttDTbF1fCJFYlHVkoKU2xTitXSfPCe
	 hhEfSydRS63RYH1vfqeqSdHbXx8zdX4gQnQMRYBHKNtr34P0Us4EfQGww0mPeXxx51Fts
	 G7quEM7DIpNi8k4uqzf04Ph3tiodZ2XLT1nFuOnA9x4agUTaj1Wh9ce74R3bej/WJFbVo
	 tL+4rgyUoTgGqaOpgEZn0i3i8+sKr49ILOMJGUfAoAbOnNiXhkN/j3O/JB7BjD8EWelgw
	 pw4yD2D00YRnhOVDKqlJYWemxvBtpotfkbn4MmcvakJMuNp65cDjcBhMO5h4nH135KA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="U09e/ktf";
	arc=none smtp.remote-ip=209.85.214.182
Received: from mail-pl1-f182.google.com (mail-pl1-f182.google.com [209.85.214.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4E396606A31C
	for <linux-sound@vger.kernel.org>; Mon, 30 Nov 2026 07:45:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4E396606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=U09e/ktf
Received: by mail-pl1-f182.google.com with SMTP id d9443c01a7336-2f02f04a426so79188105ad.1
        for <linux-sound@vger.kernel.org>; Sun, 29 Nov 2026 23:45:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796024712; x=1796629512; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/gzkOjEU7UMSAtqjRPjMMlHNfeA1gfJigcwCFFLXBuA=;
        b=U09e/ktf8Atd7EnSdKM/RgKvTpJSmoXStiSfZT7NTSbPLDjxgAx+hn6fgj+c+FeAVA
         c3ubPa+5SeqygGZM37s0G8/O7jBHm7FgOJ5NkgTW8fqXnkCbS0GpWlLoly1014MQim6g
         8XZAG2DtAsUMY5S4GxsNtHf8HbkZxiBqwrP7ojgQr9JTVKv5fVr2xM9ueLJfDY2dTi7t
         xWqrdGd4I3yNwA/gfyQlaBHSPqdNHvdvaXPxK+H6uWgJCDXQCQGXc8X6XG+sl50RaIFD
         C6at/qJM8Ai9LVZrdK+YR5KbGpbWROgNN4FedLQi/L8Yf/Qg2T2k/V/v3ADhQAWGFIMs
         ZrwA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796024712; x=1796629512;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=/gzkOjEU7UMSAtqjRPjMMlHNfeA1gfJigcwCFFLXBuA=;
        b=nMvroAfUGXMdgdcAC9i0gGNBuSiNiB6en53ydF/q1aN3wmnscT4gCzqma4sIUqwplk
         eyAsrRsG0+TzXohqkR15NajcTgp8F10Y8irMhrrYEHlv0yNQk4sL/9/aLMJZvDCtfVB6
         y8jNZMF41GsxK09vQoZ2vMMHvysfWi7qzEBMCEZBTXvcwDQ6ig88NdDOFHxM3fZ4L7VO
         P/mTCG5k8R1upKq/ijXJlP36HueUFiqH/DOJRa1siiEyX4iSib4BvwnNvZ6qW/Wfi0Go
         LEK9a1s3SsmiKoe9UK9qS+b/2yJSduBcwOHN8vJGvTZbno4eIwtHYtnUS+F+AKZrBLag
         7g4g==
X-Forwarded-Encrypted: i=1; AL+hErF7AdHbcxbQ+2CaC1tV3uW8Kz1SXGjIt0bQjI9FtVvLJNT3Plsd2x4WtLstmrfJm9TcxybiG0lHpoqw7Q==@vger.kernel.org
X-Gm-Message-State: APuU4Z92uREg3FalJLOWWKLFB0h4B9LII6SFeQ28jy3uMGd3KDcrZQif
	k0z7iWBtqpja2A3cvhbPernGQ8jeF89aH1tzT8U8etG/FI6LbHYfD0ty
X-Gm-Gg: AZFdTZdDdraiFlEKvgtMQ4fHdBMPHLelLEFNaXHn5sE6lN6SZvoB3oimsO25n3vECEJ
	IgdZlQ+cuoNVlcflJIVBZvCoJRH2QT8qbVSQjAzpX4ieYCAfbmaeNQNNpK5i0UNQhnU3r2mOCe7
	34Q26R5qD+X0QOxW96EH1Xz81CCv9u/ilGSSU1WDXUuqsQMELgCc0gV2oCeM8p7ExLkUNiCcwIn
	0Nnp8u605JSmmn3BrA1LmQ3P23lvvi1iEA8R6WyniCidbUjZY5RZD7+J9lZQtRI/kLodWuVOgC4
	gzKzkS+7g6Dr8jnx4WdtlH8ALn0+P5S/cHsFh+iBybE0O20IpmPyNuPC2LU0oqDpKBblKk9In9D
	pBHas0yCUUAo5F/8Y9B1LryeI0VyBzRF188GIErlXnhlZZj+YVf6rBA7L9/SToquQuBC7KNp5B6
	ycRC9rCULKz2TH2mCD76/csIe+GgouAQRrPR+yziNuukeXzYSYuukOLtU6+Lx/T26/To/IWHjEy
	Gm96XA+c7Jeo3b+feZFMRExNR7OqSTE+mLxG1ELDmzOzadLNntJZNi6im7GcZGJE8aQmf++PhG2
	EVWFtuAblfGLaYJifv0M3P7Qbu5ag1prVKi3oqLirb0vWJ4yiI5qZk/2LoSMltcn2i6npN14w7K
	XbQ==
X-Received: by 2002:a17:902:ea08:b0:2f0:4667:7e36 with SMTP id d9443c01a7336-2f046677fc9mr338573755ad.23.1796024711693;
        Sun, 29 Nov 2026 23:45:11 -0800 (PST)
Received: from LDYT9Q2G2M ([2a09:bac5:cad0:1caa::2db:4c])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f0457fd68dsm149152295ad.39.2026.11.29.23.45.09
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sun, 29 Nov 2026 23:45:11 -0800 (PST)
From: Zhiqi Zhang <zhiqizhangg@gmail.com>
To: Srinivas Kandagatla <srini@kernel.org>
Cc: Liam Girdwood <lgirdwood@gmail.com>,
	Mark Brown <broonie@kernel.org>,
	Jaroslav Kysela <perex@perex.cz>,
	Takashi Iwai <tiwai@suse.com>,
	linux-sound@vger.kernel.org,
	linux-arm-msm@vger.kernel.org,
	Zhiqi Zhang <zhiqizhangg@gmail.com>
Subject: [PATCH 1/4] ASoC: codecs: pm4125: check component match allocation
Date: Mon, 30 Nov 2026 15:44:59 +0800
Message-ID: <20261130074502.98224-2-zhiqizhangg@gmail.com>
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

Build-tested with ARCH=arm64 allmodconfig object builds.
I did not test on hardware.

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


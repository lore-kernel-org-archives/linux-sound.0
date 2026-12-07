Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796627383;
	b=F771gmwCo5b3uthrmDJrnCY10ji6viz2yTlHiGb4HGD06f7GSzjrQc8U9heAZzfFRhw9
	 38ALckLZaVTB/cu8ICjLI/6YCs1NNDVu+oKnZM9pQI+zyA21pAzItmaZ6piwkGTAhXVdE
	 Y2Y1K0jKJaq5H2ZJtA690Cpb9UqESx0y6Mrj2iA7PqSuJjfWkHonabcEGq5ub4t5yRkG2
	 PN6OfgB+qZhQzk3B0c4D9E09EnhSyYOlKDHH6Xgai2wagIr8AReWnXmst0juxZOG24sYb
	 zFq4xlhWOTYT5VetHs3UxkgG3ODRF2ReKPsHYOD/AS9K8Oqk25er3V9GPo5E4zbRpZw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796627383;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-Originating-IP:X-CM-SenderInfo;
	bh=US2D9RoSA5AIoHRDiKga+VqgLoBWNjEurOSZjAHmPNg=;
	b=J6FeL0gn85vu1K08LoeLhlgJKVIw4/d+FaHsqvrEQffsswMMMXjPt763IE65UiK3/6Eb
	 jywgHI0YnyuTqSGDKlZAEwKrJmdcRtjkMTkvqGvDjsRIfsuQ2gSV94Lktl/xY6udcWaQB
	 7iqEH0n5ZFBL+EL/YTiTgvUu3b3ni0DViXywVL17M+bapRgjHv57U9QhyiLlpANI7FTT+
	 NamEQam5U9PIQt8FDtOFBr9MS3aj+fgqaROKPq5ksbyv0rft/sYLcvmbPeMAvrTPTNUex
	 zq/RhFb9TiHqH/lgepmLsLC/Zto4nWozLVgO9EYUfTnHD4ES/mWo/MlSIaRi8LQTLiQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=pTigNUTi;
	arc=none smtp.remote-ip=117.135.210.5
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0ECBC606A31D;
	Mon,  7 Dec 2026 07:09:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0ECBC606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=pTigNUTi
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-Id:MIME-Version; bh=US
	2D9RoSA5AIoHRDiKga+VqgLoBWNjEurOSZjAHmPNg=; b=pTigNUTijM9auoTs6a
	SHvcCxdkBLQO291ggY8uwWIsMso+i74Z9mrn5nT6mMQP3WaoeLFeUD50xx245FI8
	2imQIjf3h26Uty+l3pJXQIClSvP3qWbIOSY8AXfPEtURxv7Vlhg8fcNbVAnNg880
	tfgbPPNOh8NXJRh2lobX1ijYs=
Received: from localhost.localdomain (unknown [])
	by gzga-smtp-mtada-g0-4 (Coremail) with SMTP id _____wD3P7eCWxZrIT_UNw--.44896S2;
	Mon, 07 Dec 2026 15:08:52 +0800 (CST)
From: Wanhui Fu <fuwh1120@163.com>
To: tiwai@suse.com,
	kees+treewide@kernel.org,
	ajay.nandam@oss.qualcomm.com,
	srini@kernel.org,
	lgirdwood@gmail.com,
	broonie@kernel.org,
	perex@perex.cz
Cc: linux-sound@vger.kernel.org,
	linux-arm-msm@vger.kernel.org,
	Wanhui Fu <fuwh1120@163.com>
Subject: [PATCH] ASoC: qdsp6: q6apm-dai: Close graph and free prtd on compr open error
Date: Mon,  7 Dec 2026 15:08:49 +0800
Message-Id: <20261207070849.4113663-1-fuwh1120@163.com>
X-Mailer: git-send-email 2.25.1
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
X-CM-TRANSID:_____wD3P7eCWxZrIT_UNw--.44896S2
X-Coremail-Antispam: 1Uf129KBjvJXoW7ZF13XFWxury3CrW3tw1xuFg_yoW8trW5pa
	yrKFZ8Jry0vFyfC39Iyrn5Wr43Jr4rAFWkGw1jk34Iy3W3Xrnavry2qry09F43KFyrJr4k
	XwsFq34Yk3WfK3JanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07UYksgUUUUU=
X-CM-SenderInfo: xixzxiqrsqqiywtou0bp/xtbC7gRY92sWW4Ro1QAA3a

In q6apm_dai_compr_open(), if snd_dma_alloc_pages() or
q6apm_dai_scm_assign() fails, the opened graph and prtd are leaked
because ASoC does not invoke the free callback for a failed open.

Fix this by properly unwinding the DMA buffer, graph, and prtd on
error paths.

Found by self-developed static analysis tool and compile-test passed.

Fixes: 88b60bf047fd ("ASoC: q6dsp: q6apm-dai: Add open/free compress DAI callbacks")
Signed-off-by: Wanhui Fu <fuwh1120@163.com>
---
 sound/soc/qcom/qdsp6/q6apm-dai.c | 16 +++++++++++-----
 1 file changed, 11 insertions(+), 5 deletions(-)

diff --git a/sound/soc/qcom/qdsp6/q6apm-dai.c b/sound/soc/qcom/qdsp6/q6apm-dai.c
index 3dcbaa64f2c0..5102432294ad 100644
--- a/sound/soc/qcom/qdsp6/q6apm-dai.c
+++ b/sound/soc/qcom/qdsp6/q6apm-dai.c
@@ -823,8 +823,7 @@ static int q6apm_dai_compr_open(struct snd_soc_component *component,
 					SNDRV_PCM_STREAM_PLAYBACK);
 	if (IS_ERR(prtd->graph)) {
 		ret = PTR_ERR(prtd->graph);
-		kfree(prtd);
-		return ret;
+		goto free_prtd;
 	}
 
 	runtime->private_data = prtd;
@@ -832,7 +831,7 @@ static int q6apm_dai_compr_open(struct snd_soc_component *component,
 	size = COMPR_PLAYBACK_MAX_FRAGMENT_SIZE * COMPR_PLAYBACK_MAX_NUM_FRAGMENTS;
 	ret = snd_dma_alloc_pages(SNDRV_DMA_TYPE_DEV, dev, size, &prtd->dma_buffer);
 	if (ret)
-		return ret;
+		goto close_graph;
 
 	if (pdata->use_scm_assign && !pdata->has_reserved_mem) {
 		ret = q6apm_dai_scm_assign(pdata, prtd->dma_buffer.addr,
@@ -840,8 +839,7 @@ static int q6apm_dai_compr_open(struct snd_soc_component *component,
 		if (ret) {
 			dev_err(dev, "SCM assign compr buffer failed: %d\n",
 				ret);
-			snd_dma_free_pages(&prtd->dma_buffer);
-			return ret;
+			goto free_dma_pages;
 		}
 	}
 
@@ -855,6 +853,14 @@ static int q6apm_dai_compr_open(struct snd_soc_component *component,
 
 	q6apm_enable_compress_module(dev, prtd->graph, true);
 	return 0;
+
+free_dma_pages:
+	snd_dma_free_pages(&prtd->dma_buffer);
+close_graph:
+	q6apm_graph_close(prtd->graph);
+free_prtd:
+	kfree(prtd);
+	return ret;
 }
 
 static int q6apm_dai_compr_free(struct snd_soc_component *component,
-- 
2.25.1


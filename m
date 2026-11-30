Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796041058;
	b=slJTjYBq26PWSDfsqMyKpKv3n6OBREuXpqO00uDTLprM4MSKDwggZ53PDZV3C7GWv4g7
	 ujCX8LnrYa7KyxRF3kbE4D/nsr+riH25MlmB3gthhAwx8TwuuZu6MoLlUx9NAC9WeriU0
	 3E1fMjGVfqpajA7jerS1XvdN7oe8U5sJvHMsBJQKzzevb70SKb70d8+fS6UZqOP+bjsTj
	 G+TjabtxRcVzpi3ErqgiK3oqI81cfDM5LNRwq81m1W6ZC699+lAjbvXl0Mcbhb3daWcFl
	 D91a5luVC2rPhP0wdeYrEfoS9kIyFAKbs4cODlQFAj0/f+F+TpNshQCsxRnjaS1NBDQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796041058;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=m1huR+Ihl9NC5wj6auLF35Pdmt59isFDadwkYzW6/tk=;
	b=FJhqeJC/sWtTNbKTMZ99TujOXb0BpUgL/l2kPVnzintvg+TrcoR7Gh5mfY2k43DxYrkd
	 a/ZLI+ApL+6pvs6OXDMg46TD2p3cqOorCrG7q2aEPDDcyDDScMAIv1UcKicgsn3/f10r2
	 BTxLZlDtiE5lxDDtV6blGdE1/D1cnREJCU0U1bfRtOBGOQ63wghceqqEMelrYobtqjl6v
	 AM5t3wUIBgoDBrFbELwcCr1GxXdX2/BubIim7c29mDIXDrv2UU9vdT0N4pCJqnfzXkU67
	 iBbdds3+T+JnS98loU8j+BkhFFE4XSV5Gk4MYSf0rNni46LakA4q8F1hUVRwAVf01Cg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=fdI81mND;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=iwBJEji5;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 83FD2606A331
	for <linux-sound@vger.kernel.org>; Mon, 30 Nov 2026 12:17:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 83FD2606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=fdI81mND;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=iwBJEji5
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AU9UxeS2003998
	for <linux-sound@vger.kernel.org>; Mon, 30 Nov 2026 12:17:36 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:message-id:mime-version
	:subject:to; s=qcppdkim1; bh=m1huR+Ihl9NC5wj6auLF35Pdmt59isFDadw
	kYzW6/tk=; b=fdI81mND7N9R34HOjvZSeczkEjE/9zY+1Zyx20KS227l8mKjm5L
	swuzPGYoJK/D/nWeWpf6SSflJbgOJJ4dvRxjH3tokA7ytgZ+CLoUwt5PJQKtjS+0
	yI5NtmbGOReZEJ213mNZ16aPhgc5FjqCgx9eoVeqwBOl/0eXwIgyO9YVcGD5d+ad
	eWnpNXLwqhQNhLaintimdr15THZikV/koXGldyOprQplxediXGb34QRuYFG24wBQ
	27a1rjjSPqGByxD3zPRpIm98nQZ1AXflMSsXoqIZSG34Ye8xHZMaqJM6ymWGHh7U
	FyRqKeFwdlovAEHbR3hge9+wTt5Mh9OW/OA==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com [209.85.222.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9477h970-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-sound@vger.kernel.org>; Mon, 30 Nov 2026 12:17:36 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-93f5844cb60so1685530685a.0
        for <linux-sound@vger.kernel.org>; Mon, 30 Nov 2026 04:17:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796041056; x=1796645856; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=m1huR+Ihl9NC5wj6auLF35Pdmt59isFDadwkYzW6/tk=;
        b=iwBJEji5n7ig0HzHp5QkG0fvi1Ohgh6A7/P3VYHxEsj75YAxXwJu/NktknhAuK2Ln2
         Pc+GvWlxCgSXYzGGBBkjulJq3eD7hdyciz6uTe04mxMSPTT4xE8tN4RfysIxNlaq83fJ
         7/YK5xWJey6TgbCZ63eFYZteMDFdXQrteeKQMd2T1zWsgmzRGM6uZuek8NrP83j9PDX0
         ROnpEE4uu7066xdwFV7uxo+j8hoEorpFcYs5uYgUQ1u0FAsIfjI9c+JpySStwW91bOKg
         fBwT83IjuLAWlOYnu8RU3ShEYXeAHzSYsj+wimIJZxzRFz1e7fVLw2ZV7h/n289GuLoO
         rJPg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796041056; x=1796645856;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=m1huR+Ihl9NC5wj6auLF35Pdmt59isFDadwkYzW6/tk=;
        b=CudX/RGVb6r6g38J2M8UAhDETxbeYePtaMd1P4cQU8qq6X+xtCSOcLtCTRe97wPtHu
         0whzNKjuFclR+h687NRJ3Q8Zl4RBNDVaVaeTXKDW2ZhxOmhzEF8vOUl3Iu9djq1jjmie
         KpZQ6FQWxCh1pLsldewHlaW57XdQdaGRzkUDkQ4YBKM9GkY+oRocWquV4MRxhP764454
         FzJIyyASSxux3eHBVqCS1T/YkrCk7ERn229Xm86vLhIwaaenkZjzmjAENFM/Tc5k5+Y0
         PyI5wmB1JctWIBR3XI+OLOFMC9REuJgJrKOy+l6NX+5R8fFWwdcK5sSrycKv8Ljolgox
         yqDQ==
X-Gm-Message-State: APuU4Z/Az8Vi/Qrv8mBMxrio7rOmIKW8Yr01uuhgNABtR+9NQxR0HfaS
	dMnu3oo0P0FvB8UX4YzPSURexdqqxeqXfdsmCH0+5WoAd7m8r6KnKrUW6yPSsAMQ4dekXaUu+OT
	wSRPbqwUPe/Tf7ipob19dgWHWSqgBVBfhXbE2TXkkV9yXpW9sOloxB8nHq5P05DfxCg==
X-Gm-Gg: AZFdTZfTkga11axM7oxgrlkEsxMq08QDNxLvzumTXoJ4aEwvMathTweOdrTEco01wYX
	106sjbT+5gw1krA/MZOvDM9+XGMUJJbRHddZx6rRGCsEK0CW4rAoVWs6HpwbbI+/JjxHZY/9CHW
	RtSkBWXCKq4w0GXXEP5pi9fiBa0GzXvxTvIkcNk0lvYYwhYcG0J3FTKY1tEuE8RAmhJDUrIt2uh
	VDeNouytFS3nSDXvfeCt5eGb/nEuAys5RBixTBg4D+pPBPZogP/2DdWBIld52SbBY1/Lshm3yb7
	LFtb0a4HAx7FR5o0NPJVYzVZk6nl/6PVlQu1hH5+I1GrDUvrHTJgkmvVOZNwRet7CBuSbU1oftY
	HpfiaIrk/QIFNFCZcnhuqMD5ZcfVRQniOp/FZyFdhjJeyWy/uWATJpoZtx7ay8fgq
X-Received: by 2002:a05:620a:372b:b0:949:70c5:c0ce with SMTP id af79cd13be357-949b35ac8e0mr6066967785a.19.1796041055536;
        Mon, 30 Nov 2026 04:17:35 -0800 (PST)
X-Received: by 2002:a05:620a:372b:b0:949:70c5:c0ce with SMTP id af79cd13be357-949b35ac8e0mr6066958785a.19.1796041054812;
        Mon, 30 Nov 2026 04:17:34 -0800 (PST)
Received: from debian ([5.133.47.210])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb88402ce9sm765280795e9.0.2026.11.30.04.17.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 04:17:34 -0800 (PST)
From: Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>
To: Charles Keepax <ckeepax@opensource.cirrus.com>,
        Maciej Strozek <mstrozek@opensource.cirrus.com>,
        Bard Liao <yung-chuan.liao@linux.intel.com>,
        Pierre-Louis Bossart <pierre-louis.bossart@linux.dev>,
        Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>,
        Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>
Cc: linux-sound@vger.kernel.org, patches@opensource.cirrus.com,
        linux-kernel@vger.kernel.org,
        Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>
Subject: [PATCH] ASoC: SDCA: push port+cluster caps into DAI driver properties
Date: Mon, 30 Nov 2026 12:17:02 +0000
Message-ID: <20261130121702.321036-1-srinivas.kandagatla@oss.qualcomm.com>
X-Mailer: git-send-email 2.53.0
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
X-Proofpoint-ORIG-GUID: AM4nOlwmSg-urMKB83G2Irx5dz1S6nXy
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDA0OCBTYWx0ZWRfX0HHmxVMuuks2
 QmLbBG9vveBdfh0i9tIVxcw5LjTsAS4bimMjDmKki5zHrKurSrFlVJVwvyg6w4RSrPHkU0XveVc
 ZBRhiHtTLUZKDLP0G6V+u0AglRTzvik=
X-Proofpoint-GUID: AM4nOlwmSg-urMKB83G2Irx5dz1S6nXy
X-Authority-Analysis: v=2.4 cv=CN6/zhrD c=1 sm=1 tr=0 ts=6b0d6960 cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=ZsC4DHZuhs/kKio7QBcDoQ==:17
 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22 a=EUspDBNiAAAA:8
 a=sVLhwBYB6D-3FAFupGQA:9 a=bTQJ7kPSJx9SKPbeHEYW:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDA0OCBTYWx0ZWRfXyqPvJTrzXZsY
 A+InHvZl465wMbasUy3m/1+PUPKrogUp7fLui6ReT+d219c4oyzBSFFbHLziNOBCkNT+ztgpAkS
 HZejMTFqtc9AtFFSLjKA2HBM8SrQrtICnXWOI1qt0m08LinkjcRVjnkGl761R0WEcoTqqW23Vi1
 hPF4JejLK1vXZs/miQzOflt/AAgC/yl/AzAyf9ke0YL1304de5Z1Mg6sYH1dgtIuA/HmZcxnoqp
 QdFDI5iUlxgucy1pQnIVrq0QwiovETNmhHJ1Z1OwZOmDIFWLi29WYliXCp97sG00V48RCgusDwD
 6FTjqOTe3lZC63r+MW35WZDobyn+1qO/5ti6rohhARvldQgWMaLo9xSiAXIXk8MUdCTz6F+tB6J
 aWpOJfghcBMXgpH3WjadCE8KB3U4I9nCJYlmnH1oJC6bKDkWA3NUd4PcxUMtXZuogj5+ehOo1N4
 yqD3eAha+KuEDzgk89w==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_03,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 impostorscore=0 priorityscore=1501 spamscore=0 malwarescore=0
 clxscore=1015 suspectscore=0 phishscore=0 adultscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611300048

sdca_asoc_set_constraints() installed channel and format masks via
snd_pcm_hw_constraint_*() from .startup(). dpcm_be_dai_startup()
aliases be_substream->runtime to fe_substream->runtime, so those
rules leak onto the FE's hw_refine() and the FE wrongly inherits
BE-only limits. On Qualcomm LPASS, the WCD9378 headset mic is
single-channel on DP2 but exposed as stereo by the FE, and arecord
-c 2 fails with "Slave PCM not usable".

Resolve the port (and for ITs the cluster) channel bounds and
port word-length at DAI registration, and fold them into the DAI
driver's snd_soc_pcm_stream.channels_min/max and .formats. BE caps
now flow to the FE through DPCM's own merge path
(dpcm_runtime_setup_be_chan / _be_format, opt-in per dai_link via
dpcm_merged_chan / dpcm_merged_format) and there is no DPCM
awareness left in the codec class driver.

Drop sdca_asoc_set_constraints() and the sdca_asoc_alloc/free_
constraints() helpers it needed, along with their exports. The
only in-tree caller is the class-function driver and it no longer
needs them.

Channel count only expresses a contiguous range now, not a sparse
mask, but every in-tree SDCA DP port and cluster mask is
contiguous so there is no observable loss today.

Fixes: 7b0d60dbb468 ("ASoC: SDCA: Add helper to add DAI constraints")
Signed-off-by: Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>
---
 include/sound/sdca_asoc.h            |  12 +-
 sound/soc/sdca/sdca_asoc.c           | 248 +++++++++++----------------
 sound/soc/sdca/sdca_class_function.c |  18 +-
 3 files changed, 113 insertions(+), 165 deletions(-)

diff --git a/include/sound/sdca_asoc.h b/include/sound/sdca_asoc.h
index 76f713e29426..ca6fda2ec389 100644
--- a/include/sound/sdca_asoc.h
+++ b/include/sound/sdca_asoc.h
@@ -90,17 +90,13 @@ int sdca_asoc_populate_rate_format(struct device *dev,
 				struct sdca_entity *entity,
 				struct snd_soc_pcm_stream *stream);
 
-int sdca_asoc_alloc_constraints(struct snd_soc_dai *dai);
-int sdca_asoc_free_constraints(struct snd_soc_dai *dai);
-int sdca_asoc_set_constraints(struct device *dev, struct sdw_slave *sdw,
-			      struct regmap *regmap,
-			      struct sdca_function_data *function,
-			      struct snd_pcm_substream *substream,
-			      struct snd_soc_dai *dai);
-
 int sdca_asoc_get_port(struct device *dev, struct regmap *regmap,
 		       struct sdca_function_data *function,
 		       struct snd_soc_dai *dai);
+int sdca_asoc_narrow_dai_caps(struct device *dev, struct sdw_slave *sdw,
+			      struct regmap *regmap,
+			      struct sdca_function_data *function,
+			      struct snd_soc_dai_driver *dais, int num_dais);
 int sdca_asoc_hw_params(struct device *dev, struct regmap *regmap,
 			struct sdca_function_data *function,
 			struct snd_pcm_substream *substream,
diff --git a/sound/soc/sdca/sdca_asoc.c b/sound/soc/sdca/sdca_asoc.c
index 065108cd5249..3783187114db 100644
--- a/sound/soc/sdca/sdca_asoc.c
+++ b/sound/soc/sdca/sdca_asoc.c
@@ -1445,49 +1445,6 @@ int sdca_asoc_populate_component(struct device *dev,
 }
 EXPORT_SYMBOL_NS(sdca_asoc_populate_component, "SND_SOC_SDCA");
 
-struct sdca_asoc_constraints {
-	struct snd_pcm_hw_constraint_list channels;
-	u64 width;
-};
-
-/**
- * sdca_asoc_alloc_constraints - allocate a constraint structure on the DAI
- * @dai: Pointer to the ASoC DAI.
- *
- * Typically called from DAI probe().
- *
- * Return: Returns zero on success, and a negative error code on failure.
- */
-int sdca_asoc_alloc_constraints(struct snd_soc_dai *dai)
-{
-	struct sdca_asoc_constraints *constraints;
-
-	constraints = kzalloc_obj(*constraints);
-	if (!constraints)
-		return -ENOMEM;
-
-	snd_soc_dai_set_priv(dai, constraints);
-
-	return 0;
-}
-EXPORT_SYMBOL_NS(sdca_asoc_alloc_constraints, "SND_SOC_SDCA");
-
-/**
- * sdca_asoc_free_constraints - free constraint allocations
- * @dai: Pointer to the ASoC DAI.
- *
- * Typically called from DAI remove().
- *
- * Return: Returns zero on success, and a negative error code on failure.
- */
-int sdca_asoc_free_constraints(struct snd_soc_dai *dai)
-{
-	kfree(snd_soc_dai_to_priv(dai));
-
-	return 0;
-}
-EXPORT_SYMBOL_NS(sdca_asoc_free_constraints, "SND_SOC_SDCA");
-
 static int get_cluster_mask(struct device *dev, struct sdca_function_data *function,
 			    struct sdca_entity *entity, unsigned int *ch_mask)
 {
@@ -1520,14 +1477,13 @@ static int get_cluster_mask(struct device *dev, struct sdca_function_data *funct
 }
 
 static int get_port_masks(struct sdw_slave *sdw, unsigned int port,
-			  struct snd_pcm_substream *substream,
-			  u64 *word_mask, unsigned int *ch_mask)
+			  int stream, u64 *word_mask, unsigned int *ch_mask)
 {
 	struct sdw_dpn_prop *prop;
 	unsigned int nprop;
 	int i, j;
 
-	if (substream->stream == SNDRV_PCM_STREAM_PLAYBACK) {
+	if (stream == SNDRV_PCM_STREAM_PLAYBACK) {
 		prop = sdw->prop.sink_dpn_prop;
 		nprop = hweight32(sdw->prop.sink_ports);
 	} else {
@@ -1571,100 +1527,6 @@ static int get_port_masks(struct sdw_slave *sdw, unsigned int port,
 	return -ENODEV;
 }
 
-/**
- * sdca_asoc_set_constraints - constrain channels available on a DAI
- * @dev: Pointer to the device, used for error messages.
- * @sdw: Pointer to the SoundWire peripheral device.
- * @regmap: Pointer to the Function register map.
- * @function: Pointer to the Function information.
- * @substream: Pointer to the PCM substream.
- * @dai: Pointer to the ASoC DAI.
- *
- * Typically called from startup().
- *
- * Return: Returns zero on success, and a negative error code on failure.
- */
-int sdca_asoc_set_constraints(struct device *dev, struct sdw_slave *sdw,
-			      struct regmap *regmap,
-			      struct sdca_function_data *function,
-			      struct snd_pcm_substream *substream,
-			      struct snd_soc_dai *dai)
-{
-	static const unsigned int channel_list[] = {
-		 1,  2,  3,  4,  5,  6,  7,  8,  9, 10, 11, 12, 13, 14, 15, 16,
-		17, 18, 19, 20, 21, 22, 23, 24, 25, 26, 27, 28, 29, 30, 31, 32,
-	};
-	struct sdca_asoc_constraints *constraints = snd_soc_dai_to_priv(dai);
-	struct sdca_entity *entity = &function->entities[dai->id];
-	unsigned int port_ch_mask, cluster_ch_mask;
-	int port;
-	int ret;
-
-	static_assert(ARRAY_SIZE(channel_list) == SDCA_MAX_CHANNEL_COUNT);
-	static_assert(sizeof(cluster_ch_mask) * BITS_PER_BYTE >= SDCA_MAX_CHANNEL_COUNT);
-
-	/* FIXME: Currently only a single unshared port is supported */
-	port = sdca_asoc_get_port(dev, regmap, function, dai);
-	if (port < 0)
-		return port;
-
-	ret = get_port_masks(sdw, port, substream, &constraints->width, &port_ch_mask);
-	if (ret < 0) {
-		dev_err(dev, "%s: no properties for port %d\n", entity->label, port);
-		return ret;
-	}
-
-	/* FIXME: OTs should inherit cluster information */
-	if (entity->type == SDCA_ENTITY_TYPE_IT) {
-		ret = get_cluster_mask(dev, function, entity, &cluster_ch_mask);
-		if (ret)
-			return ret;
-	} else {
-		cluster_ch_mask = UINT_MAX;
-	}
-
-	constraints->channels.count = ARRAY_SIZE(channel_list);
-	constraints->channels.list = channel_list;
-	constraints->channels.mask = cluster_ch_mask;
-	/*
-	 * FIXME: dpcm_be_dai_startup() aliases be_substream->runtime to
-	 * fe_substream->runtime, so a per-substream hw_constraint installed
-	 * here lands on the FE's hw_refine(). The FE's channel count can
-	 * differ from the SoundWire port (e.g. a DSP re-channelizes between
-	 * the port and the FE PCM), so skip the port mask on DPCM BE links.
-	 * The proper fix is in DPCM, not here.
-	 */
-	if (!snd_soc_substream_to_rtd(substream)->dai_link->no_pcm)
-		constraints->channels.mask &= port_ch_mask;
-
-	if (!constraints->channels.mask || !constraints->width) {
-		dev_err(dev, "%s: no valid constraint masks channel: %#x,%#x width: %#llx\n",
-			entity->label, cluster_ch_mask, port_ch_mask, constraints->width);
-		return -EINVAL;
-	}
-
-	ret = snd_pcm_hw_constraint_list(substream->runtime, 0,
-					 SNDRV_PCM_HW_PARAM_CHANNELS,
-					 &constraints->channels);
-	if (ret) {
-		dev_err(dev, "%s: failed to add channel constraint: %d\n",
-			entity->label, ret);
-		return ret;
-	}
-
-	ret = snd_pcm_hw_constraint_mask64(substream->runtime,
-					   SNDRV_PCM_HW_PARAM_FORMAT,
-					   constraints->width);
-	if (ret) {
-		dev_err(dev, "%s: failed to add bit width constraint: %d\n",
-			entity->label, ret);
-		return ret;
-	}
-
-	return 0;
-}
-EXPORT_SYMBOL_NS(sdca_asoc_set_constraints, "SND_SOC_SDCA");
-
 /**
  * sdca_asoc_get_port - return SoundWire port for a DAI
  * @dev: Pointer to the device, used for error messages.
@@ -1677,11 +1539,10 @@ EXPORT_SYMBOL_NS(sdca_asoc_set_constraints, "SND_SOC_SDCA");
  * Return: Returns a positive port number on success, and a negative error
  * code on failure.
  */
-int sdca_asoc_get_port(struct device *dev, struct regmap *regmap,
-		       struct sdca_function_data *function,
-		       struct snd_soc_dai *dai)
+static int sdca_asoc_get_entity_port(struct device *dev, struct regmap *regmap,
+				     struct sdca_function_data *function,
+				     struct sdca_entity *entity)
 {
-	struct sdca_entity *entity = &function->entities[dai->id];
 	struct sdca_control_range *range;
 	unsigned int reg, val;
 	int sel = -EINVAL;
@@ -1737,8 +1598,107 @@ int sdca_asoc_get_port(struct device *dev, struct regmap *regmap,
 	dev_err(dev, "%s: no dataport found\n", entity->label);
 	return -ENODEV;
 }
+
+int sdca_asoc_get_port(struct device *dev, struct regmap *regmap,
+		       struct sdca_function_data *function,
+		       struct snd_soc_dai *dai)
+{
+	return sdca_asoc_get_entity_port(dev, regmap, function,
+					 &function->entities[dai->id]);
+}
 EXPORT_SYMBOL_NS(sdca_asoc_get_port, "SND_SOC_SDCA");
 
+/**
+ * sdca_asoc_narrow_dai_caps - narrow DAI channel and format caps to the port
+ * @dev: Pointer to the device, used for error messages.
+ * @sdw: Pointer to the SoundWire peripheral device.
+ * @regmap: Pointer to the Function register map.
+ * @function: Pointer to the Function information.
+ * @dais: DAI driver array populated by sdca_asoc_populate_dais().
+ * @num_dais: Number of entries in @dais.
+ *
+ * Return: Zero on success, and a negative error code on failure.
+ */
+int sdca_asoc_narrow_dai_caps(struct device *dev, struct sdw_slave *sdw,
+			      struct regmap *regmap,
+			      struct sdca_function_data *function,
+			      struct snd_soc_dai_driver *dais, int num_dais)
+{
+	int i;
+
+	for (i = 0; i < num_dais; i++) {
+		struct snd_soc_dai_driver *drv = &dais[i];
+		struct snd_soc_pcm_stream *stream;
+		struct sdca_entity *entity;
+		unsigned int port_ch_mask, cluster_ch_mask, combined;
+		int port, stream_dir, ret;
+		u64 word_mask;
+
+		if (drv->id >= function->num_entities) {
+			dev_dbg(dev, "dai[%d]: id %d out of range (num_entities %d)\n",
+				i, drv->id, function->num_entities);
+			continue;
+		}
+
+		entity = &function->entities[drv->id];
+
+		switch (entity->type) {
+		case SDCA_ENTITY_TYPE_IT:
+			stream = &drv->playback;
+			stream_dir = SNDRV_PCM_STREAM_PLAYBACK;
+			break;
+		case SDCA_ENTITY_TYPE_OT:
+			stream = &drv->capture;
+			stream_dir = SNDRV_PCM_STREAM_CAPTURE;
+			break;
+		default:
+			continue;
+		}
+
+		if (!entity->iot.is_dataport)
+			continue;
+
+		port = sdca_asoc_get_entity_port(dev, regmap, function, entity);
+		if (port < 0) {
+			dev_err(dev, "%s: cannot resolve port: %d\n",
+				entity->label, port);
+			return port;
+		}
+
+		ret = get_port_masks(sdw, port, stream_dir, &word_mask,
+				     &port_ch_mask);
+		if (ret < 0) {
+			dev_err(dev, "%s: no properties for port %d\n",
+				entity->label, port);
+			return ret;
+		}
+
+		if (entity->type == SDCA_ENTITY_TYPE_IT) {
+			ret = get_cluster_mask(dev, function, entity,
+					       &cluster_ch_mask);
+			if (ret) {
+				dev_err(dev, "%s: cannot resolve cluster mask: %d\n",
+					entity->label, ret);
+				return ret;
+			}
+		} else {
+			cluster_ch_mask = UINT_MAX;
+		}
+
+		combined = port_ch_mask & cluster_ch_mask;
+		if (combined) {
+			stream->channels_min = __ffs(combined) + 1;
+			stream->channels_max = fls(combined);
+		}
+
+		if (word_mask)
+			stream->formats &= word_mask;
+	}
+
+	return 0;
+}
+EXPORT_SYMBOL_NS(sdca_asoc_narrow_dai_caps, "SND_SOC_SDCA");
+
 static int set_cluster(struct device *dev, struct regmap *regmap,
 		       struct sdca_function_data *function,
 		       struct sdca_entity *entity, unsigned int channels)
diff --git a/sound/soc/sdca/sdca_class_function.c b/sound/soc/sdca/sdca_class_function.c
index 2483ecca7469..afee01a3645c 100644
--- a/sound/soc/sdca/sdca_class_function.c
+++ b/sound/soc/sdca/sdca_class_function.c
@@ -117,16 +117,6 @@ static const struct regmap_sdw_mbq_cfg class_function_mbq_config = {
 	.timeout_us		= 10000,
 };
 
-static int class_function_startup(struct snd_pcm_substream *substream,
-				  struct snd_soc_dai *dai)
-{
-	struct class_function_drv *drv = snd_soc_component_get_drvdata(dai->component);
-	struct sdw_slave *sdw = dev_to_sdw_dev(drv->dev->parent);
-
-	return sdca_asoc_set_constraints(drv->dev, sdw, drv->regmap, drv->function,
-					 substream, dai);
-}
-
 static int class_function_sdw_add_peripheral(struct snd_pcm_substream *substream,
 					     struct snd_pcm_hw_params *params,
 					     struct snd_soc_dai *dai)
@@ -188,9 +178,6 @@ static int class_function_sdw_set_stream(struct snd_soc_dai *dai, void *sdw_stre
 }
 
 static const struct snd_soc_dai_ops class_function_sdw_ops = {
-	.probe		= sdca_asoc_alloc_constraints,
-	.remove		= sdca_asoc_free_constraints,
-	.startup	= class_function_startup,
 	.set_stream	= class_function_sdw_set_stream,
 	.hw_params	= class_function_sdw_add_peripheral,
 	.hw_free	= class_function_sdw_remove_peripheral,
@@ -441,6 +428,11 @@ static int class_function_probe(struct auxiliary_device *auxdev,
 	if (ret)
 		goto err_pm;
 
+	ret = sdca_asoc_narrow_dai_caps(dev, core->sdw, drv->regmap,
+					drv->function, dais, num_dais);
+	if (ret)
+		goto err_pm;
+
 	ret = devm_snd_soc_register_component(dev, cmp_drv, dais, num_dais);
 	if (ret) {
 		dev_err_probe(dev, ret, "failed to register component\n");
-- 
2.53.0


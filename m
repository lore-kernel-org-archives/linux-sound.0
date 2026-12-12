Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797087327;
	b=HgkAB6m5PG0e7HChxYGTswfW9xLmHBVqvxRHoNj1xCJbdieiGlRDj9wq6PqWTHqFx3fN
	 F3E6L07SluqUi4S1DcAMDWPuNWURiQaEgRSTW9TkBIm/vO9vNlQZ/EcfKZ6fyy04OxRsu
	 744lmZxUyrOS8kF1fqdFFZN/9tpneGV36/lsPyRdnFTVbTQ7VM3VELiCKyExc5SFDnaIF
	 +twRuLq5VI3a0QEVTW7ThZBCQYO9PufqFWCkZBBrPO1gnvg1SqxNtF/yjTIniYQ+LK0zb
	 sx0iP3kRDrLqDFMEHWlWDKbrlGqoKAq3F7nJijRtLAnVyraNYcbfaw3UdsKJPy1njFw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797087327;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=ZGq4uVI/dC6YO6BVF4P1Df+6hRh47cYgs9MB8BZQjRo=;
	b=omNHfNJaF6/wMBnW1qH3LgJXWJtBrUZV25S8UjZ4ilBmUXp8T2+pAmg3wO7iT3M6eo4E
	 XHHQ8eFCwLdaG+Mkjw54r/Oy6DB0U8lWJKaftlK3lNCDezDkiD21DdEsUWm/m7cCDZOAi
	 z9Z3B6wQkiFLBbYOlcVkB7lUIS0mcUMV+3io/GSbhfNFshXmbgTxQI6mA4lxIheSMLd2X
	 2cMyp143tdFLuTGSDAWOl86VqC1nJKG5GBWGuA35VV6g9NIA22gGsf4IRfRHjE8w9UDfc
	 kbh1nBn623srq3a9EQNyJL/YsKLt9DEEF5eOQSUuCdc3H3U8ld57q0+UeA0btVZp03g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=KDX6U1Fq;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Czv2sOyj;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DA64B606A330
	for <linux-sound@vger.kernel.org>; Sat, 12 Dec 2026 14:55:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DA64B606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=KDX6U1Fq;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Czv2sOyj
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BC58aUV733747
	for <linux-sound@vger.kernel.org>; Sat, 12 Dec 2026 14:55:26 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	ZGq4uVI/dC6YO6BVF4P1Df+6hRh47cYgs9MB8BZQjRo=; b=KDX6U1FqapcmjJm9
	8QQgMusDP4i5OnTX30+qXoSxyygekdmwQxmo7LEERwQQKssyatcxLWa7ZzafL2F9
	oyhISYZPaGSRvzvtBsjohj6QOxBmT9qM68OMmnUVaL5s/+Ynxny8JwdiOFS5lH/p
	4CKSQ3hUFqQ8Kb6gO9MKITezP/SSF2lwQPLXtlqaaz07fxJngVzZ29qHs/KzPvU+
	jSJWWUnLu0AAZWB7J6MS+ZniG1GjZul0lJbR09j15r8HWTnPE2v8EttU88T0cExU
	A/qxdWUoYGtr1YKfxD0omSI0+8Kq6ys11yQDYhG9Y52xSNot5o0K9GiTCCCtCdKv
	bww58w==
Received: from mail-pj1-f70.google.com (mail-pj1-f70.google.com [209.85.216.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgyfqrwme-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-sound@vger.kernel.org>; Sat, 12 Dec 2026 14:55:26 +0000 (GMT)
Received: by mail-pj1-f70.google.com with SMTP id 98e67ed59e1d1-3b40b011aa4so2621506a91.0
        for <linux-sound@vger.kernel.org>; Sat, 12 Dec 2026 06:55:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797087325; x=1797692125; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ZGq4uVI/dC6YO6BVF4P1Df+6hRh47cYgs9MB8BZQjRo=;
        b=Czv2sOyj/ofJ8aYdFBtKMrCwIvQEEyDyCfffuRkBDn9fK39q+3pGy9yopq84ecQIAc
         OVzzsOGED7X4NsatHzdq6aY8JfHIWmroM09TLZ41edVeER515ZeJymRCkTpw2ZrT0PdA
         bYJaoCw6wsV6exBiEtC956i/Wgs8JDtQJl+6wv0HfTv8wAUWahQiT9GVM3aGX8e3oSdG
         +4vzjyTqlAr3OzXXMp5w7eiqfOLi0XpHi6SlWLS5oMWuc9VCDfKYKB/FNGz2r5Aqqjsn
         H+nHi5Dry+WOszcuy1PyO2KY9x/INVH7HBNpss783sfR0MZH/bXlQzSp90CQ6EELSYqA
         nhsw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797087325; x=1797692125;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ZGq4uVI/dC6YO6BVF4P1Df+6hRh47cYgs9MB8BZQjRo=;
        b=OYB6noo7mo6TRvJZy4Q5UzDfB+8OIpF3rBOA9YTL/ml+y/W3C+OcFEtOJwEo45FD2W
         NwZ9e0Zw7kfLqBJ18jpt1TJsMR42OCE8tgRDfYrS0S8rPR3OJwsubx3MD+7YC8n+CgxG
         vWYnY+upynqYk3fzZhwHGmF0b3+jcqZWetAfvNayw43Lt2Cv3fzW6/aTXpWX3gpX/T9N
         wuca8qJqlGsR0i1apU3+a4PyxkcE0V9cnyRDfImF5EVazQrBTktACMouy7oNK788OJF3
         qjTyQS8x/zkD6ykPFzobmjaO03FjM23xoEyo1WeVg/LwtrMiHyrjtF4DQStxAjOJQ2gO
         gFvQ==
X-Gm-Message-State: AB4q+uFYhH7IF8SFPx0iZJDibS70NKu44pFVG5nexEsBSxFGOnQDoTKu
	Ve3aJ/OhMpKHgMTBT5JPKHOmB+IfF/YL5Uv6H290SvJOrAedeV4AuWlOeFGRYfJCGeCmZmK4bRm
	u9hDBL29c41nKS3T0NNgcydH6hE9VCpgNjs9A+zSLBTdS7s6kpvZyUtcxCtgtKmHAhg==
X-Gm-Gg: AZFdTZc7sWA8RBrJwV9mrZd9v/a0/2/GdoSoBPv9UF7WDyKq1PlEMg/iu/eQx3ozssb
	G3JzGy138VFI2hiXHT+IjKp7NCK5wNh7yAKet2dZkq1m1OGSebRQHsyVCk9/um5Tnc1c8rf1CwA
	LhLFuQPuVwMbPyKdrwIjO7wl6gA/ZWH/AxJbJQUWCzKafYyiC8kEyZGIDqoW/WqRFGOFeoku4bd
	lXh2XWBWii3wTROjYcFFqyyBnmSsQy0kpVrNmzMgYbCdGzbulNlZ9fj1VLDqHqe097NH8iIWpqS
	HGf0aS7O2lK83E/fGaqAeeErzjLdfrPHT5qFdTmUAJg/jCNp0ipJS3OFp5S46PwUrBIwp5DAGCA
	BWGfyXZyKTJ70BTGG8RNi9vEvLifmsTkojNY1yf2z1JBJXoY1/u3/d2FWgz6xbxwYOFNB6Mtx4k
	veVA==
X-Received: by 2002:a17:90b:3b4b:b0:3b5:cf2c:be6 with SMTP id 98e67ed59e1d1-3b8ea0305e5mr665295a91.64.1797087325347;
        Sat, 12 Dec 2026 06:55:25 -0800 (PST)
X-Received: by 2002:a17:90b:3b4b:b0:3b5:cf2c:be6 with SMTP id 98e67ed59e1d1-3b8ea0305e5mr665279a91.64.1797087324782;
        Sat, 12 Dec 2026 06:55:24 -0800 (PST)
Received: from hyd-e160-a52-3.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8d710a0f4sm5167941a91.11.2026.12.12.06.55.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 06:55:24 -0800 (PST)
From: Gopi Chandra Sekhar Reddy Kanala <gopi.kanala@oss.qualcomm.com>
Date: Sat, 12 Dec 2026 20:25:06 +0530
Subject: [PATCH v3 3/3] soundwire: qcom: force runtime suspend across
 system sleep
X-Mailing-List: linux-sound@vger.kernel.org
List-Id: <linux-sound.vger.kernel.org>
List-Post: <mailto:linux-sound@vger.kernel.org>
List-Help: <mailto:linux-sound+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sound+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sound+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sound+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261212-qcom-swr-system-sleep-v3-3-b4d5d0237c39@oss.qualcomm.com>
References: <20261212-qcom-swr-system-sleep-v3-0-b4d5d0237c39@oss.qualcomm.com>
In-Reply-To: <20261212-qcom-swr-system-sleep-v3-0-b4d5d0237c39@oss.qualcomm.com>
To: Srinivas Kandagatla <srini@kernel.org>, Vinod Koul <vkoul@kernel.org>,
        Bard Liao <yung-chuan.liao@linux.intel.com>,
        Pierre-Louis Bossart <pierre-louis.bossart@linux.dev>
Cc: linux-sound@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org,
        Gopi Chandra Sekhar Reddy Kanala <gopi.kanala@oss.qualcomm.com>
X-Mailer: b4 0.13.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797087311; l=4351;
 i=gopi.kanala@oss.qualcomm.com; s=default; h=from:subject:message-id;
 bh=9S6WeKV3m/pBqpoBXzr+1cPpa5szR9LVXpsjbaD8qiY=;
 b=txRUZPDVQNlePZIJvQ8JTRJmtLL2xjcPVTE1b1DOdreBGUQqZ32y6F2AVNYMRzZFYLBD4NEZD
 NFbuJOLcBaqAVg0URRYMW0S6EZmXbpxfIpyl9qzasXFcc6ioJzNBGu/
X-Developer-Key: i=gopi.kanala@oss.qualcomm.com; a=ed25519;
 pk=4bCmbkbT6dfZt13k29qAL6yx8zUQ6p+yOdkRBH8lzXQ=
X-Proofpoint-GUID: E9-hM5uysSmfTHANQMx56uzddCxP_qQk
X-Proofpoint-ORIG-GUID: E9-hM5uysSmfTHANQMx56uzddCxP_qQk
X-Authority-Analysis: v=2.4 cv=Yuya1IYX c=1 sm=1 tr=0 ts=6b1d605e cx=c_pps
 a=0uOsjrqzRL749jD1oC5vDA==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=EUspDBNiAAAA:8 a=qZ3Yeo_zmW5oFMaGhMQA:9 a=QEXdDO2ut3YA:10
 a=mQ_c8vxmzFEMiUWkPHU9:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEyMDA1OSBTYWx0ZWRfX3dWvV8ZFRo2O
 G09LdKstvsFRbNiOxlInxriHWXXCkZv63Pq93LDRyfbLdbTy+/gOWs4QupYwHXog6fI/HTpKOpk
 qkE/hsh2W1PEScZ+MYUGGNmeHPRCZS0=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEyMDA1OSBTYWx0ZWRfXzMa6aBeZavj2
 QpA3AXBq//jFZkVkvXD4lD+KJWUGTtTbh1pScp17lqMgovH1/PO9L2oB68YYnr2CBNsp1eia54A
 HWWQ9Fe6CZCQGKEHBmuXOnQM4psKUNIJ3lRzwr1jCnwuESSSfaCWZ1VhQ+RQmDVJfQxlqmx5E2/
 1YVk2pHj381z5DzIiZJcQTgKXHhWiQ1pNa5+JSwnSl/kul3PTOSS7Nm4pW8rboPV7sVHW5hmM6k
 tK3lxnLxNQaF8Jn7IHrp+BXB8TsSPU6ywh+j6QTZURJk3WXhhqYRKBWrAfjIkxHGHZOa84DImlT
 JcvZ08ocskYyWmd3tHrRKd9NxLY5VckFWwpki+d8xmgSdT4Hf/MsxY+dWInSq4mzG9rev/ZFBh9
 oFgFK0Pg0A+Anq2V6JOrn9eLcEo2D0qnfY5X64ik25OmdeloUMNhU25ehpbFq2TlMA1qyHkEs0l
 E7Ohh0R8eGcUALNiAbw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_06,2026-12-12_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 suspectscore=0 bulkscore=0 malwarescore=0 adultscore=0
 clxscore=1015 lowpriorityscore=0 phishscore=0 spamscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612120059

The controller only implements runtime PM callbacks and relies on
runtime suspend to stop the bus clock, gate hclk and arm the wake IRQ.
That is not enough across system suspend: from the prepare phase until
the complete phase the PM core holds a runtime PM usage count on every
device, so a controller that is runtime active at that point stays
active until the system resumes. This happens when suspend is entered
within the 3 second autosuspend delay after bus activity, or when a
peripheral driver resumes its device from its own system suspend
callback, as the SDCA class function driver does to quiesce its
interrupts.

The bus clock then keeps running and hclk stays enabled for the whole
suspend. On Qualcomm platforms the LPASS clock votes behind it are held
as well, which keeps CX and DDR from collapsing in s2idle.

Add system sleep callbacks that force the controller into runtime
suspend and undo it on resume. Only do this when it is safe to run the
runtime suspend path with the peripherals still attached:

 - The bus supports clock stop. Without it, runtime resume resets the
   bus and only re-initializes the peripherals it saw detach, which
   peripherals that were never runtime suspended have not done.

 - No stream is set up on the bus. A set up stream stays prepared and
   enabled across system sleep, and nothing programs its ports again
   on resume. Forcing the suspend during playback left the speakers
   silent after resume on Glymur CRD.

A multi-master dependent has no bus of its own, as probe returns before
sdw_bus_master_add(), so these checks cannot be made for it. Its primary
keeps it runtime active through a device link and is suspended before
it, so only force the dependent into runtime suspend if its primary was
forced. System resume handles the dependent before its primary as well.

A controller that is already runtime suspended is left alone, so runtime
PM is not disabled for it any earlier than before.

If nothing on the bus was active when system suspend started,
pm_runtime_force_resume() leaves the controller runtime suspended, the
same as a controller that was runtime suspended before sleep, and
swrm_resume() unmasks its wake IRQ in the same way.

Signed-off-by: Gopi Chandra Sekhar Reddy Kanala <gopi.kanala@oss.qualcomm.com>
---
 drivers/soundwire/qcom.c | 41 ++++++++++++++++++++++++++++++++++++++++-
 1 file changed, 40 insertions(+), 1 deletion(-)

diff --git a/drivers/soundwire/qcom.c b/drivers/soundwire/qcom.c
index fdea800f3a4e..7935d16b59d6 100644
--- a/drivers/soundwire/qcom.c
+++ b/drivers/soundwire/qcom.c
@@ -251,6 +251,7 @@ struct qcom_swrm_ctrl {
 	u32 slave_status;
 	u32 wr_fifo_depth;
 	bool clock_stop_not_supported;
+	bool sleep_forced;
 	/* Per-Slave SCP_ADDRPAGE1/2 shadow; -1 = unknown. */
 	s16 page1_cache[SDW_MAX_DEVICES + 1];
 	s16 page2_cache[SDW_MAX_DEVICES + 1];
@@ -2202,9 +2203,47 @@ static int swrm_runtime_suspend(struct device *dev)
 	return 0;
 }
 
+static int swrm_suspend(struct device *dev)
+{
+	struct qcom_swrm_ctrl *ctrl = dev_get_drvdata(dev);
+	bool stream_set_up;
+	int ret;
+
+	if (pm_runtime_status_suspended(dev))
+		return 0;
+
+	if (ctrl->mm_role == QCOM_SWRM_MM_DEPENDENT) {
+		/* no bus of its own; the primary is suspended first */
+		if (!ctrl->peer_ctrl || !ctrl->peer_ctrl->sleep_forced)
+			return 0;
+	} else {
+		scoped_guard(mutex, &ctrl->bus.bus_lock)
+			stream_set_up = !list_empty(&ctrl->bus.m_rt_list);
+
+		if (ctrl->clock_stop_not_supported || stream_set_up)
+			return 0;
+	}
+
+	ret = pm_runtime_force_suspend(dev);
+	if (ret)
+		return ret;
+
+	ctrl->sleep_forced = true;
+
+	return 0;
+}
+
 static int swrm_resume(struct device *dev)
 {
 	struct qcom_swrm_ctrl *ctrl = dev_get_drvdata(dev);
+	int ret;
+
+	if (ctrl->sleep_forced) {
+		ctrl->sleep_forced = false;
+		ret = pm_runtime_force_resume(dev);
+		if (ret)
+			return ret;
+	}
 
 	if (ctrl->wake_irq > 0) {
 		synchronize_irq(ctrl->wake_irq);
@@ -2217,7 +2256,7 @@ static int swrm_resume(struct device *dev)
 }
 
 static const struct dev_pm_ops swrm_dev_pm_ops = {
-	SYSTEM_SLEEP_PM_OPS(NULL, swrm_resume)
+	SYSTEM_SLEEP_PM_OPS(swrm_suspend, swrm_resume)
 	RUNTIME_PM_OPS(swrm_runtime_suspend, swrm_runtime_resume, NULL)
 };
 

-- 
2.43.0


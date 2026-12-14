Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797254266;
	b=Wqkx64Ep3GJ/GViBbseS5Nk/a/ALnc0CWwaTyy9F1oROILhBjIg0oMSeaUAHKPeC9/V1
	 2arFbYee5+0koxjI/o6aX8JSA9uGIRMlf7kxWpOTgr7hwAPiXdMlbGBus/3eKGAuS2IwD
	 FJfjhxYNyaOywegxzkI3leBqnAGAYKhabT7P2uAnAie//mMCWVCPR+AACc1j2iLgqJHRB
	 tR/3NhzTsQGPwwedIpJcmjRJ7mVuBx11Jm6BUaQhw7yJCmmv1gOQLMupkIPiEdm1o2Ypi
	 bygFhlPeOwwZH3fVDqy0NBWDLYuM7WmieOES/OZuyS/Yy8ikQYhBYBIcOTgwxVs+elw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797254266;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=4gGvilcgOUArJT6IO18dY6o+HwUCJuLlRCoed/kULBs=;
	b=IEKG/RIvakD9HiFAH4yfyfR/EwLbWzKLZSoQn0QgmcGMS/RRzl+dx1rf84J2lyaxCcef
	 BlxGXLLmwGVT79YunJkk/mTcVrvmlgVGBLGxOcon6qhv7Hxxlsk/xmRD2CcEmOrPgumgw
	 EAnGUzfQ2AnaS3BG6pRjs5T3FUjL/5s5/El6rpHm6sNgUn/foB/fGPfDCJAsocVzj5TcB
	 PxKRg1Zj3QVN114l/MB1eCnKCgi+mzKakBsJZ7sobbJCeMrFfuCj8wYHd2gGQ66wYbC4p
	 1jMsVylQP8XZIkR1yt5YuQ4nPNgn1xIa/xqbJdnUKnEli1ba93JPQs25cH5U2y7Ey2w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=HWTjnfQ+;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Ri0RWyuA;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7B135606A68F
	for <linux-sound@vger.kernel.org>; Mon, 14 Dec 2026 13:17:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7B135606A68F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=HWTjnfQ+;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Ri0RWyuA
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEBHYPa1966751
	for <linux-sound@vger.kernel.org>; Mon, 14 Dec 2026 13:17:44 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=4gGvilcgOUA
	rJT6IO18dY6o+HwUCJuLlRCoed/kULBs=; b=HWTjnfQ+iPsVxMmm5uLqF/VZkm2
	N+MHrzULiejhgZyAlYasKXC2VOPviQenDxjgFkelL9KhDxctgaOj7mvb5wIRQAta
	bP8yzn0ObM9AvGBKSJurV+torCvDbL1g8eeNFldRh+Ud5olInealSuqXO16BsC6L
	74snMPqXiE+/YZ5bS7QGejyrixjAlvpCgrpi4bTeb0jmcGYQNGdu+o7kUK/SVkgN
	61Dh3We38vpvHT+HXaa1lnRiVrcBJhw776tQ04+V+vQmFCNUQDrE/0IA8mYkZ1/D
	DcBuvAg9CR/0yIS0/Dr7pi8HBU6uEW4XZKTcF7dRebXVZXo5Bk5n6CpLG4Q==
Received: from mail-dy1-f199.google.com (mail-dy1-f199.google.com [74.125.82.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjdnu8un4-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-sound@vger.kernel.org>; Mon, 14 Dec 2026 13:17:44 +0000 (GMT)
Received: by mail-dy1-f199.google.com with SMTP id 5a478bee46e88-386c3309469so6423971eec.0
        for <linux-sound@vger.kernel.org>; Mon, 14 Dec 2026 05:17:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797254263; x=1797859063; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4gGvilcgOUArJT6IO18dY6o+HwUCJuLlRCoed/kULBs=;
        b=Ri0RWyuAMPOr7917bVcQlzb+jmNsJU7rpE9mdLAr1DErf1FU8ZF7X/GQZw86jhPUVD
         qPR8ucLYp7tvPcRY4TRHcG9nGUFElA+zpqR1zPbVjuTwRo9nAy6GD2YvgHebot4Iw084
         shpqEj6ZMwx/Sh64ll4XVwmsXCGZOjQNgMWBZJUwSTP4vXFb6fN4jaF2m/OR1fDlopjQ
         IrEwfRGs/HQMr0JQuvI+NfsQXyEJfxPFfn2kuLQxS2PLrnOK4UrhdCSRBkqjZm6Hbt5T
         8OuHVsv++65gesVcJRTRIX71gqXs8Q4dnm+24YQfvIC71PODpKycjYcQP4tMjofQxDay
         1nIQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797254263; x=1797859063;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=4gGvilcgOUArJT6IO18dY6o+HwUCJuLlRCoed/kULBs=;
        b=PS4Id+yBnnWG4VK32vGcfvQ6QyCToGZpYM39wCFqOxK0VCZpiL/AXT30Za7pwNB2qr
         f5JVN2s53eRP9V4bNqtQjhaSozByS1x38imUl3ara8vakqQyGn0BY2u03+pbQbAXtP1I
         sUejJTYhdI+UVN1JsL/hxhepiqtwRtB/EgqB7QHZRWu66jFZYdqWhk1Bjl0BUtqg/4jN
         QCIhbNvlgxn1dcvXq7PZTDHX8sWkYTKoIvHj1gg0e47otpwCd8rp0xTshIRvMLygwx/d
         4oP7LXe5bhb+rpgAZRpXRja/D74pTyE3+ArfmZvp5KGB0QNXIr8MqUM04jVEGwL3Hy4K
         NxaA==
X-Forwarded-Encrypted: i=1; AL+hErEiBGZrJJ8KCsFK+o5YsG959b9OY5hF01XhM0DolJQJ/OJN0Nd+aqiJlL2Twk+o8TbPq09slKdXyCa9mQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uEVBIPNFbCS8TfKITpzTaV2fLi7dkgc4FA9hSZdUatSSDzyjUsU
	PgY8m5xC91OKLHYAh/R12AiyiUBKiO5A9DlmhZlLG5AcDJEUYnoUO0b0fjCFQcPbR1BxZkxTIGA
	3WFY0VmDwK6DpTE7SX6VNbrr1W2yO2ksl0Bt4/f3Y1CWhHtga9NrOMmBJ9ptOLQjO+w==
X-Gm-Gg: AZFdTZcftFiG5fGA74FXHEoqOakI0bRaEvhGocjXiRzB8ti7HVvyZ6PHlHcCCWDdMWw
	l6ISw1Z9EhqnLcD5QEAmnxaCQpsDq/CtpkZ0k9I9u9+Tw9l6b0NvKH5Z9A+cYhewvEUJxEVdUxT
	xy6gqy52cSCEPkBYR9TSw+jY2YLJ80QUphRm2THy3UaLu6o/uORuEXWTmX4/pzhJeGeHbKTR+KH
	F/mXf75kbupVNIErlNSpvs4oTgGgM0MA/dXSX+uIUUwV6a5bMP8bThi5ZVEaLjLEkE3NZJnNVe2
	fjtOQ6ym7HHKfDai+B+NMoBcBOoz3tkYOWyTxmMfYqgZELrSHt8uRNENxfzX2KZ2SCzf5/1QNm+
	8FlSFqn10Es3jXzC62fCZmrTE7KciGMhxNrnlXY5Eo/f802PRftk4wBrfg/AIRy3riXo8EikU85
	euqSb28JQ8N3vxyBQ1FkgL1JLs/5GX2K4/livH2dH5x6z2
X-Received: by 2002:a05:7300:72ce:b0:389:c077:ce9 with SMTP id 5a478bee46e88-389f6315cebmr8151601eec.10.1797254263232;
        Mon, 14 Dec 2026 05:17:43 -0800 (PST)
X-Received: by 2002:a05:7300:72ce:b0:389:c077:ce9 with SMTP id 5a478bee46e88-389f6315cebmr8151565eec.10.1797254262631;
        Mon, 14 Dec 2026 05:17:42 -0800 (PST)
Received: from QCOM-aGQu4IUr3Y.qualcomm.com (i-global052.qualcomm.com. [199.106.103.52])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f758f7aesm42541164eec.6.2026.12.14.05.17.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 05:17:42 -0800 (PST)
From: Shawn Guo <shengchao.guo@oss.qualcomm.com>
To: Bartosz Golaszewski <brgl@kernel.org>, Vinod Koul <vkoul@kernel.org>
Cc: Bjorn Andersson <andersson@kernel.org>, Linus Walleij <linusw@kernel.org>,
        Bard Liao <yung-chuan.liao@linux.intel.com>,
        Srinivas Kandagatla <srini@kernel.org>,
        Pierre-Louis Bossart <pierre-louis.bossart@linux.dev>,
        linux-arm-msm@vger.kernel.org, linux-gpio@vger.kernel.org,
        linux-sound@vger.kernel.org, linux-kernel@vger.kernel.org,
        Shawn Guo <shengchao.guo@oss.qualcomm.com>
Subject: [PATCH 2/2] soundwire: qcom: Reinitialize the controller after it lost its state
Date: Mon, 14 Dec 2026 21:17:21 +0800
Message-ID: <20261214131721.52837-3-shengchao.guo@oss.qualcomm.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261214131721.52837-1-shengchao.guo@oss.qualcomm.com>
References: <20261214131721.52837-1-shengchao.guo@oss.qualcomm.com>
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
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA1MiBTYWx0ZWRfX7x9mx7AFQLpq
 lIoWkNUj429eD5/1pxsZrYzFdIIdsiBMpjaesmjw7iACcdkDQwXRJvILEWeQ8arRH+EMrKeIlJ7
 nypdpf2lfpWSplvmruBp0d4Xjti0xv25IIkbXh9v7GHKAGgEsdZ1PGllkijaofImE4ZViY431BP
 c+WKOaMKeaMqWhxajKF13OE6r7tjQbLx2zuqUpOiKFCFhiXPwkzAT5bp2L9bDZVr8eaYyrlK0Q3
 yFxM5d1Cdwh0Q96psdO03SvWTQkYzcWzPqaHRtAymVO4qXP2ppeA5r/QCfjRAEz6YBYwOJrVdx7
 fBQ3IlY+eHcjbPMoXWn8Xqf5dz2JGkdGX1EfWigNWM9TEyisCCRIuItvCYRRegZly7DW14I1xQg
 hwcjFLUJZxz58ZjWWDYhk5VpL9+jl4tLBeVmWSbapKIAVw4Qkoxm2cPQCFOyyVE5j0XfNETJXQd
 EH8W5qk8MoAE7o5Wj4w==
X-Authority-Analysis: v=2.4 cv=KqzYSmWN c=1 sm=1 tr=0 ts=6b1fec78 cx=c_pps
 a=cFYjgdjTJScbgFmBucgdfQ==:117 a=b9+bayejhc3NMeqCNyeLQQ==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22 a=EUspDBNiAAAA:8
 a=vw-1LKpL4JjMmcbvTJcA:9 a=scEy_gLbYbu1JhEsrz4S:22
X-Proofpoint-ORIG-GUID: tyEroL4-CLZHqY-8IjK_ie4CyRCz9zGT
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA1MiBTYWx0ZWRfXyajiXvJ8ZNfa
 o1WDga3HAXeHhwbaNLatH6GY3FKFVH/TMt9A4857qhedbHTaEmT/bEAk8K/v7AG4XcW29iXJK1n
 /sSFu66M9ilu49SignYerz5jSOxzoxg=
X-Proofpoint-GUID: tyEroL4-CLZHqY-8IjK_ie4CyRCz9zGT
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_03,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 suspectscore=0 phishscore=0 impostorscore=0 priorityscore=1501
 bulkscore=0 lowpriorityscore=0 clxscore=1015 malwarescore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612140052

The SoundWire controller loses its register contents when the LPASS is
power collapsed while the controller is runtime suspended, which happens
when the ADSP restarts while audio is idle. If its peripherals support
clock stop, the controller only restarts the clock and exits clock stop
on resume, which can't bring up a controller that was reset. The link
never comes up and playback fails with -ENODATA:

  qcom-soundwire 6b10000.soundwire: swrm_wait_for_frame_gen_enabled: link status not disconnected
  qcom-soundwire 6b10000.soundwire: link failed to connect
  qcom-soundwire 6b10000.soundwire: swrm_wait_for_wr_fifo_avail err write overflow
  wsa884x-codec sdw:1:0:0217:0204:00:0: ASoC error (-61): at snd_soc_pcm_component_pm_runtime_get() on sdw:1:0:0217:0204:00:0

On resume, check the enable bit that qcom_swrm_init() sets in
SWRM_COMP_CFG. If it is clear, mark the peripherals unattached, since
they lost sync with the bus, and reset, initialize and enumerate the
controller as is done for controllers whose peripherals don't support
clock stop. Once the peripherals attach again, the core initializes
them and their drivers sync their register caches.

Pulse the audio CGCR reset before the check, as the clock stop exit path
already did, so that the controller registers can be read.

A restart of the ADSP while the controller is runtime active is not
handled.

Signed-off-by: Shawn Guo <shengchao.guo@oss.qualcomm.com>
---
 drivers/soundwire/qcom.c | 34 +++++++++++++++++++++++++++++++---
 1 file changed, 31 insertions(+), 3 deletions(-)

diff --git a/drivers/soundwire/qcom.c b/drivers/soundwire/qcom.c
index ad28a0fa345d..cac40d1d5627 100644
--- a/drivers/soundwire/qcom.c
+++ b/drivers/soundwire/qcom.c
@@ -2076,9 +2076,26 @@ static void qcom_swrm_remove(struct platform_device *pdev)
 	clk_disable_unprepare(ctrl->hclk);
 }
 
+/*
+ * The controller can be power collapsed while it is runtime suspended, e.g.
+ * when the ADSP restarts and drops its LPASS votes. Everything programmed by
+ * qcom_swrm_init() is then back at reset values, which a clock stop exit
+ * can't recover from. qcom_swrm_init() always sets the enable bit.
+ */
+static bool qcom_swrm_lost_context(struct qcom_swrm_ctrl *ctrl)
+{
+	u32 val;
+
+	if (ctrl->reg_read(ctrl, SWRM_COMP_CFG_ADDR, &val))
+		return false;
+
+	return !(val & SWRM_COMP_CFG_ENABLE_MSK);
+}
+
 static int __maybe_unused swrm_runtime_resume(struct device *dev)
 {
 	struct qcom_swrm_ctrl *ctrl = dev_get_drvdata(dev);
+	bool reinit;
 	int ret;
 
 	/* no bus of its own; the primary restarts the link */
@@ -2093,7 +2110,20 @@ static int __maybe_unused swrm_runtime_resume(struct device *dev)
 	clk_prepare_enable(ctrl->hclk);
 	enable_irq(ctrl->irq);
 
-	if (ctrl->clock_stop_not_supported) {
+	reinit = ctrl->clock_stop_not_supported;
+	if (!reinit) {
+		reset_control_reset(ctrl->audio_cgcr);
+
+		if (qcom_swrm_lost_context(ctrl)) {
+			dev_info(ctrl->dev, "lost context while suspended, reinitializing\n");
+			/* The peripherals lost sync with the reset bus as well */
+			sdw_clear_slave_status(&ctrl->bus,
+					       SDW_UNATTACH_REQUEST_MASTER_RESET);
+			reinit = true;
+		}
+	}
+
+	if (reinit) {
 		reinit_completion(&ctrl->enumeration);
 		ctrl->reg_write(ctrl, SWRM_COMP_SW_RESET, 0x01);
 		usleep_range(100, 105);
@@ -2110,8 +2140,6 @@ static int __maybe_unused swrm_runtime_resume(struct device *dev)
 		qcom_swrm_get_device_status(ctrl);
 		sdw_handle_slave_status(&ctrl->bus, ctrl->status);
 	} else {
-		reset_control_reset(ctrl->audio_cgcr);
-
 		qcom_swrm_program_mm_sync(ctrl);
 		/* dependent was resumed first via the device link */
 		if (ctrl->mm_role == QCOM_SWRM_MM_PRIMARY && ctrl->peer_ctrl)
-- 
2.47.3


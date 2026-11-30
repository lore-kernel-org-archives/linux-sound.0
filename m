Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796022843;
	b=cMs8AWLM1s47IAtLbRsyLqGsrFD3neERnJnxu4fYfG//5wTsRhsUxS6z9B5Du/SjKcDq
	 YNoeIB4ba6fAFn18vDeFBsOthoApJYyv5AjUQJqFXBP6Wc8FDd+hDBPFTX7oej4i1tVKd
	 CxohltnP3QDUx631sfe95eEQPzgb2sc6oCoc/7liyhQspaVDMdZ69+4suyxrIY8mH/Xm8
	 4oQM0txxvQcIrsQRPzeS3h91fKxIJqVuT4DtbGNp3Z5vGP4Xwc/PKmfdGbfXKu1/Fz+OL
	 +cdkdpzDValbB+irIjPIK9neYqSXknpZbu6zL4tiT4K0Yy7D96A1PttYqOTl4yc4Msg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796022843;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=8YEXclx5BHKL1ysuGAyOT0sJpE86+TbBtdzm7jLkoPM=;
	b=wNxk6cxvvtkV6tVMfUIAj5uVbCs+kanVlFog/i63k1h6v0r1L2TYY7UPv9pWzfZUA96w
	 H/B2Bl0Uqy0JFp+/gX7DPMIUKbc2z1RBC4k10Zlo07KzkBCtt2QFRqQ5wi9wGv8702ixx
	 +VM/CosVDvtu1cc9Aiym7vV7009R+mEEo6Bse6bOQg7ZllAZ2oTYvNrRg4WCni9Yv+B5E
	 19+B4ADYCiUDg6QgyS7Kjo2su7LVG3GcJEvuA6whjsvAnKrdHUNXvxzJJY02TgYvRcGK2
	 moB+ddxVOp3jxwukYi5bdgKLzJtU3C+nTdX5qEB+9+gBP56PsHnzCigHK8ChUhiKk5Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=aeF2wlzi;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=GIJ576Hr;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 90BF6606A31C
	for <linux-sound@vger.kernel.org>; Mon, 30 Nov 2026 07:14:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 90BF6606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=aeF2wlzi;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=GIJ576Hr
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AU6n6tn1639887
	for <linux-sound@vger.kernel.org>; Mon, 30 Nov 2026 07:14:01 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	8YEXclx5BHKL1ysuGAyOT0sJpE86+TbBtdzm7jLkoPM=; b=aeF2wlzip+p0w8NX
	YV1p1FPmBzs0hmY2XC9Ak4a+rQtxk+1e9lTbA7ZKTjSkFGY8XW/ef9QwPPVrXzsU
	WTlw4biYR10HgF4JRPo5FXJO3/aR5DgDPDCU2l9NLv6P/SZ70T9nVCMf4jiRZqJR
	Je6rN9f1JJ2MCZEtokpLgNpD5p9VWf2hCHqCut+qPHgg6IuOQYHWGnJYCmDwNNnH
	t1iaAI7WVMbhHeDhOkJzmD3c3s0EqwD0j7w7E1MEBtIkfManiLm70KGMQ+b1pRAa
	P1WBIq4W90sgDKr0DkGdyN6ooK8YTPcVvO7kCBNEMyC/YTJIkbidosmbY1NA8QHR
	+FItJQ==
Received: from mail-pf1-f197.google.com (mail-pf1-f197.google.com [209.85.210.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9477g328-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-sound@vger.kernel.org>; Mon, 30 Nov 2026 07:14:01 +0000 (GMT)
Received: by mail-pf1-f197.google.com with SMTP id d2e1a72fcca58-8b60129a46eso1775499b3a.1
        for <linux-sound@vger.kernel.org>; Sun, 29 Nov 2026 23:14:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796022841; x=1796627641; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=8YEXclx5BHKL1ysuGAyOT0sJpE86+TbBtdzm7jLkoPM=;
        b=GIJ576HruozRI8C/bi0L0ns4tSOCoYxgkQrdC6GSSdLOypbmRarPCM0WjO1y/NFD+R
         4v2+PZlOJFeHx9umKMoryQoAV0q5geFA5K0d5wzFpGHKI4aQy8nDPNYLXfpK2Tjy1ABZ
         TsuxcTTgYtoeN7qkbKyrHa6kWRE6z3NH4e658yuiJxKfOv5LzC0iWl+xYQbIjwpbBcPm
         RYEjraobwdiMHztGMmhpdGxj2Rgm8cdDwk+0IM3N1LzV0OSs/fj+/OUzkgndHAVaUMqm
         lHnbNjtKTB4PP0VflAnzb4DJimJ7/cNJFmlGgMicLaaXZNhpdUFkhjqsB0J6cg5D4eXx
         2ifg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796022841; x=1796627641;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=8YEXclx5BHKL1ysuGAyOT0sJpE86+TbBtdzm7jLkoPM=;
        b=EDiNNZP6g72bImnd7mITNWlVKVxvdN74fJAZGw7zNMBg8l69F4eW6uzOsPdE/ZM22a
         MYght/ALWDot9gTNuP5gHRlWvS7w5RAt9oTWlzfMpHviswmScrEW+8qAOokXjBaEf92/
         uKNqX3M+NRMrgdNNqlNEMFMu0/+6mKWhs0KiOsak/RDxn2aUg7x9TAmI44AjDMcXfO1I
         IKNlx91O6KSFrUU/nxc+oAww8N5XZFIwJu9gl8fLNZEWVcIoHpOczHsAtX6hymG8eMVc
         ThepQp0w3s+FJBmwfO5A89oLcBnBvVL/mUWyqLdb/nS4BfRjxjl5dsJQMp0LbYRrSyVY
         4vWw==
X-Gm-Message-State: APuU4Z+MIuxqe3FVQZ6tAM7q3wDcIZJsByjy9dAGFoprAim71IOLozIN
	WRfa3Apqpr9Hk7mR8xUSMlAud5K4r/fouEITUqCcxZKAnx5BTwyKCuNi2SRb0WThzZn6kbGN2cS
	/2mHCA7rytL10+l2PZbdvY2v7XlEGU9atNF52PE3UNZHzCjqsW3lFAjGb+CKyut6npA==
X-Gm-Gg: AZFdTZccxXCrUq52d/UZlkYubxsR3H3uWBIFChotDRb8/ZM3gPW2IoSteHXmrWg6k2v
	xom50nrgugKRitloLM2NaQrySLe8DCYamxJVhmjDfbuLfjQaN8Nkuzdj6J5nv7KlThsn5Ng0eJH
	vZcal8tlugOhvFmydncWXpHycFp0fyMORqgB2eqijc4c2yf8MKvdgXgzwFgCqdrMHWb3zubUaYv
	/+D2nrWXXqIVRGAo/fyZyMN/q3E8Tz7On+nchM2DJmvmm6fzRKHDDK87lm6XmgMC3CtXaGQ4uH2
	NADnfBs+p7dfVIIfPUHXZ8Ap3/s89o5qIXV+lWSi/LoIBHbIJC3yW3fdxMPtrlJilsRJrf0CmpK
	AhAS0F7aSnikXb0z/GlwUjVgE4UELMyckj1Ekfnx3ZHASRhCurjLySzOiXG1hulUjlUPyCmihzq
	oR0w==
X-Received: by 2002:a05:6a00:2389:b0:8b3:bf6b:6d2d with SMTP id d2e1a72fcca58-8c87c38b46dmr31276980b3a.34.1796022840618;
        Sun, 29 Nov 2026 23:14:00 -0800 (PST)
X-Received: by 2002:a05:6a00:2389:b0:8b3:bf6b:6d2d with SMTP id d2e1a72fcca58-8c87c38b46dmr31276962b3a.34.1796022840212;
        Sun, 29 Nov 2026 23:14:00 -0800 (PST)
Received: from hyd-e160-a52-3.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8c87077fe3fsm17660310b3a.4.2026.11.29.23.13.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 23:13:59 -0800 (PST)
From: Gopi Chandra Sekhar Reddy Kanala <gopi.kanala@oss.qualcomm.com>
Date: Mon, 30 Nov 2026 12:40:44 +0530
Subject: [PATCH v2 1/2] soundwire: qcom: use the current PM macros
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
Message-Id: <20261130-qcom-swr-system-sleep-v2-1-4f65a868813d@oss.qualcomm.com>
References: <20261130-qcom-swr-system-sleep-v2-0-4f65a868813d@oss.qualcomm.com>
In-Reply-To: <20261130-qcom-swr-system-sleep-v2-0-4f65a868813d@oss.qualcomm.com>
To: Srinivas Kandagatla <srini@kernel.org>, Vinod Koul <vkoul@kernel.org>,
        Bard Liao <yung-chuan.liao@linux.intel.com>,
        Pierre-Louis Bossart <pierre-louis.bossart@linux.dev>
Cc: linux-sound@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org,
        Gopi Chandra Sekhar Reddy Kanala <gopi.kanala@oss.qualcomm.com>
X-Mailer: b4 0.13.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796022834; l=1872;
 i=gopi.kanala@oss.qualcomm.com; s=default; h=from:subject:message-id;
 bh=N2uMPupVF645zFX8IeIgk97YPD5jU8lrHkBAuXKOYRI=;
 b=695yHTWW4TO/H0o9MHibr8iWqakHHf9IgMkk10oLG+HdlSxxogzHVkd/55T2tHAcMrr0vlxz1
 QU6XMQt1RW5B4ImDakEKKjaT5C1R4Y/tS9oaQ0wJqUDl2vpU3bRwczQ
X-Developer-Key: i=gopi.kanala@oss.qualcomm.com; a=ed25519;
 pk=4bCmbkbT6dfZt13k29qAL6yx8zUQ6p+yOdkRBH8lzXQ=
X-Proofpoint-ORIG-GUID: odzZofMzrk6q6olwM_-aNGmjKVPaHRpW
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDAyOCBTYWx0ZWRfX54cDyeHTkxFM
 4x8CzUPseW7F/z+6EC+lHf5IQKy5CEdrp28e9fi6zUT8cAcQ94jXLta64bHjLYrTik44Us9ikZO
 PZxfI3KFuWt1KCrP+5Y6EGmHihEobPU=
X-Proofpoint-GUID: odzZofMzrk6q6olwM_-aNGmjKVPaHRpW
X-Authority-Analysis: v=2.4 cv=CN6/zhrD c=1 sm=1 tr=0 ts=6b0d2239 cx=c_pps
 a=rEQLjTOiSrHUhVqRoksmgQ==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=EUspDBNiAAAA:8 a=sDqELAsgfg7AxNR2eyYA:9 a=QEXdDO2ut3YA:10
 a=2VI0MkxyNR6bbpdq8BZq:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDAyOCBTYWx0ZWRfX2UUhwqRWkoyo
 W6V4OFyUp7NMwNvMd0Bcad8rlfbXaB94b1yJHBE0DFwa4vfHsVdRvmB8Kx/GuzKm29lUAAzZhVq
 FLp/bshBUPiO7epnHQkUpIUiEyROAsPnjAgnQwniDSND1j8ZIVtJKH8+F89lY/7NDLhMsFWqQjU
 +5m/AQFhQLxl/GdsJu5oeZY9uTR3xQOnHQG8UtzWfQc/VHvcYNIydrI0R1BAarfO2bfX0EGnqxa
 6Ur2BL3a3gkPFIXzoyU00ugTXzdtJrR8VBGLbv4LQWdVziTC2XF2SVudyIz14ExSz5Rvb3H9itj
 mgUjLGMPhjBWH8gP9+CsyxJxCPDTKlDW62l0eqhxsa3Q2Qi8CSqYXE5PSnGx4b91HFOiFpYTrnN
 A+ZLT4LDGfXt60BAnd5qE8axgyXZbgqaGJXKS0ii/h1too80lgxCk1UrggTV3pdBgYCz3Zls2Yt
 aBM0J/em9+lcGpyrbKQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_02,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 impostorscore=0 priorityscore=1501 spamscore=0 malwarescore=0
 clxscore=1015 suspectscore=0 phishscore=0 adultscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611300028

Switch from SET_RUNTIME_PM_OPS() to RUNTIME_PM_OPS() and pm_ptr(). The
runtime PM callbacks are then always referenced, so they no longer need
__maybe_unused, and the compiler still drops them when CONFIG_PM is
disabled.

No functional change.

Signed-off-by: Gopi Chandra Sekhar Reddy Kanala <gopi.kanala@oss.qualcomm.com>
---
 drivers/soundwire/qcom.c | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/drivers/soundwire/qcom.c b/drivers/soundwire/qcom.c
index a4cb62897192..4cd9093c303d 100644
--- a/drivers/soundwire/qcom.c
+++ b/drivers/soundwire/qcom.c
@@ -1790,7 +1790,7 @@ static void qcom_swrm_remove(struct platform_device *pdev)
 	clk_disable_unprepare(ctrl->hclk);
 }
 
-static int __maybe_unused swrm_runtime_resume(struct device *dev)
+static int swrm_runtime_resume(struct device *dev)
 {
 	struct qcom_swrm_ctrl *ctrl = dev_get_drvdata(dev);
 	int ret;
@@ -1859,7 +1859,7 @@ static int __maybe_unused swrm_runtime_resume(struct device *dev)
 	return 0;
 }
 
-static int __maybe_unused swrm_runtime_suspend(struct device *dev)
+static int swrm_runtime_suspend(struct device *dev)
 {
 	struct qcom_swrm_ctrl *ctrl = dev_get_drvdata(dev);
 	int ret;
@@ -1902,7 +1902,7 @@ static int __maybe_unused swrm_runtime_suspend(struct device *dev)
 }
 
 static const struct dev_pm_ops swrm_dev_pm_ops = {
-	SET_RUNTIME_PM_OPS(swrm_runtime_suspend, swrm_runtime_resume, NULL)
+	RUNTIME_PM_OPS(swrm_runtime_suspend, swrm_runtime_resume, NULL)
 };
 
 static const struct of_device_id qcom_swrm_of_match[] = {
@@ -1924,7 +1924,7 @@ static struct platform_driver qcom_swrm_driver = {
 	.driver = {
 		.name	= "qcom-soundwire",
 		.of_match_table = qcom_swrm_of_match,
-		.pm = &swrm_dev_pm_ops,
+		.pm = pm_ptr(&swrm_dev_pm_ops),
 	}
 };
 module_platform_driver(qcom_swrm_driver);

-- 
2.43.0


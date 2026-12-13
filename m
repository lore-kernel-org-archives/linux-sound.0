Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797148530;
	b=lI0Vnq7zKdQMwA2WkCIshZ0DzHKswNtvHXs3j2P7aacnTDOHPGETZ29SjHDZJRb0eQGf
	 Etcn6OBWDL/kqHbrWlNOYuktbATd9vx64nmTYXp2vWd762HIuVYnxln2ZIIfqDdAPUEF6
	 ageXe0zbWW1sGVRxl7p6zwb76VHzFEEmX7nhTC2uanrTRnpLJCg1fBhbi7J4D/u9yyY1z
	 jiyf9aTHEyI/zehb4oLbUarxWLi2JPKyxuTJFOfXf5lJpHMaG8CiNDhqMNgi+EUvLgD4I
	 r8W9S4jymPTlGdbW4ILD+XuPP4HJVG7/fEEOSreo3DE8SR7L5CoVn06LwITRdguYI3w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797148530;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=6zdBRzK9v8rLXtl0Hlo1dPPOKXXOUqt/FHbCjcAVppY=;
	b=sa+b4xsUn9CzEsoY+uWtxbMbytlzNrykojzIOG8Y9pb9jYpgKNJH7dl0JzmKigSMHlBl
	 Vb3OHY8AGnugjdO/y7zUQ85UPkLtGvJ+Bmqd6rlz4MeAvsmwRfAtgvR7n/ikPPvcF7O1/
	 3zm9NwzDsrHjF/0ITUPpmFE52WMEWw+d6j2cADJtaBCkrak+PDJ1Sdg9PUAkf69Zt5v3M
	 hlN2mv6rLlShoxfMA696QY+x00ispPMqEJVBrvPQS6AmwyWMcY0RF0aD0iJanQ0y32wTD
	 +2R5C2dyV30/G8mBOOW/SkGkVEMdMSa3A1lOOtTJ4E/H3HPUN1kXthunQwumJeEypcw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=h0lt70gk;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=F5gSSBSx;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 202E8606A6A2
	for <linux-sound@vger.kernel.org>; Sun, 13 Dec 2026 07:55:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 202E8606A6A2
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=h0lt70gk;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=F5gSSBSx
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BCNxPEs1673061
	for <linux-sound@vger.kernel.org>; Sun, 13 Dec 2026 07:55:29 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	6zdBRzK9v8rLXtl0Hlo1dPPOKXXOUqt/FHbCjcAVppY=; b=h0lt70gkMZkn33g2
	srLMiD3Cdf4ubf6hiujVftjHBuUY2N+nBo+Nw5Z4MI2b8NyVbLsO41L5b3m3SXtI
	zvaM5sp8Cw2DV9LXzZW/NeRBXTlrgGBfgUgU3YTvLES2QdT1sr5hH3K5CH9e0JRA
	b1/SEmajctBwg9sX9A41Zovfz60/nkd9rytSyvpTRB7nw1HT65c6wCQ7HMv1Yvgf
	vGN+W4bjEGnrhSQXIhDM7ypRsXB2dc6LufOLVDtzAHhl95xxmO0SE45uQMQM9LPq
	RUs9qlT5kyNNLTbYUAAFAgtigdSYcg4Dy6XJ6nFaPegVS/zCbs7bLdtAzHkLSuBR
	ANeU8Q==
Received: from mail-dy1-f198.google.com (mail-dy1-f198.google.com [74.125.82.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgykva8c3-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-sound@vger.kernel.org>; Sun, 13 Dec 2026 07:55:29 +0000 (GMT)
Received: by mail-dy1-f198.google.com with SMTP id 5a478bee46e88-341eff9e381so5444647eec.1
        for <linux-sound@vger.kernel.org>; Sat, 12 Dec 2026 23:55:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797148529; x=1797753329; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=6zdBRzK9v8rLXtl0Hlo1dPPOKXXOUqt/FHbCjcAVppY=;
        b=F5gSSBSxzj7PmfOoJEZ7nl3rG0aW85WbWgKjA1heI8TZxcZejPdtfjyJT1gXc69Ozb
         jD9vQp2G6AbTZ2TJuRXuFJKv5t+CZ9JxOGe8LJjnHqSHE1tcofxM2sXFTWYDlVK7TECc
         ZtJmmJv/56cER7PIWeVJmA7sLkKmS73pKt/iDjDSRiIEyW129uL6EpZdJlacmgqshkDE
         aSACCqgIMEBYh3YuUBrkmXc/LY5j/XqI8T4+fe+gbsWSNctGdl0TGfdL8Np48xDQJAuT
         7m3mOT8AiLYNzeKrJ+WxpVIJ9sd8C+Aj6kAFkOUDAp5nadVQ8xhIPGAFitcoWqMuOSpQ
         oQKw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797148529; x=1797753329;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=6zdBRzK9v8rLXtl0Hlo1dPPOKXXOUqt/FHbCjcAVppY=;
        b=NNP+ztyVWn1xrrKFeIS4snKGWZ5tMYnw0cnQswVnsZKeAsnEflPhevk6/8dDPYo9PE
         xvk2qSNqbSZZ3WW2oIwVZZjQbrP6ZkM1pfRFW9cN8JsscGQ1kFBe687VKwN98LHOjruz
         ngKkmXvCE3FBkZExUtKAVze6FLq6d5LjBhz570zREOwyU8OEEi9t5UTMCH/PIosKzd5i
         Vh96ZigLmMfvuQ/EVx//h6vugrbuInHilENNDeOVbmeyWRjfI9r2WXaFuj/MJy4DqtLe
         AGKRDi7+cBXGFtKtRA6FSdhS3t/Bou0thYRuG8qvPrkpu8uP445YcoD8DGSB7vmPWtsK
         kD1A==
X-Gm-Message-State: AB4q+uEbHX852E/lunKpBYY0zT/6RzSKeaMt7IgUgykS/tUTubTpHmRk
	HQKB97u8SQGdosk4xrGUYmFRuF4rKaNTPyzwQjaS8TPvXrh6fOT+UTR3rx0GnNTvrhMxJBYsgMV
	aXTR6Dfm8ripFH15e86cyNmmXkp4bC22V5NyCaXaj7c3z7NZdKqLcX5VjECRyDhOeccYGqUaczQ
	==
X-Gm-Gg: AZFdTZeYvlC7QGdKxZEJllDSa5kS7BW+AYq9jEVJM1bmZ9NY1MWFLM4LQRZsinAtm6R
	xmcT5vtVgqUGRGk33YVweWn+kChlZyXOacs8dVG0Pb2/7UsfeO5fTvgOhZ+UkJwMBLSpx1BZMsb
	A0VIaKirp0JojNki0yN31sP057g0kKcLqpUVXotafAfG0PnP1jwvY9b1W9csNuBjnyVVgQEnZ7s
	4vf02r4xbyP0MlaOv6/WlRuJzLqvKx5pMCeSwxHzax79YByESP5J6MtFy0YpAqOoNKEN4R64Hvk
	TpUaveqshG4HbizMx58YAuwz0oUvaLGzdxQoXE14mgwQwfJZ4tyc2kVz1oiLt5WscQyaAwKPmVY
	P1JWD/qMEwfaQpanTT2Z30gyrCQVg3SSlZK2rXhMJRayYIx1wPwUmoVHWKJlF5IlvVF9Sizc8H/
	fxLhU=
X-Received: by 2002:a05:7300:7f9f:b0:383:729:cabe with SMTP id 5a478bee46e88-389fc94be1emr2780841eec.19.1797148528775;
        Sat, 12 Dec 2026 23:55:28 -0800 (PST)
X-Received: by 2002:a05:7300:7f9f:b0:383:729:cabe with SMTP id 5a478bee46e88-389fc94be1emr2780819eec.19.1797148528231;
        Sat, 12 Dec 2026 23:55:28 -0800 (PST)
Received: from hyd-e160-a52-3.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f76d7677sm28588755eec.18.2026.12.12.23.55.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 23:55:27 -0800 (PST)
From: Gopi Chandra Sekhar Reddy Kanala <gopi.kanala@oss.qualcomm.com>
Date: Sun, 13 Dec 2026 13:25:09 +0530
Subject: [PATCH v4 2/4] soundwire: qcom: use the current PM macros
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
Message-Id: <20261213-qcom-swr-system-sleep-v4-2-1f94cd0d842d@oss.qualcomm.com>
References: <20261213-qcom-swr-system-sleep-v4-0-1f94cd0d842d@oss.qualcomm.com>
In-Reply-To: <20261213-qcom-swr-system-sleep-v4-0-1f94cd0d842d@oss.qualcomm.com>
To: Srinivas Kandagatla <srini@kernel.org>, Vinod Koul <vkoul@kernel.org>,
        Bard Liao <yung-chuan.liao@linux.intel.com>,
        Pierre-Louis Bossart <pierre-louis.bossart@linux.dev>
Cc: linux-sound@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Gopi Chandra Sekhar Reddy Kanala <gopi.kanala@oss.qualcomm.com>
X-Mailer: b4 0.13.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797148517; l=1933;
 i=gopi.kanala@oss.qualcomm.com; s=default; h=from:subject:message-id;
 bh=0BCM79n5JbSHxw79pS+ohTXKz8q3XHYHxh+GnOQwAuY=;
 b=QCGetdWyOD9OqHuHazfXXv1N54mV/ltirW65FeTgfdz9f2jcEPkqSWc7+PgDM09qSIy+muI5w
 VE7ENJwJo4aA0V6OhRCIxCqg3udS3brv2XoSvKFywCkqnkdNU8v4w4N
X-Developer-Key: i=gopi.kanala@oss.qualcomm.com; a=ed25519;
 pk=4bCmbkbT6dfZt13k29qAL6yx8zUQ6p+yOdkRBH8lzXQ=
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEzMDAzMSBTYWx0ZWRfXwzyHq0z40rOI
 WDQ8u5y2/I422P6TmLMKgJg585FeY0L6ZnHFEIwO3AEs19nwRj3Ko4JPR70YIrKihDRh3wA1SgP
 Rk2QKzMvWe5B4nWbko+hUCECBVJ7DVI=
X-Authority-Analysis: v=2.4 cv=c/8+0h9l c=1 sm=1 tr=0 ts=6b1e4f71 cx=c_pps
 a=wEP8DlPgTf/vqF+yE6f9lg==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=EUspDBNiAAAA:8 a=sDqELAsgfg7AxNR2eyYA:9 a=QEXdDO2ut3YA:10
 a=bBxd6f-gb0O0v-kibOvt:22
X-Proofpoint-ORIG-GUID: 5sGiPmFGFXpCERQVgOc0nWazc0Jlbkuh
X-Proofpoint-GUID: 5sGiPmFGFXpCERQVgOc0nWazc0Jlbkuh
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEzMDAzMSBTYWx0ZWRfX3Gz6xPDZfgn2
 EZmEQYayvu43nA/a0NXyIqT3LcTznvNbsppM1Cxz+6so3wpSZ/P8s/8HwaqX3EweK6vyOFodJVZ
 HxTlrFizlTsyLeNe2EZfh+zTDVK9AcIBwGrp+hx7v98UIqO2LuPL7rZj0atU0YGshPFsC9CD2Us
 Cb5io+ofzDAIutlubPnOzPoDZr2EYiUxQDu6e1coZHUH5D3ZFKk4UpTtKukLhMtJv7lc4gPHdVi
 wElIA76m+dM/piMM5uURxNOKvExd+JFlJlsVfjSuqpS02VT3uSrjzyBB9CP66oqm+gpRUu3AAIa
 Nmxx+21tgnS0K7aveC0GpTQRjWOy/e5l5Lu/mkabE75mVG4nJofjyF0OoECK4KZs+hEwBjJaCAe
 fuG6oFHXlAnBuX/MgdHaMSqPJ5/2UBr7Xp/nsQXDgZ/tYdl4lWVm+DDcXrXVakts3XgWG+v1sOh
 PB1lAod53ufB8k7pcMw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_06,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 phishscore=0 lowpriorityscore=0 bulkscore=0 spamscore=0
 priorityscore=1501 adultscore=0 clxscore=1015 malwarescore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612130031

Switch from SET_RUNTIME_PM_OPS() to RUNTIME_PM_OPS() and pm_ptr(). The
runtime PM callbacks are then always referenced, so they no longer need
__maybe_unused, and the compiler still drops them when CONFIG_PM is
disabled.

No functional change.

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Signed-off-by: Gopi Chandra Sekhar Reddy Kanala <gopi.kanala@oss.qualcomm.com>
---
 drivers/soundwire/qcom.c | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/drivers/soundwire/qcom.c b/drivers/soundwire/qcom.c
index 9788a3727af5..7c505586aac4 100644
--- a/drivers/soundwire/qcom.c
+++ b/drivers/soundwire/qcom.c
@@ -2082,7 +2082,7 @@ static void qcom_swrm_remove(struct platform_device *pdev)
 	clk_disable_unprepare(ctrl->hclk);
 }
 
-static int __maybe_unused swrm_runtime_resume(struct device *dev)
+static int swrm_runtime_resume(struct device *dev)
 {
 	struct qcom_swrm_ctrl *ctrl = dev_get_drvdata(dev);
 	int ret;
@@ -2160,7 +2160,7 @@ static int __maybe_unused swrm_runtime_resume(struct device *dev)
 	return 0;
 }
 
-static int __maybe_unused swrm_runtime_suspend(struct device *dev)
+static int swrm_runtime_suspend(struct device *dev)
 {
 	struct qcom_swrm_ctrl *ctrl = dev_get_drvdata(dev);
 	int ret;
@@ -2209,7 +2209,7 @@ static int __maybe_unused swrm_runtime_suspend(struct device *dev)
 }
 
 static const struct dev_pm_ops swrm_dev_pm_ops = {
-	SET_RUNTIME_PM_OPS(swrm_runtime_suspend, swrm_runtime_resume, NULL)
+	RUNTIME_PM_OPS(swrm_runtime_suspend, swrm_runtime_resume, NULL)
 };
 
 static const struct of_device_id qcom_swrm_of_match[] = {
@@ -2231,7 +2231,7 @@ static struct platform_driver qcom_swrm_driver = {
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


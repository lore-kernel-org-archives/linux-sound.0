Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797087320;
	b=Ullnt2Nv2yNpdAZ8GWMxmNc0JZ+MD3+4HZCkZsfnrmpvb7nCtFAvltf0/pXklrINHBWU
	 xZJrsy1MLv6mQPFAFbmcWPJspX3rBJFAjDLsd5DKBZ0N9FhzQKH221uEYyJpyUkVqVdwE
	 Y710k9dmYFbvdz/6WWkmdY19c4/hqAdfhg7vz3A6Mostpce0kwSlbm1+yjcNvTIeZxnMI
	 130Hbu46GFygANw12iE5QsFnw4kfPaeMIshHRvUW56ALvr6ot4pMIhOq+JYak8AOeBXZg
	 IlkiI412Q/6Oy6VzIrxGZJbJPXp6UWX3mKCmANBJDy3kvbNETf/AG7zvv2N61e3DOEg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797087320;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=7gtfK4e/jy1OrB6LGXcRz5nEF1LHRGfSvLHoRgIQ5NI=;
	b=joAYCgZYx+bOxbyxgcI5z32hkBFpnCN/7eXE5B99hJF2oMkdcogcSnKHug9sCMh1+y/r
	 enTs0BIJ+GWYLbNoQc84rZhqoLxmxcSqTcBE4tWlS6KC1CD/0IPXpZwXRb9tJW3JBlu+P
	 cMq0Z+uhCTPyHEEy8a+QwKtaGRMZGj1yVz2cR4IzH1ytyoXvGNV9v9wpGE7GoV96hzvIp
	 amn8zbPMHaySI4b3wBAqRGA95cJ0Dohc9kBIqxuyDG4nYtUFpFujDWSHwByn6weKbERg+
	 F2ysbutcaeBZBWp1CY0yMW+q5QnQ7fhj9sdhCGwloUvBd4J863KrImlU3tU3p+5E8ZA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=V+ij5O62;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=bgT9t56n;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6774D606A336
	for <linux-sound@vger.kernel.org>; Sat, 12 Dec 2026 14:55:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6774D606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=V+ij5O62;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=bgT9t56n
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BC58kL7735368
	for <linux-sound@vger.kernel.org>; Sat, 12 Dec 2026 14:55:19 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	7gtfK4e/jy1OrB6LGXcRz5nEF1LHRGfSvLHoRgIQ5NI=; b=V+ij5O62ywQIPks6
	g+uj395t9JvnQ87zIlho3XrsO/Hiqs/8VBiKg7AmfD8HWsN3h40vSo0p5a8Ztxxx
	Q0DwLNqT3kuejyY9ioz9AejDeYUHc79rBD50A2eczyxLGK6nmim6YPFgXGO6flhK
	SMd1TEt6HSLr7wa4tHJtrmnRM9aFAAoWyAwQSq++C/3xDqzNqO0/9fPwwavP7fpT
	X8cJ3ZJkIaHzuagcPst7zfmnXQrsLe8aFNWKYaQShMCGMswJDIL1E+wYQelwQcoK
	3l/c4Ky+id5MsZsdV4BZU+i1cru1hfKSLMdL23u64xUT48X8oNXnbUO/dXP/2keC
	nkRwXA==
Received: from mail-pj1-f70.google.com (mail-pj1-f70.google.com [209.85.216.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgyfqrwm2-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-sound@vger.kernel.org>; Sat, 12 Dec 2026 14:55:19 +0000 (GMT)
Received: by mail-pj1-f70.google.com with SMTP id 98e67ed59e1d1-3b8b92e8480so2701548a91.0
        for <linux-sound@vger.kernel.org>; Sat, 12 Dec 2026 06:55:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797087319; x=1797692119; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=7gtfK4e/jy1OrB6LGXcRz5nEF1LHRGfSvLHoRgIQ5NI=;
        b=bgT9t56no8n5ojECxjc0RSACITLt24WnegMbUXcNEr9Rp+iZjQk4p1wDKf3WOZI5gn
         6POpQvjbbpubtQQiJg8saLdVXBixLAtw480T5yvYgvu4WDg6MVS55VO13FExaUUrs/Lk
         /Zr0nwMwxTp1KjIDzQ7wVUpYRcJBIr4o2gogTFpaic55j8YPeindGLGLNmJQCDj05CPV
         3K7DSUL4W867R3LKYd8GfXwzxmkjCs5V9r8r4/OI36FU96VzhUiV6UK4NoFR0e/MhEXD
         gU5knZBfDaE1u99iWiCxZZ2CykATc4hdiqHhK+cmDP2ZPpQYiB7s0cU55V6R29b1nz69
         nTfQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797087319; x=1797692119;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=7gtfK4e/jy1OrB6LGXcRz5nEF1LHRGfSvLHoRgIQ5NI=;
        b=1Vqs5QMPn/EaEw90qkUMFwGdjp22jrA6+d0c/g6Ly+tFT6Q+5tsOcYSZeFZ8Lxx6oG
         fq7cu6U6ZXJ0TGdoxrmtbSGfr7JBMj+Rocy4hQYGK80DaxRkj+r29cBX4O9Z3UdMRMyJ
         Ar6qbzwRaWjCLvte8zbhpHO+DL5bGJi5AXHGnlqzgphhBU2Z6qQoR/qqgAUWnwZyLpFI
         FKJS+KZZwYiHxjRQbVerFGCLWCcAcxYfIvPOTqaChx7pzlAqyaEYtXIGCji29YwDA0Ew
         QZ8TwZmZNp9qhOcrkg+LHxYsxfZw1EuXYSmM5c7pLuIOSWTXlgcActhwuldERu6mdTgH
         P3dw==
X-Gm-Message-State: AB4q+uEb9eix/R3rV+sSnnm4Nm3r/og5S0UzfwDwM68+nQdWiI1vS/y9
	opwBJLXIUbWouiSVwYaQX6IuPvyqW2PfURCanwKc6ponDDF4z0uaE1jeauD/mEfn9+PXS3AOohd
	cR0F31xrk0zylb74eey4IxJLwFOurghF3AXdqaWdUda1ulBKdZ1LGtBsoTsu+4tjBqg==
X-Gm-Gg: AZFdTZcso6WYl9DsipLR4Mx6zrQtugqjfUfvasEZ+v78PapiNpLNV8M3D5uD+6aIY93
	gcEySSFGjTwmkPed4wEJwHrCNY+P08Eb7DysW/JwnpZ5MRBYj2AFG2bzA2NS8dEafDeGwkE3oPV
	ml6T21yE++iEGbY9tgRzK6UABf1hK4mYfgsYiE5MKrSVqOh6V7P6lA34NcSweOP0E7uSyPvFTde
	2Zp5K24beM239htISTvc6TZpd3wp2Xg3y/CXOleSIy8bwwDipbyYDCAQJPV4Js74bHNayVYT8iM
	Zsp3AGASAk/cBTXIOYkz+h6z4Ziby5VUIWHuVOtfXEuCrGvJiDk9+KjIZQuI/5mg0DK1LZiWY+c
	QOGN5KGXlkB5Xf4FHB9mBkZ0Xhi4L8lfgPD5FdlWszbgKtFTkHcgSYo9Qh+wujkKqHsQyXRWGp3
	Q3GA==
X-Received: by 2002:a17:90b:2d10:b0:3b4:127a:2bb9 with SMTP id 98e67ed59e1d1-3b8e05c022emr1527583a91.13.1797087318781;
        Sat, 12 Dec 2026 06:55:18 -0800 (PST)
X-Received: by 2002:a17:90b:2d10:b0:3b4:127a:2bb9 with SMTP id 98e67ed59e1d1-3b8e05c022emr1527564a91.13.1797087318328;
        Sat, 12 Dec 2026 06:55:18 -0800 (PST)
Received: from hyd-e160-a52-3.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8d710a0f4sm5167941a91.11.2026.12.12.06.55.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 06:55:17 -0800 (PST)
From: Gopi Chandra Sekhar Reddy Kanala <gopi.kanala@oss.qualcomm.com>
Date: Sat, 12 Dec 2026 20:25:04 +0530
Subject: [PATCH v3 1/3] soundwire: qcom: use the current PM macros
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
Message-Id: <20261212-qcom-swr-system-sleep-v3-1-b4d5d0237c39@oss.qualcomm.com>
References: <20261212-qcom-swr-system-sleep-v3-0-b4d5d0237c39@oss.qualcomm.com>
In-Reply-To: <20261212-qcom-swr-system-sleep-v3-0-b4d5d0237c39@oss.qualcomm.com>
To: Srinivas Kandagatla <srini@kernel.org>, Vinod Koul <vkoul@kernel.org>,
        Bard Liao <yung-chuan.liao@linux.intel.com>,
        Pierre-Louis Bossart <pierre-louis.bossart@linux.dev>
Cc: linux-sound@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Gopi Chandra Sekhar Reddy Kanala <gopi.kanala@oss.qualcomm.com>
X-Mailer: b4 0.13.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797087311; l=1933;
 i=gopi.kanala@oss.qualcomm.com; s=default; h=from:subject:message-id;
 bh=5eVhY9QzejLbhfxV0+tpoFNZIKMfox93t/XtCnfdejY=;
 b=r4NUddTAafST/vBWamSYdPNYFJHtFGU02Dzq5XBOsRD2PJ4m57Dv5ezFusfPyV1VhP8FJWCTz
 FSlK/frbOhUCfZXNtv49Pm32I9Nph1Lxl2dxpdQZHO90/4JCTuIzUPD
X-Developer-Key: i=gopi.kanala@oss.qualcomm.com; a=ed25519;
 pk=4bCmbkbT6dfZt13k29qAL6yx8zUQ6p+yOdkRBH8lzXQ=
X-Proofpoint-GUID: WwdoszFPojjRSUs9hB28Y_A2AmCs6Faa
X-Proofpoint-ORIG-GUID: WwdoszFPojjRSUs9hB28Y_A2AmCs6Faa
X-Authority-Analysis: v=2.4 cv=Yuya1IYX c=1 sm=1 tr=0 ts=6b1d6057 cx=c_pps
 a=0uOsjrqzRL749jD1oC5vDA==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=EUspDBNiAAAA:8 a=sDqELAsgfg7AxNR2eyYA:9 a=QEXdDO2ut3YA:10
 a=mQ_c8vxmzFEMiUWkPHU9:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEyMDA1OSBTYWx0ZWRfX7dRMZb7XyrDH
 vhJO0VwfpvlakrBKDsae/n+SY0Ft+hkomAEIlZmWLJWuHbjFWdXKw38alAj8VUE54hfiJtQvUOu
 w0reeTIVyH+WQYMA780wnM1+pa9mDuQ=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEyMDA1OSBTYWx0ZWRfXyLDIqZoOT4JI
 44hYp2H4ckdjcF+s9LwZyGWG4M4bmlqfDD25wSVBTsF6gzYafQXyu4Mdas7oD2mc950A+54TNNN
 0JjPyq6wIGBwNt6xAKGWqP1VMN4i9CKRJllkUwgts21bO9jjeq6HH+rZsk5QmDNLCxJnIr5fX/Y
 0NQS+jL3XqEvr/sgHTqnTLWqMoq8w9Tk6PSg17x0anw05Arj2+yqLM/i3nAHpnFVg+hpg5poVe8
 8tFgh6HpFgX8fMlGAjLM1xW+Wtf7WING7Jmj495yn/kMfDhv911kJGNRTdpWef2yEP9Hn/kzGzd
 Jcf56/FvdU6Rwr+WAPgjRx8/Ge4DUqlGbThIdK4YJMjoq39/XKBWW48MwP4Whs5YhUH4Mn8+uX+
 oc3TXDQc1XBdsvgzRubCEv4M19pRDn6hcLzXyilY47PH8SnwjXXeIu8bm+o6TSyvqAevRHW6REJ
 2Rwq94JODBcpRzOkMmA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_06,2026-12-12_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 suspectscore=0 bulkscore=0 malwarescore=0 adultscore=0
 clxscore=1015 lowpriorityscore=0 phishscore=0 spamscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612120059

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
index ad28a0fa345d..ef4fc95cc4ac 100644
--- a/drivers/soundwire/qcom.c
+++ b/drivers/soundwire/qcom.c
@@ -2076,7 +2076,7 @@ static void qcom_swrm_remove(struct platform_device *pdev)
 	clk_disable_unprepare(ctrl->hclk);
 }
 
-static int __maybe_unused swrm_runtime_resume(struct device *dev)
+static int swrm_runtime_resume(struct device *dev)
 {
 	struct qcom_swrm_ctrl *ctrl = dev_get_drvdata(dev);
 	int ret;
@@ -2154,7 +2154,7 @@ static int __maybe_unused swrm_runtime_resume(struct device *dev)
 	return 0;
 }
 
-static int __maybe_unused swrm_runtime_suspend(struct device *dev)
+static int swrm_runtime_suspend(struct device *dev)
 {
 	struct qcom_swrm_ctrl *ctrl = dev_get_drvdata(dev);
 	int ret;
@@ -2203,7 +2203,7 @@ static int __maybe_unused swrm_runtime_suspend(struct device *dev)
 }
 
 static const struct dev_pm_ops swrm_dev_pm_ops = {
-	SET_RUNTIME_PM_OPS(swrm_runtime_suspend, swrm_runtime_resume, NULL)
+	RUNTIME_PM_OPS(swrm_runtime_suspend, swrm_runtime_resume, NULL)
 };
 
 static const struct of_device_id qcom_swrm_of_match[] = {
@@ -2225,7 +2225,7 @@ static struct platform_driver qcom_swrm_driver = {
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


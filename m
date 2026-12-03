Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796283751;
	b=gI5pj4tddHgC7hO24+KvQpiOxoyqopvB7q0qE89+08rNfdeEorXRMLSx0YRZVN8VMSlX
	 DQtlw6n+iISGpY1hfA5pYUbaf2IeN+DtQZxSvBghnjbyOrxfOKigQdJCjPuw5m1EzYwso
	 euQuweFbwh16gK2C/k4cacsbghLps26xQjKews9SfkKQERqZ8G+cLpUcSm1xGrkW0B5iT
	 WYmpAzDzExohTPo8I79Zl3G5WlCamB1iG9KGl+PcRAUjGCY2gJyEDmNN9b0L7cGPxdZE6
	 ZqkCFmsQcoaE2wXRCCxpF5gVsWaTPZFoh7Y7CNTP8eaGAXwcw3Gxp1D6BqY8X7TQqfw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796283751;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=phNIB9VGbyr6ArazltQmTWnavp3M/jllbONk7y0S1IE=;
	b=e49YTlntYEIhRIL1wCTdYE+FDf1YXrzyPqseVdPeqiX/NkzRa0iWeQuvRFGHAIe2pKW1
	 drZnA7KmFsSGwb7Cl7I0kxyl9Q80eRpUXiBIpjMWsg/86kUaHN6hDwOevsuASF+SYVilx
	 NYRzKbx2Kxe822Lzv8N7DlxW++UJNaF99kXDgRZJR46DX1lb2KW5MNVwmj4K/X+MTgd+l
	 ehA75J3/BugGcIF/QYWhx4gkLacTx8TjZ3rRjGet9k2F5BQIVBbWgDs3zGcKOjRGbd9BU
	 b/E9iGnshCI25InfhkQPmOXYwKyjOTDKQReVGTWDOEaXLpLm26h1CgWMlGH123GV8qQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=nLWMwnow;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=LK5F0iwV;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 27B6F606A336
	for <linux-sound@vger.kernel.org>; Thu,  3 Dec 2026 07:42:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 27B6F606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=nLWMwnow;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=LK5F0iwV
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B36kbdQ1388693
	for <linux-sound@vger.kernel.org>; Thu, 3 Dec 2026 07:42:30 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	phNIB9VGbyr6ArazltQmTWnavp3M/jllbONk7y0S1IE=; b=nLWMwnowUqXFjcv2
	N6p+U0fFxVUjACCaOM+dgCAkLfm7iB2jxavm8Ceg5y1CVz71igYA4Yg7YiDxfnWB
	reg+evTQCii0I9D73x1qOhUFnAaFPtsC3W7QmjzHEhzcoEwvFZsn1XBUsDfxfSKY
	0vzUk1HRzxvB9+BV5KB2bNIUPRotBxwKUUc1R3E/ZO7lDDpeEUq7dZzzNIw4jjdN
	Q9epmVx/I8j88nQGS5KRdYHXi3QPqRafO+pWIzbrmK03zrxpwx8w78V4oe2UV9pJ
	hzit4v7F0BE9inKGbfKCqwRDy9Wf0x+LPr/YIoFi9/CYSv+vzhiY0FJP5S7abgJT
	Uz/8Hg==
Received: from mail-pf1-f200.google.com (mail-pf1-f200.google.com [209.85.210.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jb3f286nc-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-sound@vger.kernel.org>; Thu, 03 Dec 2026 07:42:30 +0000 (GMT)
Received: by mail-pf1-f200.google.com with SMTP id d2e1a72fcca58-8a05b68f851so602588b3a.1
        for <linux-sound@vger.kernel.org>; Wed, 02 Dec 2026 23:42:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796283750; x=1796888550; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=phNIB9VGbyr6ArazltQmTWnavp3M/jllbONk7y0S1IE=;
        b=LK5F0iwVsWA8P8wd0Vsh2yjbxzxi0HR8dx0xqUK7dRpoo7br+h2ScRSJpFBnchfbjh
         wfm/jfiG/v3FvUOFQaZ4jn7E8dwH4/JRK79pn6wp5LvEkHvF4PaoY7Yw+z1rxc0XLF8A
         L1Y7SjZ8fxSTiSlNxUGccla+iND+qYZo+kxtTHW7iRJTgfR7Aedy4B1RLS9PBAZHJVQl
         RbFLRlYx5RThUyAFvSH4PfxnE2YTSIZvB1Me89MMJlXiTgexctVE69iwyUAzy/dJIgXF
         xg46rEmz+U2Bix+U6N8jTntFqZ9LuS0x6aUfP9VzsT2z3Zvcyjes1XOkzJM7loqBBnDb
         UcEA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796283750; x=1796888550;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=phNIB9VGbyr6ArazltQmTWnavp3M/jllbONk7y0S1IE=;
        b=k97MFUAQmSCc4C21wAcXrOgeny/52BONRepdRXi1B4w+vuuub2nfQKHHxbI/4TKJZW
         wTgdKPuqaMi9XxgV+BzEhT+y8L7ncd1bubAOj00sIIX+oZnEC6enPxye/GIlpE68zUHc
         7OiHNpFwPP8TGAjT+vpcLVw5QtWpTaFAzeddMUTYwyEuTsmue7BfEpxvnn8DlXva/5h7
         bkhd0KGuZJS/Ubh/5GbPR0eLkPm99tlzNJDVcr9MdzJ2jLNwTxifbsIdJLky3hcllPyh
         9n7xcYbunItlXXagooa7QV0kJqZNxM2NBJljigeUx11okw9XS/msg0l1CqRozC7386ES
         fF+A==
X-Forwarded-Encrypted: i=1; AL+hErFeB1JcP7WCEkj+MUPMOzzvORYgKQUPdeu5fQSBnguBQI440JGim+HqPt3AM8ZK+NIKJljSBTyGlV/EIw==@vger.kernel.org
X-Gm-Message-State: APuU4Z8rIKA9BbKJCCOt0azVFm7YXsUW6Ax82crPKRW1KLbT11uYNEsw
	RdgkgMmo2WOebf7HTKHsuknCaO4D1CmDIfRj2nrsjGm26+m+WeRV7VuyZuOcLXNKj6UycGOCAjn
	E8/UTMFNnOr1xKzzDYF3AyneeUP70ZcJGRShJ07JdTQbRAVmrHhJNTkGAlSwKEcbS6w==
X-Gm-Gg: AZFdTZcq68htb2iDzxKc0NOopOpLVCNrLE9jkNTA6dtIe4y+y4Yopjrmd6+1T67ZbWy
	bUNlheExw7XiPh0ljJZB9KOiVEZErGmWVcghdn7hsnfw6ZzDuis/EO7FNq5kvxov7fekBhZw+4s
	2mQHy9m7WFPnpztrW4dMR8/GG7uUlzWSkq7JVxXmx6oHiTiw0DnN5c/w71wy4qBRH+u1pByoRI+
	7ESjibDkGWGABeOJIH6fXa3T6XgvqRP36i8D0o6FI4UdPNS/T9Evmlt1D1JNDW0M60odOv68fDY
	UYywtA0mCzuPiP5/W19xd8N1taBHAW3dw9P89GpMvKO9k5tX36y6RUrI/0xsYhVRZetaG1aND56
	QA6D/HUgjP/86ijxgRKDjfjILct8ptKgSVOP2VITqxVxNLl5yIUvz0R22NmlxZwcqDeriz0USXY
	vp
X-Received: by 2002:a05:6a21:7990:b0:3e0:c2ce:3f71 with SMTP id adf61e73a8af0-413f8596ba8mr798856637.37.1796283749633;
        Wed, 02 Dec 2026 23:42:29 -0800 (PST)
X-Received: by 2002:a05:6a21:7990:b0:3e0:c2ce:3f71 with SMTP id adf61e73a8af0-413f8596ba8mr798845637.37.1796283749183;
        Wed, 02 Dec 2026 23:42:29 -0800 (PST)
Received: from hu-nandam-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8c872e45756sm23357959b3a.27.2026.12.02.23.42.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 23:42:28 -0800 (PST)
From: Ajay Kumar Nandam <ajay.nandam@oss.qualcomm.com>
Date: Thu, 03 Dec 2026 13:11:04 +0530
Subject: [PATCH 2/4] soundwire: qcom: disable runtime PM on controller
 unbind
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
Message-Id: <20261203-ak-gt-soundwire-qcom-mmrole-rework-v1-2-046ce68c8b0e@oss.qualcomm.com>
References: <20261203-ak-gt-soundwire-qcom-mmrole-rework-v1-0-046ce68c8b0e@oss.qualcomm.com>
In-Reply-To: <20261203-ak-gt-soundwire-qcom-mmrole-rework-v1-0-046ce68c8b0e@oss.qualcomm.com>
To: Srinivas Kandagatla <srini@kernel.org>, Vinod Koul <vkoul@kernel.org>,
        Bard Liao <yung-chuan.liao@linux.intel.com>,
        Pierre-Louis Bossart <pierre-louis.bossart@linux.dev>
Cc: linux-arm-msm@vger.kernel.org, linux-sound@vger.kernel.org,
        Ajay Kumar Nandam <ajay.nandam@oss.qualcomm.com>,
        Ravi Hothi <ravi.hothi@oss.qualcomm.com>
X-Mailer: b4 0.15.0
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDAzMCBTYWx0ZWRfX6yQtVzoLWrAV
 EkvJwEPV3YyCxWMqP7pZ39Eq0kKu85WiwDcaB+/aO0difc9vy3fFEMZE4Ka90yh7JYJ50sXIIdP
 VvVuu5iGclpZrjj8NL2G5A/LV9ZhFHnOnvdfutWyJPJXsnCGhFL1T5oNFGvGSXT8GeEX5EHwwPK
 9J+jgIfXPdFz3jdMeahgCJBZb5FlkgR701mq5HIBNziOVNAw7NuNCPxhW3QOV4qVEGcl9TbSJGc
 cVEYmYrxk2cVAwpjvgIfhT54knNs1YEW+jf3nlkzlOkdX8pWG0fx4MNCtEhtMMAp5YynwCd4xBv
 GDA5An2Awbp8jTDEKFBXBWtTlaAPQKkfKg+fEHcbN4UFlO7/2izCFP2d2CACRdour9eTqT7O62T
 8AZBVAMa2zDCSjM2Jw9X6/bNqX03hQbAT5RsD8SXzcOQ3WEHndCrigksdq99GT38I6+L5V0ZxSv
 qZIQPyeUi7Ux54XMMMw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDAzMCBTYWx0ZWRfX8gnwTKaF7n+r
 BfRCXvYshKmvYx4IGbhubp0EPWYPyMVi2mi74XTxd3iq+5uoumjqXgFVLFkv5w3SNaSZj90l7zX
 h7prluLJug4c+LgK+qQ1CAceVjhvgso=
X-Proofpoint-ORIG-GUID: fvIWqW7sPMycETCn3RRhSoKX2Ml0v3oD
X-Proofpoint-GUID: fvIWqW7sPMycETCn3RRhSoKX2Ml0v3oD
X-Authority-Analysis: v=2.4 cv=QYPzLcbv c=1 sm=1 tr=0 ts=6b111d66 cx=c_pps
 a=mDZGXZTwRPZaeRUbqKGCBw==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=EUspDBNiAAAA:8 a=Ftf9rLehk52tGWtPv6kA:9 a=QEXdDO2ut3YA:10
 a=zc0IvFSfCIW2DFIPzwfm:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_02,2026-12-02_07,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 lowpriorityscore=0 phishscore=0 clxscore=1015
 impostorscore=0 malwarescore=0 adultscore=0 bulkscore=0 spamscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612030030

qcom_swrm_remove() does not balance the pm_runtime_enable() done in
probe() for the default and primary roles. It also disables the
interface clock even when runtime suspend already disabled it.

During an ADSP restart, the controller can be removed while runtime
suspended. This can leave runtime PM enabled for the old controller
instance, or disable the interface clock twice.

The dependent remove path already handles both cases. Do the same
for the default and primary paths by disabling runtime PM before
tearing down the bus, and only releasing the clock when it is still
active.

Co-developed-by: Ravi Hothi <ravi.hothi@oss.qualcomm.com>
Signed-off-by: Ravi Hothi <ravi.hothi@oss.qualcomm.com>
Signed-off-by: Ajay Kumar Nandam <ajay.nandam@oss.qualcomm.com>
---
 drivers/soundwire/qcom.c | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/drivers/soundwire/qcom.c b/drivers/soundwire/qcom.c
index bd44d8913267..d23d6ec56fed 100644
--- a/drivers/soundwire/qcom.c
+++ b/drivers/soundwire/qcom.c
@@ -2051,6 +2051,10 @@ static void qcom_swrm_remove(struct platform_device *pdev)
 		return;
 	}
 
+	/* Balance probe()'s pm_runtime_enable() before tearing the bus down. */
+	pm_runtime_disable(&pdev->dev);
+	pm_runtime_dont_use_autosuspend(&pdev->dev);
+
 	/* delete bus before dropping peer_ctrl; in-flight ops deref it */
 	sdw_bus_master_delete(&ctrl->bus);
 
@@ -2073,7 +2077,9 @@ static void qcom_swrm_remove(struct platform_device *pdev)
 		ctrl->peer_ctrl = NULL;
 	}
 
-	clk_disable_unprepare(ctrl->hclk);
+	/* Skip if runtime suspend already dropped the clock. */
+	if (!pm_runtime_status_suspended(&pdev->dev))
+		clk_disable_unprepare(ctrl->hclk);
 }
 
 /* Check that the interface clock provider is still present. */

-- 
2.34.1


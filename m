Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797087323;
	b=g1fWY+o57YGBrT1QUEfoUWQ8Gi3nV5B8iDrjhANRo/EjO9AarWwZHDimeb5tpeJkNgW4
	 NITB1cZPnzS8L+62JbCqurZLez/YNSGb8QCi7BCb3NiGtiFbux/ihA78R0advDZH3ynhl
	 kqj/QBi9x6pJTr6cEhalYhcWpJ6Fh0T4bL3NvrO+w3O3JMYxRdbmuXiMz7YnL0Z5gr539
	 Jd1GOXVFXE+zjWOBJBnEz0IOI+Yvx62fX7RBhuIfoMmm9AZSch0I415DS9E7LkztCwJvo
	 kGmrzbEn2IlIFy/6A5rKz1oilt8PVHnQx5h+lY2MMu9mjpWNL3XIEEUTtOTzwH6yP+g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797087323;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=yLObUaf7BJ0OnfNYasJnAzMmFi6rx8SoKigA14rP7sc=;
	b=NXzoHIeoE3NmmDRr83aSGEXj2KV4dRRbuwuF+D29ohpQ+xISHMa7fZg0OJ4FBo5YdzrO
	 aqFOI6IHwn2EvjPZV8cWC/C3tUpUUWZoYmynZWCUXFI19Lox+GgIE5ccl6hJ1MrGj22mq
	 +Xte0T6okbj6wb44OrSFaOQLMQXelnhgx0oyvJLus3TY3QqvaO7rCEGxBjqAsiVoIHC27
	 oqoRNk+uScrgarcaSsBAylPVKLPhuKukdOYtiKWA3MS9JT3J+EGzozrkgB6+EFTETcEQI
	 H1LiakTtbi6r0m0fF6OxedjbWCCncQBPg2Uxnz4cDZRXm3Cx26Z5wnyTWzmW9o1+NoA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=UPoPepD5;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=UY2VsaBK;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 509CA606A685
	for <linux-sound@vger.kernel.org>; Sat, 12 Dec 2026 14:55:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 509CA606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=UPoPepD5;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=UY2VsaBK
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BC58Wnq2602749
	for <linux-sound@vger.kernel.org>; Sat, 12 Dec 2026 14:55:22 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	yLObUaf7BJ0OnfNYasJnAzMmFi6rx8SoKigA14rP7sc=; b=UPoPepD5aGSKog+V
	njlZMlAEKcSa49s8PUpio9hqMacM0/ycAiSRWtcjLvim7zlNxCayAi/gO6PS/b9t
	/XbmjpzViqa3zJhdz94YEhYCNBMl1bAyyoLpmFb8vNVzvqcL1tNhej0zX1GdWEs0
	LdZDxFRXkZeeVxZ3bzCQNe/8Gsb5To9cWzKS6MGMxLDtmar7mIB75GMn4lgbA4js
	C9s7rWFSWmYNKn0GmpxAvixae2qHVbdbX79hiltjdDt6x+HDUR1jDT0Hsnku9uL5
	cvtNMyeCyKucOJ98+RYUzZRWTF9kWtia9vV4W3NehXr0aiNm2zsgLHBF+qu3ZcyA
	LmTMyg==
Received: from mail-pf1-f200.google.com (mail-pf1-f200.google.com [209.85.210.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgykt0w88-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-sound@vger.kernel.org>; Sat, 12 Dec 2026 14:55:22 +0000 (GMT)
Received: by mail-pf1-f200.google.com with SMTP id d2e1a72fcca58-8e0a705db8dso1275167b3a.3
        for <linux-sound@vger.kernel.org>; Sat, 12 Dec 2026 06:55:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797087322; x=1797692122; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=yLObUaf7BJ0OnfNYasJnAzMmFi6rx8SoKigA14rP7sc=;
        b=UY2VsaBKPdxv7Ecjjev3RS/QyWo3s55wztvnf4OQXyy+6rSUVHDqc0VMMT3RTYB83x
         2jQgMs/zZm8ToKXHoIkaeXRK4kWI+pD80CXtqlMyNiFtNjPNnlmBbBUPHS7hPRbiadZm
         iNAnMxfCH6In53y7XwS0+aH9qPULhz5hZpDzgpjaCP6y4rqnOrr2UZ9mWjzybRLh3uPn
         DOuBqABFrRVdvf0Ce0ougmBauT80PiBw24CAE3npC4tdCjMQBiN5U2fFY5N2Z0qo/OF0
         wXe/CewEFER5+b0nxDJcDIA2KH4HSD74NR6xk8zLAPiDxz5KpT91enAqzYFDlZVXV8LK
         KWsA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797087322; x=1797692122;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=yLObUaf7BJ0OnfNYasJnAzMmFi6rx8SoKigA14rP7sc=;
        b=HJ9nEoFr+vA20Y2PCGkx9bQLJpEXsj81bI4hjmpBKGTZMPMkXSFwsWWyuEwGl0ypPJ
         yMjuUpg9uwNtrPJzn/W7zxeu208YmlPuKeSJiuTqULIUx+Zm5iCK0boz6srI7H/Cf3ub
         9PCBfUw0EzL3Z160xae02SEQtRPx7j2w+9o3rnqyx0SDaACq84SORBa5aly6j0FEcvsU
         w0NWTN6cdRhGa9qqGZ+Gu104+2EX68TCxj25OdcabNBouqaIZXZ1ts6Q9ceUqw2etYNU
         PG2eZ5icYnL629XDU5CQR98EMzEzoAf2nFmSDyzNnhfT5WwyNEWTc4EKBFZt0c4w2sEh
         3Jyw==
X-Gm-Message-State: AB4q+uE8igERKhUmfk02ft9+eDmx4a/0T9bHVak5NI5Dhv/JTohHWKJG
	wuWE7fyjdBVewCUJkqO65uT9dkN3JAuN/Dd78+h5/IhUghb5MDAL2mAUDVqsfHk7VnbpLkyGp/G
	dasRJ+ctjeFZIX1Cf7M/0vCYS4RwMDCiFHATkwQIVJsYgTURkum8q54TRV2TgyRaJ8Q==
X-Gm-Gg: AZFdTZe8Zvqu4H0mcNxDxMguNcoOjaSKidHu/Kca6fHFOXQLLlpdjQ2Foe7XRxUNlf+
	9RPYFfv8qktF68Utcl3pO0D8L5ImEXK3q2+fEV3ICaZ7IyNaPawxB6tzrF4QLbSxY7y1VYqFt/9
	uOtRzqYi63ua+F652gcy4/IzirRI81683xGZoeLF5dvx1Pn0YSoT8ZX3OViakZmA0fHvc9IA83h
	MV38QLj3ZPw6YsY+lCLbtYE25viVaVfCuCy6RPo/9m1XkjITg0IrHEKmzlE/BRcYD3+CwcVFFUa
	ZQaFVbgU6ecimgSe518avHG1AVd63yq0dvQ2vKZGO3oWrxrsenKx1WOTOy7z6qinCPjDtswSbBR
	K9IWwvrsbSgEJvkLJzHDnMtFsRERJdNDoh/vTSUNHsYTQiDbJsAAAGzmEzj0MGrNRdz//aMnmr8
	flEA==
X-Received: by 2002:a17:90b:57d0:b0:3a4:b0a1:c7ed with SMTP id 98e67ed59e1d1-3b8e0647f8amr1532890a91.13.1797087322125;
        Sat, 12 Dec 2026 06:55:22 -0800 (PST)
X-Received: by 2002:a17:90b:57d0:b0:3a4:b0a1:c7ed with SMTP id 98e67ed59e1d1-3b8e0647f8amr1532874a91.13.1797087321676;
        Sat, 12 Dec 2026 06:55:21 -0800 (PST)
Received: from hyd-e160-a52-3.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8d710a0f4sm5167941a91.11.2026.12.12.06.55.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 06:55:21 -0800 (PST)
From: Gopi Chandra Sekhar Reddy Kanala <gopi.kanala@oss.qualcomm.com>
Date: Sat, 12 Dec 2026 20:25:05 +0530
Subject: [PATCH v3 2/3] soundwire: qcom: unmask a wake IRQ masked during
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
Message-Id: <20261212-qcom-swr-system-sleep-v3-2-b4d5d0237c39@oss.qualcomm.com>
References: <20261212-qcom-swr-system-sleep-v3-0-b4d5d0237c39@oss.qualcomm.com>
In-Reply-To: <20261212-qcom-swr-system-sleep-v3-0-b4d5d0237c39@oss.qualcomm.com>
To: Srinivas Kandagatla <srini@kernel.org>, Vinod Koul <vkoul@kernel.org>,
        Bard Liao <yung-chuan.liao@linux.intel.com>,
        Pierre-Louis Bossart <pierre-louis.bossart@linux.dev>
Cc: linux-sound@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org, Sashiko <sashiko-bot@kernel.org>,
        Gopi Chandra Sekhar Reddy Kanala <gopi.kanala@oss.qualcomm.com>
X-Mailer: b4 0.13.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797087311; l=2115;
 i=gopi.kanala@oss.qualcomm.com; s=default; h=from:subject:message-id;
 bh=IiUQ8YvD0u2+603Mlxu2ctfja4WGrKkiiC/PDHYs6N0=;
 b=wI7pJtwdifDmBPQhhDOcejZdefA7ej2b1mj6IzBh405sGCXzQWIxCVkpBG3TROATZNgeP70LA
 11I/8umpp9XAfA9yOY0sfotcBj4kUu26HZCuZ5Vwzu32n638ENRs8lW
X-Developer-Key: i=gopi.kanala@oss.qualcomm.com; a=ed25519;
 pk=4bCmbkbT6dfZt13k29qAL6yx8zUQ6p+yOdkRBH8lzXQ=
X-Authority-Analysis: v=2.4 cv=Zs14uN7G c=1 sm=1 tr=0 ts=6b1d605a cx=c_pps
 a=mDZGXZTwRPZaeRUbqKGCBw==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=nQz4wtB3UgcyMHmUC5UA:9 a=QEXdDO2ut3YA:10
 a=zc0IvFSfCIW2DFIPzwfm:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEyMDA1OSBTYWx0ZWRfX8n1fxjtFxd7c
 SHk0w3SA/BY7qxjSKt7MUC2yhjSkJlhPwLKw1iYbtAfbDD8W2JjY2d8gSueC2/6tzJBfQFM9vrc
 5OuP8TtRM79ARNVWqlbU2UYv5/nAxRbbT18/8SrbmFPN3g4YKAGZTWQIiko5XOo3lCqNIEVocbA
 hkowtCpGsjKh+x2mF5rJK1JSmOQnbnYNI6612sk/nQL0p5odk3dpFTudo16S8VeD/bAfP9qLYYv
 VJ4iYDnrtZnJJD78eS+OO5F7vjcjiXMYlRFN6A6DbYl3XXd+lF++louo8dKWVrEXzSJCiDpR/SP
 C2xu0DbCpRyoZzkFwdwswT8hJ6fwSDTu1Yz6ePV1EYKR2era+B9Tvv6FXo+GR6tGJXVGo5Pq3x6
 KReDmGYWz//4P9z1CUNVGdoW5f47Pk1r6D/YsFRZZo5l8NN5cX+uCurmrTsK8uUwm9ORp4gskCW
 fVY2nsYh2J3HNB42nvQ==
X-Proofpoint-GUID: MeowCawwSJnqfMODvbth3RvLoWdW2voW
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEyMDA1OSBTYWx0ZWRfX+Zx0SI4oF16q
 XlEeVkdqIMJuKhSahcSsGhGZA93EcTFdMJoaDBu69wBFJ85t8zxu0qw9y+7dxQpVhM7fEphXJpQ
 QpEwbc162qmhi6+hBT8DVa7rpfDJodU=
X-Proofpoint-ORIG-GUID: MeowCawwSJnqfMODvbth3RvLoWdW2voW
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_06,2026-12-12_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 impostorscore=0 clxscore=1015 suspectscore=0 malwarescore=0
 priorityscore=1501 spamscore=0 bulkscore=0 lowpriorityscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612120059

The wake IRQ handler cannot resume the controller while runtime PM is
disabled for system sleep: pm_runtime_get_sync() returns -EACCES and
the handler only masks the wake IRQ.

The PM core disables runtime PM from suspend_late to resume_early, and
device interrupts are resumed before resume_early. If a peripheral
signals a wake while the controller is runtime suspended across system
sleep, the wake IRQ fires in that window and gets masked. Nothing
unmasks it until the controller is runtime resumed for another reason,
so the wake is never serviced and later wakes are missed as well. With
a WCD93xx headset codec on the bus, jack and button events are lost.

Add a system resume callback, which runs after runtime PM is enabled
again. Wait for a wake IRQ handler that may still be running, and then,
if the controller is runtime suspended with its wake IRQ masked, unmask
it. The peripheral keeps the data line high until the bus clock
restarts, so the wake IRQ fires again and the handler resumes the
controller.

Reported-by: Sashiko <sashiko-bot@kernel.org>
Closes: https://lore.kernel.org/r/sashiko-outbox-240601@kernel.org
Signed-off-by: Gopi Chandra Sekhar Reddy Kanala <gopi.kanala@oss.qualcomm.com>
---
 drivers/soundwire/qcom.c | 15 +++++++++++++++
 1 file changed, 15 insertions(+)

diff --git a/drivers/soundwire/qcom.c b/drivers/soundwire/qcom.c
index ef4fc95cc4ac..fdea800f3a4e 100644
--- a/drivers/soundwire/qcom.c
+++ b/drivers/soundwire/qcom.c
@@ -2202,7 +2202,22 @@ static int swrm_runtime_suspend(struct device *dev)
 	return 0;
 }
 
+static int swrm_resume(struct device *dev)
+{
+	struct qcom_swrm_ctrl *ctrl = dev_get_drvdata(dev);
+
+	if (ctrl->wake_irq > 0) {
+		synchronize_irq(ctrl->wake_irq);
+		if (pm_runtime_status_suspended(dev) &&
+		    irqd_irq_disabled(irq_get_irq_data(ctrl->wake_irq)))
+			enable_irq(ctrl->wake_irq);
+	}
+
+	return 0;
+}
+
 static const struct dev_pm_ops swrm_dev_pm_ops = {
+	SYSTEM_SLEEP_PM_OPS(NULL, swrm_resume)
 	RUNTIME_PM_OPS(swrm_runtime_suspend, swrm_runtime_resume, NULL)
 };
 

-- 
2.43.0


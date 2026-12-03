Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796283754;
	b=D1UIOpeUZejQE4VG6uHU9537YvMPJ1/m/lDloCaVYJnGcTYqVkV24dW6NrtxNhMkDHO/
	 zbMaYNdu0hbCT40rYhcQHvv69/wf2lVc4Tuk/qmZPLBEYpxfm8zlpgyvKacgxyBoAf9oN
	 6mdB0psXER/BWmM2H34p6/NJCi5KTYSP9+ranKf169fGThn92fYS1B+tTm+VxJgxOOkTt
	 9sJfGHKcSqawNyvtMxQICF9dLnarw+26rEPHKpDIFCIHIIMRif8Z4+WR/TMSzk9lqesQz
	 dDuTBWEr1mQLqFcVFfNtL7vd7azfJleHU95VqdTkMrk5CDlpgsuFxlnK5aazw+64btg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796283754;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=nNQ2/fSTKFnixY6jexuxy9g+xRH0aAX+4fMa9KO0jQ0=;
	b=mAB3QKzsyy4iIOJ8yHCVpRUhvIzLUetJuLeiJhujqRtI3mFh53NYwhc4TggAKOWtFquu
	 E2Ji2FT4vK6SbC1n9EC1UEg9tWFYGonsmeeDhdGsk0CqiX+1NBnAZTuz6VOWadxE/75bK
	 zIgOW7WZA9HushM6qxxS9J4XuFLxLRqZQyyRI+xqgRxoTqBilHOFfHfw+119vANyJYiNE
	 hvuDUIkT2p87SmgJvyMeFQuanMB6VgHLMMirPBAgHqGvwzind0QrVSJgFB+cgN4gXSEpN
	 GKY92OzOO2C3YkPk8y7B1RxQOIEa3hmayV6zRByc+eB2h5qSmnHisSelPJN+mbHXVyw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=dGrXujiF;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=HNzSn0R9;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 688AB606A322
	for <linux-sound@vger.kernel.org>; Thu,  3 Dec 2026 07:42:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 688AB606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=dGrXujiF;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=HNzSn0R9
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B36k1aQ4058644
	for <linux-sound@vger.kernel.org>; Thu, 3 Dec 2026 07:42:33 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	nNQ2/fSTKFnixY6jexuxy9g+xRH0aAX+4fMa9KO0jQ0=; b=dGrXujiF52iuvgbU
	UwFr2PjcXKR/PHbHZ2mbdqVAb/Hu/qYiUcNsWHJp1tUv2qvnjszfbc7BnQEJyJfJ
	/rXAQ9zzVnd2RGskfJYjlxrazHqM4dhi5KIhS1xofuzle3gUC7h7b5a0IhS0T4iK
	026xWuPpxQUsfKbEb8Q5wbdYSiwThyr1/wz6ILVsI6eEGjwccWNxCuxZ0V7SmlHh
	3ceLXVR84yRnoLfkOGPeYDHXdT7i65i407aLeTDEWFeo2NNjdXe4cpv5kxbQHBaF
	teLrxmPJcc4nnNFF8Zimee1hJDrQ+30jdUf9ckYSiJjC5ZiIP8SMJRI+wPLE72Wj
	3NPZcA==
Received: from mail-pf1-f200.google.com (mail-pf1-f200.google.com [209.85.210.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jb2sqgcud-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-sound@vger.kernel.org>; Thu, 03 Dec 2026 07:42:33 +0000 (GMT)
Received: by mail-pf1-f200.google.com with SMTP id d2e1a72fcca58-8dc6a7e891aso693958b3a.0
        for <linux-sound@vger.kernel.org>; Wed, 02 Dec 2026 23:42:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796283753; x=1796888553; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=nNQ2/fSTKFnixY6jexuxy9g+xRH0aAX+4fMa9KO0jQ0=;
        b=HNzSn0R9tcyKmL7KEZukYaupgVK+7wSnOWa6e2h6vaH5CJGVr88Gy5JBhDr8zCMsWa
         YLdVQCslUd950bGvnwex7F61wNlB2ZEl4FDGcl/a8huSts8YA6auU6g9IcEfM0bdayTK
         s9ZjVcTfSucGk8cd0CHJVVH7TSzanp2EaxJn80On82mRTmvdHUea+GVPIXYduE+LT9rh
         vCRI8+tQmemwXIIpGsmDTx8ALaU5MTbSUWYKYB9xwK3vQkCF/bUTJsNGMLailUgyqXi4
         q5YsIq4+d3m5zSJd9lCIkJKBSDTP4+FetozqxOdELF1Snu1NvBQWiXP+XLr0loK6Ewls
         35ig==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796283753; x=1796888553;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=nNQ2/fSTKFnixY6jexuxy9g+xRH0aAX+4fMa9KO0jQ0=;
        b=tAnPjSmD6nFc3M4SX7pKZRnQjNshmweWoV2y1lGHg3+b7NXhjflP2PXcNLysqpFiw/
         T6yZ0gRixQnDcKlKSeMyxvj9nGa7e3/oV04n7J6N9jVfVp7iQZblRxjnG/2Spa43OrDG
         3WNHlIIGhY/jAsjvU0D7Iq6KZKhPOKBnYTao26+Kk9pEtDrYmmAhjKfJS9jYX5HsT8Qi
         GzZOMkkawTtZEsqAY9ubEgo8y9jco976NW1Iqno00XOIxzYgKQYbNasf/lPAGpfz9jbC
         i7BlKPgcGFYd1dPbfl3jGlFKllxwSRXKn7sqzGAlNDz9kTmGe6kvduVYAIxwFxLa/Jxx
         nedA==
X-Forwarded-Encrypted: i=1; AL+hErHNvULM/RyPayv/Eyu2enHVlWAmZ6IUE9Q3s2g9k6o83nYjyNl9fGvk/8D6Pg6YM1seBmNr1375rgqW+w==@vger.kernel.org
X-Gm-Message-State: APuU4Z8Xe56owWebJbwKKft1PxX9rjKOQ+ELoUb21uVtIETXzWpHsTL2
	EzVmePNh7creyeDxZGINI/FvlRSY3ydW8VHDTKo7O6oK9mky56oayS0ZBTJ4Ull3TNHBkVXlbsM
	JF1fGR3Y4ZaVzuRN3vIvEeLkDSiQ0ZFOxdxBML8mlev1WdKzXq8vjDxqVnwhfRDx02w==
X-Gm-Gg: AZFdTZfFc95Ne+FS7zkAtlyPkqWgO8GLGoaUnLxXqEKmP8O35jdyZNploSkaSvaxi78
	uQXeGKIB804sEEO7KVa1IUUnPsTN8cXLsZfwiJUN3vYoXswFV6jO7is+SK+6T06oK4CA2coFJmT
	WhaQ8PG9WtEe76hkQXeHW/MbvyXyIr26XEIwj3LiygT6hL1ejg0aaaEFHG7cT7x/h7RPfIpRFjQ
	+U2r468TyjkBSLPL5kyglxzk3seg6Hy+NZTTKYIZMibN5KT9Hfoq7CD7MhotP4Pqb2/kLzf6bq0
	pY9io/s3p8D19Ow1CFVrp0Uxi3//g19X3OoXPYbsFMg+6e/Fq5rn2fgGs1wmm6sMbT7q84cx7YX
	gJGfY9Qqst4Vlr3CAoPbHi8ENPDf/1pPLNHIvjRBuWne0sjrVfxMEKPFHsDlc/QPbRpoifaCw6O
	Ho
X-Received: by 2002:a05:6a00:ac86:b0:8a0:2882:852c with SMTP id d2e1a72fcca58-8dcce84c99dmr862456b3a.51.1796283752813;
        Wed, 02 Dec 2026 23:42:32 -0800 (PST)
X-Received: by 2002:a05:6a00:ac86:b0:8a0:2882:852c with SMTP id d2e1a72fcca58-8dcce84c99dmr862446b3a.51.1796283752276;
        Wed, 02 Dec 2026 23:42:32 -0800 (PST)
Received: from hu-nandam-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8c872e45756sm23357959b3a.27.2026.12.02.23.42.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 23:42:32 -0800 (PST)
From: Ajay Kumar Nandam <ajay.nandam@oss.qualcomm.com>
Date: Thu, 03 Dec 2026 13:11:05 +0530
Subject: [PATCH 3/4] soundwire: qcom: dispose IRQ mappings on controller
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
Message-Id: <20261203-ak-gt-soundwire-qcom-mmrole-rework-v1-3-046ce68c8b0e@oss.qualcomm.com>
References: <20261203-ak-gt-soundwire-qcom-mmrole-rework-v1-0-046ce68c8b0e@oss.qualcomm.com>
In-Reply-To: <20261203-ak-gt-soundwire-qcom-mmrole-rework-v1-0-046ce68c8b0e@oss.qualcomm.com>
To: Srinivas Kandagatla <srini@kernel.org>, Vinod Koul <vkoul@kernel.org>,
        Bard Liao <yung-chuan.liao@linux.intel.com>,
        Pierre-Louis Bossart <pierre-louis.bossart@linux.dev>
Cc: linux-arm-msm@vger.kernel.org, linux-sound@vger.kernel.org,
        Ajay Kumar Nandam <ajay.nandam@oss.qualcomm.com>,
        Ravi Hothi <ravi.hothi@oss.qualcomm.com>
X-Mailer: b4 0.15.0
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDAzMCBTYWx0ZWRfX7JXfYt31VYOC
 U/7+X709fa5gLag/XDIhq7IkBM5uPDfh6aaZ9ZnFKWIEbgkhY0v1Agj6KbLw+y70TAy4jL3XreA
 wQCH82cIAyv0wzfT9vxnq2gilm/OrfXm8ltWMO83PaaIeau5FkKqD/gze3lc2DuqxNj4TlWXzrB
 /g56wFd+b4wC/HRQsMHNcHN2923fcIxC6raUftjS4uOAjN6EQlsxRGkwunZzoJO2Z+ljZc5h9XE
 W0TmeaE31k2hvZpCn9Emm/COrfna2f+IG+iL7c64GfsfKlg7EaJXe/K4YHHaLCnHj1b2ppxCJfb
 5MqWgVdwppAKMZIqt+Pb7F4O/NTjp1WepdvdvvFQTD/QC+cuAlLvKux5ejy4gONo28Rn53VRZfn
 2VmNj7nwAS/s9WOndBYgQfTY7V+1K+BRyH0mSwJ4WY7FKR2N2GJ+v1wW/jpxmFT8VJDzEqmjmSD
 W3D3BWi35kH96nnSy0g==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDAzMCBTYWx0ZWRfX0zNWvBi1Ihdr
 5b7V9isbO0enCH0rQxEwNVmNyMttyd9Dqgy7KH4aHbsBh3lAsk2lGDwN8vkh9D7WS6RdzvmYHQG
 yitF5LC4glpJ6YnlQWydtb/40qeMeS0=
X-Proofpoint-GUID: VRKkaVvTF8-PIrXOMRNp8n9EvNASO-9E
X-Authority-Analysis: v=2.4 cv=B4IsQ+tM c=1 sm=1 tr=0 ts=6b111d69 cx=c_pps
 a=mDZGXZTwRPZaeRUbqKGCBw==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=EUspDBNiAAAA:8 a=r0fF262oFzmbX4sZGd8A:9 a=QEXdDO2ut3YA:10
 a=zc0IvFSfCIW2DFIPzwfm:22
X-Proofpoint-ORIG-GUID: VRKkaVvTF8-PIrXOMRNp8n9EvNASO-9E
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_02,2026-12-02_07,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 adultscore=0 suspectscore=0 lowpriorityscore=0 bulkscore=0
 impostorscore=0 malwarescore=0 spamscore=0 phishscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612030030

of_irq_get() creates an irqdomain mapping that persists until it is
explicitly disposed; devm_request_threaded_irq() only manages the
interrupt handler, not that mapping.

During an ADSP restart, repeated controller remove/probe cycles leave
mappings from earlier controller instances behind, on both the
primary and wake IRQs.

Add a devm_add_action_or_reset() disposal action right after each
successful of_irq_get(), so a later probe failure or a normal
remove() disposes the mapping exactly once.

Also reject a 0 return from the primary of_irq_get(): of_irq_get()
never returns 0 for a valid IRQ, and the code was treating it as one.

Co-developed-by: Ravi Hothi <ravi.hothi@oss.qualcomm.com>
Signed-off-by: Ravi Hothi <ravi.hothi@oss.qualcomm.com>
Signed-off-by: Ajay Kumar Nandam <ajay.nandam@oss.qualcomm.com>
---
 drivers/soundwire/qcom.c | 20 ++++++++++++++++++--
 1 file changed, 18 insertions(+), 2 deletions(-)

diff --git a/drivers/soundwire/qcom.c b/drivers/soundwire/qcom.c
index d23d6ec56fed..b1656412ffab 100644
--- a/drivers/soundwire/qcom.c
+++ b/drivers/soundwire/qcom.c
@@ -1825,6 +1825,12 @@ static int qcom_swrm_multi_master_setup(struct qcom_swrm_ctrl *ctrl)
 	return ret;
 }
 
+/* devm_request_threaded_irq() frees the handler, not this mapping. */
+static void qcom_swrm_dispose_irq_mapping(void *data)
+{
+	irq_dispose_mapping((unsigned long)data);
+}
+
 static int qcom_swrm_probe(struct platform_device *pdev)
 {
 	struct device *dev = &pdev->dev;
@@ -1879,11 +1885,16 @@ static int qcom_swrm_probe(struct platform_device *pdev)
 	}
 
 	ctrl->irq = of_irq_get(dev->of_node, 0);
-	if (ctrl->irq < 0) {
-		ret = ctrl->irq;
+	if (ctrl->irq <= 0) {
+		ret = ctrl->irq ? : -EINVAL;
 		goto err_init;
 	}
 
+	ret = devm_add_action_or_reset(dev, qcom_swrm_dispose_irq_mapping,
+					(void *)(unsigned long)ctrl->irq);
+	if (ret)
+		goto err_init;
+
 	ctrl->hclk = devm_clk_get(dev, "iface");
 	if (IS_ERR(ctrl->hclk)) {
 		ret = dev_err_probe(dev, PTR_ERR(ctrl->hclk), "unable to get iface clock\n");
@@ -1950,6 +1961,11 @@ static int qcom_swrm_probe(struct platform_device *pdev)
 
 	ctrl->wake_irq = of_irq_get(dev->of_node, 1);
 	if (ctrl->wake_irq > 0) {
+		ret = devm_add_action_or_reset(dev, qcom_swrm_dispose_irq_mapping,
+						(void *)(unsigned long)ctrl->wake_irq);
+		if (ret)
+			goto err_clk;
+
 		ret = devm_request_threaded_irq(dev, ctrl->wake_irq, NULL,
 						qcom_swrm_wake_irq_handler,
 						IRQF_TRIGGER_HIGH | IRQF_ONESHOT,

-- 
2.34.1


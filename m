Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796283749;
	b=ap/K+HxX4eD2E/v9JQNUk/tF/jg9P8nbjWYSEI7QFNwVUdKNFizzpgxjMYteyrjoQ3Pr
	 Q87DWeUEW9B7L2ayilaE9nwHZIMast0jZB4FPGkf18QmXzIVEq5YTOVRE3Htgf20pIe20
	 4AszWULinIVXnS+inJYrzSeZ5Rv6rc6n/bdrR72N45M3AByk+syCsRowh/qy+QUvMjVvd
	 YP/4lumma4bmq3vm0N1Ez+HXf6RLQluzfPoIjoVhzwqUoI9rUkvH1MksYn1XgY7nT4h27
	 /Q65jF5b6dhBiI9GP9CRwl914SWwx4xwRswkA10KUj2Eft+HOxIHdrwhhXzXWEAKDzw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796283749;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=PIfPj9dKrIw05rjew3YXWvX/Z+14Kc8P1geQpt7exzs=;
	b=VhgwJT4+aJIq0gS2T++VtoA+hB49pWlRNa9/L5cKlx3RZj25vddyW7SxAlJriPKrt4hR
	 aQIrN7rwN5xw6dQUJL74vzscsKaA6wkHnUSX3YChQXKN0XuLWf0mSqUJ6SVApL/y0//AC
	 pD/z321mXcDTTys1lb+mpiRO3tGKnM3/z3VSoFH9ChCH7Jv1TVnE2HWzhw903EgHPIs1v
	 56yCLMv7l+VBOU5NI+NdkZ7W5JnP2RFOgqS3hH09bGPPS5oQQnjsqPGiKAi88PClH+YQK
	 dWU7GBb7qBCDrntfqHfpul0Ug/BTgUQbvKnjzVgZTMUXaPGivU3gZ8uXnBZEUlj3HOg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=fmr4Nt7e;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=g7mFcvpg;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C0CB7606A32D
	for <linux-sound@vger.kernel.org>; Thu,  3 Dec 2026 07:42:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C0CB7606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=fmr4Nt7e;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=g7mFcvpg
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B36kWm0607851
	for <linux-sound@vger.kernel.org>; Thu, 3 Dec 2026 07:42:27 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	PIfPj9dKrIw05rjew3YXWvX/Z+14Kc8P1geQpt7exzs=; b=fmr4Nt7enQd4L/DX
	1UpmCJNhtEiix2nq9dEE4GiLhDd9ThWMcwTyPvm9ZGATc2CdCKkx3VO4opMr86L3
	4xKVOS+bhgXcIMKnK+G77bKl2rOsZWenPDFL6cBXVk1bL8h/TlzcTecTGnev7Hxy
	jO0ckGlrY8Q1bEu1FMAX1i5liH5YgCqCJY/VCBx+nCCmGoHaVTYz8bQB/qW2jINv
	AntQkasxhj9bzaNn87nwqatLzvzSjYdMoINCVXkXZWcQJ0RD5rGUjV2TqiGYUhR3
	TCWA1pO8rVL/CedAnvjwh/1HkMDF8ZqE9K9pg1A1AmPFG+M0LD2VVrZbq14LbGud
	/mc3IQ==
Received: from mail-pf1-f197.google.com (mail-pf1-f197.google.com [209.85.210.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jayjdsa1a-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-sound@vger.kernel.org>; Thu, 03 Dec 2026 07:42:27 +0000 (GMT)
Received: by mail-pf1-f197.google.com with SMTP id d2e1a72fcca58-8b7614e9762so9998900b3a.2
        for <linux-sound@vger.kernel.org>; Wed, 02 Dec 2026 23:42:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796283747; x=1796888547; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=PIfPj9dKrIw05rjew3YXWvX/Z+14Kc8P1geQpt7exzs=;
        b=g7mFcvpgoYqc/GvW+CQisY/8rxfLxcOAvl5mDTiXszQelvwwzK9NpVMqAHaUc/5mvZ
         gyC5+7gXvEE93F3LGiot015H4JixmRTVcyqWgx28r8rgc+l0ijSeeQ7tlot+i/78imSo
         2eYiqEe2I9NFZ/rLSF29WVMrshvENF9vAcFoLP+zz5PZZhyuzCtEk0NpC8d16WyzLxLC
         PQZhbqm8igTtodobxUkTfBhin0KLC3akJCyVBhGXqTQ2TEXCFBBIXxWLuCSXOivn3Cks
         iqHu8f6FIeTolepIYboaFttXzVDfrDL/uZWrq5OS5H6D9wko4bCUNTLj1kDWF4CHWU35
         Idww==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796283747; x=1796888547;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=PIfPj9dKrIw05rjew3YXWvX/Z+14Kc8P1geQpt7exzs=;
        b=qgx6fZSe0xwcPYFwk275fcR7jJaGl5YS7kFfML0Y334L1A5Yhun4/KQdBEFoZ/Fdeh
         b3icKlMBbbaVgc9HTrEWHDaIJO6vSIy88CXX0Ot2YGxkdM41yzRQtmWiyFT70GLUvOAy
         DJGgEYSFYObw4gFD4DF4eywIWLb+Kk6+tmw5uvqZuuhLCl/gqyyG4Ys+nK8kt8uIn4wh
         G0eWIK5ToduB/uPKwlN4PEvsUWT0fcd2i6R+8wIvih1Ngz0MIwTohRpsG65OdWiYV8ap
         4Hy/z3r+KR5gocxB9Y7NgGR4v307afOIswk9pZ0YLGSKjvwczJtdulB+X2orI7Hpewlo
         WsAQ==
X-Forwarded-Encrypted: i=1; AL+hErEgYatTZBDR+lhC+yw78a3UkHHx+eWOvaDMUQiNC3xemOP/BU+agzaOEqA5AtS8u34rrpZJffhZBvSm4Q==@vger.kernel.org
X-Gm-Message-State: APuU4Z+DabRb19k6sd4lUhxVsFKXsgeXRgPLRALzKb4TWVvK7FH/yhni
	z1YoxTTV/m4IZ5VPWqJA5Tb7joWOMrFz03KNfn5Y8UBUcpQDRdM4ObroV5KwjEs+TrPJ+vmgv6E
	FROXHxBR7pIPFZp3CBCTpqpm8PJoGfn2xzrV/Q2TEhSrLz7LThO5Hz1Lhiy5hOL0eQg==
X-Gm-Gg: AZFdTZdM2dYq1rfUF644kyt6wS+kq5ZqJdJg3T/DhZT3j4TsUYt2GeIdXJxaDIA3YuI
	CXU17wkiheWEeeMSdsqjIQ97CX6QZaEFbM9+8DvNyQRwS1jFosjnqSFVVmJZFWa/CUCVsCKH6Bo
	JRh1m5Deb8WnIBsuHHbpM6FiNUJNKA0MFYYzlolu41cF79IsRt+UU0WL812lGMZDhF1rgrCc9mj
	PlEJAM119OS1ixAExg5WRkUHYORD9VwDuBvnAytpLWIOATpp2/IsOIbgbe0OwWmynEB+uBC/3Xz
	ljg3ZW21aA2IubVQQUf2jLejEgOWT8qQlaUJ7zMajlPPgN8/9Fnocv1VmtK0X/1KatTbaJ93dYv
	ve6boPxWObDTu50fPT91w+hh8G7of40Y8YZNqzSECLFPjsOf+r5TzUvJIaU+WJ3o3mXOD5RpDvH
	Uw
X-Received: by 2002:a05:6a00:1c97:b0:8b5:a10a:a3df with SMTP id d2e1a72fcca58-8c87d32b84dmr36419897b3a.49.1796283746602;
        Wed, 02 Dec 2026 23:42:26 -0800 (PST)
X-Received: by 2002:a05:6a00:1c97:b0:8b5:a10a:a3df with SMTP id d2e1a72fcca58-8c87d32b84dmr36419878b3a.49.1796283746081;
        Wed, 02 Dec 2026 23:42:26 -0800 (PST)
Received: from hu-nandam-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8c872e45756sm23357959b3a.27.2026.12.02.23.42.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 23:42:25 -0800 (PST)
From: Ajay Kumar Nandam <ajay.nandam@oss.qualcomm.com>
Date: Thu, 03 Dec 2026 13:11:03 +0530
Subject: [PATCH 1/4] soundwire: qcom: don't touch registers when the iface
 clock is not live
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
Message-Id: <20261203-ak-gt-soundwire-qcom-mmrole-rework-v1-1-046ce68c8b0e@oss.qualcomm.com>
References: <20261203-ak-gt-soundwire-qcom-mmrole-rework-v1-0-046ce68c8b0e@oss.qualcomm.com>
In-Reply-To: <20261203-ak-gt-soundwire-qcom-mmrole-rework-v1-0-046ce68c8b0e@oss.qualcomm.com>
To: Srinivas Kandagatla <srini@kernel.org>, Vinod Koul <vkoul@kernel.org>,
        Bard Liao <yung-chuan.liao@linux.intel.com>,
        Pierre-Louis Bossart <pierre-louis.bossart@linux.dev>
Cc: linux-arm-msm@vger.kernel.org, linux-sound@vger.kernel.org,
        Ajay Kumar Nandam <ajay.nandam@oss.qualcomm.com>,
        Ravi Hothi <ravi.hothi@oss.qualcomm.com>
X-Mailer: b4 0.15.0
X-Proofpoint-ORIG-GUID: XFRkCdQEXChyBRUhmbZQ6tgkcSjCkvt6
X-Proofpoint-GUID: XFRkCdQEXChyBRUhmbZQ6tgkcSjCkvt6
X-Authority-Analysis: v=2.4 cv=QpLLTlyd c=1 sm=1 tr=0 ts=6b111d63 cx=c_pps
 a=rEQLjTOiSrHUhVqRoksmgQ==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=hiBRi3pQyqiql1wa:21 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=EUspDBNiAAAA:8 a=7PNIfBzfSp9T1qUXQ60A:9 a=QEXdDO2ut3YA:10
 a=2VI0MkxyNR6bbpdq8BZq:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDAzMCBTYWx0ZWRfX+pcjMuWvTu8m
 YQV42lUvwW0kOkaBz+b7FMtlNBH7Ph2i61NHBzRvTkf2aCHyFvKVBHoZq49wfQaea9J+U5j01UY
 bEcSzuna9d6dv9yxsC7jiLDPEMSZzaw=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDAzMCBTYWx0ZWRfX611PvfsEt2Ph
 hwiAPD2PH7Cl+KP7nEz745yAgj+GlUhIB1CWllpnsXPuYwL5WyGRaTONnXEWN4BdxouDzfNP1TR
 5xxlJoTlLKdPjITi/y0blSTcddgvnkt1eiun44VQnr31ZieAwmHEDOiDcS/ppEsfLnHevOxTgPK
 WdnU5Ro6BjYvM2+r1Q392ti6C+NiV32fik50T9jgZXFn15Q1J8h9sGzPxCKDL0zSIhpJtEurzQ/
 AgCJ8Y3SN/yNUA0kMWvmyasJbwyzeNcgAW7DQ05okHujelzWG9suVQma0IaQjRi4HBil93o06b7
 oKyVOipTH1AZomx+uOunxCKE4auv7teH3NRE0WXqi+nZz9MCCtEe2JglKIpi5ZCvJTuY0vdsIqX
 7SWcty7VKgoOO5HQGm/QCcmNW+P44caT1WiFxr0kp1KBY+/iS4P3RRRoVscL3hHMiFihQYYpoER
 Gz4/IwcMcWl/NQTo/CA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_02,2026-12-02_07,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 malwarescore=0 spamscore=0 bulkscore=0 adultscore=0
 phishscore=0 impostorscore=0 priorityscore=1501 lowpriorityscore=0
 clxscore=1015 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612030030

swrm_runtime_resume() and swrm_runtime_suspend() enable or disable the
interface clock before accessing controller registers. The clock's
parent provider can go away while the controller still holds a valid
struct clk.

During an ADSP restart, this can happen when the provider disappears
before the SoundWire controller finishes its runtime-PM transition.

Check that the interface clock still has a parent before touching the
clock or the registers it gates, and treat a missing parent as a
no-op. Do this check before the multi-master role is handled, so it
covers the dependent role's early-return path as well.

Co-developed-by: Ravi Hothi <ravi.hothi@oss.qualcomm.com>
Signed-off-by: Ravi Hothi <ravi.hothi@oss.qualcomm.com>
Signed-off-by: Ajay Kumar Nandam <ajay.nandam@oss.qualcomm.com>
---
 drivers/soundwire/qcom.c | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/drivers/soundwire/qcom.c b/drivers/soundwire/qcom.c
index ad28a0fa345d..bd44d8913267 100644
--- a/drivers/soundwire/qcom.c
+++ b/drivers/soundwire/qcom.c
@@ -2076,11 +2076,20 @@ static void qcom_swrm_remove(struct platform_device *pdev)
 	clk_disable_unprepare(ctrl->hclk);
 }
 
+/* Check that the interface clock provider is still present. */
+static bool swrm_iface_clk_live(struct qcom_swrm_ctrl *ctrl)
+{
+	return !IS_ERR_OR_NULL(clk_get_parent(ctrl->hclk));
+}
+
 static int __maybe_unused swrm_runtime_resume(struct device *dev)
 {
 	struct qcom_swrm_ctrl *ctrl = dev_get_drvdata(dev);
 	int ret;
 
+	if (!swrm_iface_clk_live(ctrl))
+		return 0;
+
 	/* no bus of its own; the primary restarts the link */
 	if (ctrl->mm_role == QCOM_SWRM_MM_DEPENDENT)
 		return clk_prepare_enable(ctrl->hclk);
@@ -2159,6 +2168,9 @@ static int __maybe_unused swrm_runtime_suspend(struct device *dev)
 	struct qcom_swrm_ctrl *ctrl = dev_get_drvdata(dev);
 	int ret;
 
+	if (!swrm_iface_clk_live(ctrl))
+		return 0;
+
 	/* the primary has already stopped the bus clock */
 	if (ctrl->mm_role == QCOM_SWRM_MM_DEPENDENT) {
 		clk_disable_unprepare(ctrl->hclk);

-- 
2.34.1


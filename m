Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797428331;
	b=bKtWR6rg72CYIrT1QKNTC5Gwpnch1ivvF77LdCWOWDwR8NAlxSGB70FI5GPlhJ3A0oEJ
	 VHVrujD8FWBZerjGNSgE4SxGjPmSFsEgHH9DIMMPJPnUJOR+/VOoZu2BnU603rzfPge1a
	 qNAPouM75gLSxouTBE/bQSogL9BM3UqicXtDEwPvKu46N4by8S/EqT3KARdig/z0SrGs1
	 jRRpBETgNEwOQrwb8NhWrHMtv6dZkcfX4QRS5UQNwFsk34GR/m9zxM4qtyG1JVp64HUiN
	 RcvsZXvJO519LkbJ0feYz64J/Ck5yDwFxi4SuLTlzPT6rlRxiHHpHiitu9sCnPC0Kmg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797428331;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=H33ITUSp8xmHIGjxAoOfk8qeJ3Uy0tmmXaJkI0y0Gy0=;
	b=fUc5l2zrDq5BwoHse1ArwI+c8gR6tQg2vUt75yFDLnt+7Rx6EAj2sVoaDM/vZXrYOfmd
	 mMZWSfKXGb4PRpEfZhID84XinkZc1+VoCpmZT4tatJkxY5BzDZ/XC+ROIZYR4/Q7RL4JA
	 1rS2vq+R6R7SKbYIcyb6koYDrcx01c/Cgd5eK1n76i+HYs0Zeg8ugwOs8aeP1zZWVHyO3
	 luCStOEsHfhysORxhZmbPBFpOkb/q+NhWMY6PxA1sz1cJamfODni5G46LYugEjRWGJolX
	 mcp0MkmWjI1kAGHiIL0mYTosKC6H7E/zMvJ+fsVRZr3bwN4v2UQw6aaacUPQrCBRZlg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=UVEMFeur;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=kWXMqjZd;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 67E1F606A321
	for <linux-sound@vger.kernel.org>; Wed, 16 Dec 2026 13:38:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 67E1F606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=UVEMFeur;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=kWXMqjZd
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BGBbKrJ1405477
	for <linux-sound@vger.kernel.org>; Wed, 16 Dec 2026 13:38:45 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:message-id:mime-version
	:subject:to; s=qcppdkim1; bh=H33ITUSp8xmHIGjxAoOfk8qeJ3Uy0tmmXaJ
	kI0y0Gy0=; b=UVEMFeuryPYoKDDln5oTOwdOMFYq1NbsLcIVeQ6PB3AWjYdvCCz
	UJpXOcMeprhPDeqF/dBkbtVseUEXvvaUdhjwCauVco1NjbRuW/Hrxjn/cxDv4L8s
	f2b0boI1n0nKVXOTjAK77S3wXQtWhHWr4CfPt9At70ZM9QzUFnwW2vXzG56GOJwE
	VB5bIKebbNdhHrLqHGdvBSmZWDE9rVkGcMVUdN24IZGNn3wklwEREebc2IKQsi0b
	dxJJdc+S13cvMfaD9OGxoURMPk3HEuiYbULr3X6+GSCQFTfWLtBOwx3vN8jPeGvT
	cZXfXZlJ6rMbpbXfJXmbPwWoLVSgOQH5HMQ==
Received: from mail-dy1-f197.google.com (mail-dy1-f197.google.com [74.125.82.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkbp5by3v-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-sound@vger.kernel.org>; Wed, 16 Dec 2026 13:38:45 +0000 (GMT)
Received: by mail-dy1-f197.google.com with SMTP id 5a478bee46e88-389f9f0bdaaso5679268eec.1
        for <linux-sound@vger.kernel.org>; Wed, 16 Dec 2026 05:38:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797428324; x=1798033124; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=H33ITUSp8xmHIGjxAoOfk8qeJ3Uy0tmmXaJkI0y0Gy0=;
        b=kWXMqjZdbdlJITS83RKOVw1IaHsj/JUTzBS0DgaXt7YFxRjfyYNwZtzOt4B1UfWY3V
         IDkwrw9+AGHBwh4cmRd6B4fii4p/F0+ZIvEpvElEGqBbkIem/6Xo0yn5hKd6B9UAXSFg
         Eq6NrDHF56/M+fKV7Vj95QOMmRDeJECV489espzYNolrXLo6DqFwx7+ZDSgtcDmBHi/6
         pXukRg6Io23fFQN/JsJ/BTImmzR0eawullzStNvGgLHu7Zh50FE2hwDPqKy/EoE70Du8
         sWKcreZet6VwlAdmYOXAU9FlfbPsnty73mZzC4WhVjQ6kr9FkolPDSUWRPhtNebUmpj3
         HpUw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797428324; x=1798033124;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=H33ITUSp8xmHIGjxAoOfk8qeJ3Uy0tmmXaJkI0y0Gy0=;
        b=U6xes1jnb6oXUD89dijsWPRKlztb0b3ft7HSJDGxOLor0v5oX3ZzZkSwybtAcPlx1v
         O3YoHc6ddxY62MCELUXZkd5y+kzeGgu/p84YH83MEtzujrG9lMh87R4TBMy+IdezhLod
         9t7huCozJ1xmTa7Ur84N/KEkP6Ao9b6DL0PnxUl7Ep0Su3bJcsJ+fOuyQErgkKwi1yzO
         nuOtBaqCDrXDidLTYHMNLrB/RVoYiW31BFaLZsormWxmfZW+a9Me7ICb3rA3YyYYLr/t
         M6lqCjKXYB1PhX8BrRP3Ups0B3QEl7e2/kOdnC42jZDlpl6bibwYfoMdGBM5y++JymPZ
         6LAw==
X-Forwarded-Encrypted: i=1; AL+hErGZs+cmxjxYsyTxoWXRs74+DYMTrFh2DH0PD45xx7qhMw6i68LukVKG/bS36w1TuzPwWHMAh9i3HcQNcg==@vger.kernel.org
X-Gm-Message-State: AB4q+uFEDm964eHz3OrAKkoP7QXFUDYQCt4SPdQLZ5QTkq6JiPNSjocI
	3x+c5EU4yVnVOtwzIEF8lBkWhCuq8SHe3jBuo/LkJZIqAvyW4H/lw+kc+j9nVy15V0jl4yRyjKr
	oU1WjxAuEiyY+Hd6x/oVsi0jta5Q5ufnA6lJqoUgh+yubDbSvquhvyUqHRfuYeYAhEyV8Lz10dg
	==
X-Gm-Gg: AZFdTZf89sEC0isIqNl48bokZK/CQ6Q5INlaGT7EJBUxknGNRhR8sj88n/7lMWGNU0u
	nX/3P0MsCSvjkMWUKYvWKReESA/T/0U7YHsp+oBJOO2XhGWJmp985Bz+J9Zwr9aTQ2VClB0QfdR
	zhugC7bN3togJTfNzT3NmjZs7q4l622caV7apbD/y1vvBoiFJo2xUZRh7T2G1qDS98GUIT9oCqJ
	3qpECcuwjrxVN/1gYXPPhkPnMHXty0f3K1mA6VTNwUJRhfsjnuPqoBny//V0Ixn1o+3H93sKh8X
	H17KpN1fE5ZNPujl2w7SAOTy6Ap5HnBi/7So4fg2xNtg+qKxYkfnBJQiTlpxvjIVXZpABgLanTT
	gkoGZvE+aOTHQeyffuCdZHsLcwgg/dwnnNUMsRfEnj8t7l7Yl/3zKxJr1XJO1E0eIg2503VLDke
	vHKl1iBz3+8WjGUS/E3HqtSp9mQxJDTPitd4AaNfTWhQA=
X-Received: by 2002:a05:7300:238e:b0:387:4b50:f0e7 with SMTP id 5a478bee46e88-38a578056f1mr2956966eec.32.1797428324019;
        Wed, 16 Dec 2026 05:38:44 -0800 (PST)
X-Received: by 2002:a05:7300:238e:b0:387:4b50:f0e7 with SMTP id 5a478bee46e88-38a578056f1mr2956923eec.32.1797428323304;
        Wed, 16 Dec 2026 05:38:43 -0800 (PST)
Received: from QCOM-aGQu4IUr3Y.qualcomm.com (i-global052.qualcomm.com. [199.106.103.52])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a41a682d0sm13262749eec.27.2026.12.16.05.38.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 05:38:43 -0800 (PST)
From: Shawn Guo <shengchao.guo@oss.qualcomm.com>
To: Vinod Koul <vkoul@kernel.org>
Cc: Srinivas Kandagatla <srini@kernel.org>,
        Bard Liao <yung-chuan.liao@linux.intel.com>,
        Pierre-Louis Bossart <pierre-louis.bossart@linux.dev>,
        linux-sound@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org,
        Shawn Guo <shengchao.guo@oss.qualcomm.com>
Subject: [PATCH] soundwire: qcom: Don't program port parameters that were never set
Date: Wed, 16 Dec 2026 21:38:36 +0800
Message-ID: <20261216133836.242910-1-shengchao.guo@oss.qualcomm.com>
X-Mailer: git-send-email 2.43.0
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
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA1NCBTYWx0ZWRfXzwdSYT3oTjrN
 f6/KkFdTQTB/euRWi8X+vHUPHv9RLgxcdiEy6ahP1sn8BGQhzdPzMypJ9U/x0atxqWMoVoH+lHE
 KIAhRSAndH3bZGQ9CXyZqd/7G8G7Bnw=
X-Proofpoint-GUID: TI3gGdRdtFH-2sEMtCKZ9JmtS24YhJx6
X-Proofpoint-ORIG-GUID: TI3gGdRdtFH-2sEMtCKZ9JmtS24YhJx6
X-Authority-Analysis: v=2.4 cv=PddqFShd c=1 sm=1 tr=0 ts=6b229465 cx=c_pps
 a=Uww141gWH0fZj/3QKPojxA==:117 a=b9+bayejhc3NMeqCNyeLQQ==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22 a=EUspDBNiAAAA:8
 a=07tP5E-SCWN8ltQCHi0A:9 a=PxkB5W3o20Ba91AHUih5:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA1NCBTYWx0ZWRfX+uL61fZbXd2F
 CkMTOJmUZ7iygfLt/h0ORvXU0jhyrnpBEmjJ/9xiv88imbn1bQRB3tsj2yHVlpS9Oa7/X5Ftglt
 KclO8REmcxO9kzpg2NuYsPRunu3SJ6GZ1A2hAUH6vPO2xqhNLB+CF3C9m+Horidt+TdTQ3uiiCe
 7NxVU+rjEc4I9CZ+83s6JIrSyVhYcgvkpTbwQDLkvWzUKwK95cUxsMsPVwnOfdzDaRgFC+/5G7f
 q7PWVkkLhn5faMYhm/REoLCO2ar1NfHcuOibEP8JFnmjSRIi4dKe/yrpgrVdCOAOP821L/8osC6
 Im+kG2wOVJZhqKybWzSt9/HQOZO7BX64uBiE3Y9TkKRSmdTw+inRjFNPWnnJnYqINNvlOYDvlL1
 KDaNQop6c3nk3UtcCiLml3lUSpy1T+lC2kVQHb3qV0rXxc+RWlNc1WHAbR4KCQotjQaZrLRYh1u
 JJ2/OasnsACgs0u+45w==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 clxscore=1015 lowpriorityscore=0 bulkscore=0 suspectscore=0
 adultscore=0 spamscore=0 priorityscore=1501 impostorscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160054

qcom_swrm_compute_params() only fills the port parameters of a master
port whose word length is set in the device tree, but
qcom_swrm_port_params() programs them for every port. For the other
ports, it writes bps - 1, i.e. 0xffffffff, to SWRM_DPn_BLOCK_CTRL_1() of
port 0, which is the register 0x100 below the block of port 1: 0x102c on
v2.0 controllers.

On X1E80100, only 2 of the 13 ports of each WSA controller have a word
length, so this write happens on every speaker stream. Since commit
55207a5b6959 ("soundwire: qcom: add multi-master support"), it also
triggers:

  WARNING: qcom.c:1234 at qcom_swrm_port_target+0x70/0x88 [soundwire_qcom]

No other effect has been observed.

Skip the ports whose parameters were never filled, which have port
number 0.

Fixes: 128eaf937adb ("soundwire: qcom: add support to missing transport params")
Signed-off-by: Shawn Guo <shengchao.guo@oss.qualcomm.com>
---
 drivers/soundwire/qcom.c | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/drivers/soundwire/qcom.c b/drivers/soundwire/qcom.c
index ad28a0fa345d..8346d0aac86b 100644
--- a/drivers/soundwire/qcom.c
+++ b/drivers/soundwire/qcom.c
@@ -1209,6 +1209,14 @@ static int qcom_swrm_port_params(struct sdw_bus *bus,
 	struct qcom_swrm_ctrl *ctrl = to_qcom_sdw(bus);
 	u32 offset = ctrl->reg_layout[SWRM_OFFSET_DP_BLOCK_CTRL_1];
 
+	/*
+	 * qcom_swrm_compute_params() only fills the port parameters of ports
+	 * with a word length. Don't write bps - 1 for the others, which would
+	 * put 0xffffffff in the register before the port 1 block.
+	 */
+	if (!p_params->num)
+		return 0;
+
 	return qcom_swrm_port_reg_write(ctrl, p_params->num,
 					SWRM_DPn_BLOCK_CTRL_1(offset, p_params->num),
 					p_params->bps - 1);
-- 
2.47.3


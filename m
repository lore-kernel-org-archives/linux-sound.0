Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796074518;
	b=rdt0k5F79hlWrOiNPnwOn7qLw+8tWQuuy4PoTf8lO5PonBzLdaRh81PdoB2WEREfXbWi
	 vqsTuoCujsj2wsy3ZBShjqYJ4AMaKnUbFPg5r5eoGmFdwHFNcuYvcbLuqVHEuB4ufGw32
	 P+bedhHGtDAG0cRXlXNZnyCvFHfYvVKLy4xx82+7EZUnberIYcIbhdlpAAx0UxDDwS4Z+
	 K6TlnrEJgNx2JXcFo07s3d6Tm4RwSO5WuhcxURe0siuvRX83TmR78GkpVG3ifdbHEDjsY
	 vSQnTGyCuqLcSxf2mxP4ElIYL5pGgn7ubaFLlKoaiIk0aKVqHzUAcKvjTlwGsXdqInQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796074518;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=UrlWggm/tmdKeogVgNStFvq8hMF7HwwNJc6Nu3pwPGo=;
	b=pq6GGSWVP5jZyhyuYOMFZ4UmBySwXCLbHh3E/gozEincEXvIg7R4H03wLmevXqa1x+ap
	 2GK+CN1XH0DHMJF4mID/mXrI5x53N5qK7duls7PtFVxCkw3RjktonThkLTELNghVw0UkD
	 cL9vbDPbn1Fk6SATbzVt8v6W2408CSTJn2whx3oPuJ4jJ534Q0d38gRwP4EyyO9RYAODT
	 jfO57ZfHG3KU/f/F0/AW9VJMxvUiPvBxPbHJw1KpGb3feyDeE0Kf+EOI2xIAu/k4gWPEB
	 mCbzXyZSG+nzwhzJ6dy4L6PNIDA4CxzcKkou0o/U3Rz203eWubzRMZz2dy6JsI2PrHA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=lYh3Mzlm;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Kj51ybUg;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7CFD3606A320
	for <linux-sound@vger.kernel.org>; Mon, 30 Nov 2026 21:35:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7CFD3606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=lYh3Mzlm;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Kj51ybUg
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AUKQDUj2820217
	for <linux-sound@vger.kernel.org>; Mon, 30 Nov 2026 21:35:18 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	UrlWggm/tmdKeogVgNStFvq8hMF7HwwNJc6Nu3pwPGo=; b=lYh3Mzlm4H5kPqR9
	D7JFWgSWLs6rwYHV4iPy9ne5qNcgFnkeNnFr+29L4/BH9D0Ba3RoYS5l8bOIX2lj
	1tq5pZYUGmXqSYMXOa4J7+8CDYtA6xd1IQaZX76fAu6MTWXHT+EMr0W2rzgeqqoR
	iCHJrnEi1pWgrpIjwzbinF/vJERI6/ISl224DyoeZNQbH517Yb6V8jVxwFkrWu7s
	a5xRsKa1QP3HoMzkaHJxhjhzWRV6rkCtMXwlst7Sh5UVSmnszQOg2J0U/qqyTPOp
	h7QtfOyjuaBrxnabRchgPENsW+6sHUFddYxRa0eTjH1x9FRN0RDTDjSU5ouyPyKP
	0wys+Q==
Received: from mail-dy1-f198.google.com (mail-dy1-f198.google.com [74.125.82.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j972dtqvc-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-sound@vger.kernel.org>; Mon, 30 Nov 2026 21:35:17 +0000 (GMT)
Received: by mail-dy1-f198.google.com with SMTP id 5a478bee46e88-375bac6bd21so10503714eec.0
        for <linux-sound@vger.kernel.org>; Mon, 30 Nov 2026 13:35:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796074517; x=1796679317; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=UrlWggm/tmdKeogVgNStFvq8hMF7HwwNJc6Nu3pwPGo=;
        b=Kj51ybUgbxafsEmUsnr2fkELpZbj0bch7W3pXD4pFa8UbDShGx8MeaFT+2S5GupnpI
         8mqE0/eYxVe8XRufKvP9gZkLaxcl0hZ8RHQJ9kfe3Z7DkUF0K/ZmW1SrIeKSuG14S14M
         dnuAAdUuDt7KG0Yek3pQX+iD33Xj61tEIxO8fGP14i5wPGA+HNbQ4eGBXP+05FEAxvMb
         NXU33F2RP01H3o54mB/vzzFB1iy7SvPsvGhedV4WGjXDB+aof94h8NjwXIIpWsvO6VRJ
         4H/v4X1mNLZ1uutDG3WEMYCUS7xy4DBmdSKtFjW+mKWchO3ZI6f8vXcSdShpunbIZJBJ
         3LEg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796074517; x=1796679317;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=UrlWggm/tmdKeogVgNStFvq8hMF7HwwNJc6Nu3pwPGo=;
        b=Z+Mh8MRRvJTAPvGQ7PLJHJvroolMkmyBbCFs2fFXb8S4VT1IDJv/STX7nodCHdKbck
         KqZT60lePLe38+9MP/RLlRjdgkIW05EcleM9QnJhr/f1bIAhQRjYjt11G2iEXqeH3lpc
         xMoRXTbaVbpaXjsBMJFCY2MtXRPbRBdikxOMFXkjeKteJAZt5Ba0rwiIwiwZXH2M321K
         ARDbiO4p4t24EyMCd8ATl9qIE7/cdbnXlZrzgrN8JlKmnGXARVMfatJcNt3RE4zmGTm2
         Q2UFwKVWzqzT5WhzVP9INVRfUtANzJmgWRAzIsr3CmS/pqH0zJ8TUhwJAW5kFikPBE58
         3s6Q==
X-Forwarded-Encrypted: i=1; AL+hErEcn1LQ3JookpOA/kAPBeDFdLcWob70+FWXMm4oyY5o67URJgiND0m8tHAjcEoQw0hCSv++leTLmz6SGg==@vger.kernel.org
X-Gm-Message-State: APuU4Z8GTwoZsksSweIPB/dmET8nUOfG3Weip0slCPJIJnO5E9+qrCqE
	tUqpK0rP/lypCshswAWUeZKStpUJZDL1CIywy9XRlr5caNmbQwvYjS4kupGNlqOFZHJbZDl6aht
	B0LdQ66Dj6cOKzsYEe7ub+KniN+3Vd30gBjnyHVd6opsic7MljtdgzrHQFtjZk8zLsg==
X-Gm-Gg: AZFdTZe/S+FRlpz+Uijnj2LGNHkvfuTgBNvcVeNFFejbVQ5LuEey1WZRXMH9JF+NBgh
	H5k/jUYAKFA1mC5XcFJ69iH6ndomUMkDtPiDwF6Brj+B5InULIcrnYnAMo+LD0pDDynZ/prpoFj
	VWLnR1hwZzndDrynoGRyVqbTQ3mBGoDXZsUzbp9u9Pet5uxugEs+l9mDHyMCX05/7Th4N3e1uEu
	u4yWH9wVdICyycczjdCV19cBQX2h+0G0fZ1H6/8wK4Z2UM351wyPFchJQXqpfnHJ6dy8lxKLcM4
	GHeFFwDU0Uy4ykeKFXHPhZbp24ZDRjKrIvW3vmh+L3QfIhJ4hxdCEYQdlT8gjtSOI2Z95e7W8SE
	OtkV3tgZuiXxU2Nlolv+pl8h48unAo3IPJ3+0M6i3E9NdlLoBRJufRZY+rad3n7heP92QCiC9hf
	UqUEmeL+rYXw==
X-Received: by 2002:a05:7301:d18b:b0:386:b4f1:dab0 with SMTP id 5a478bee46e88-386b4f1e04fmr25979175eec.1.1796074516624;
        Mon, 30 Nov 2026 13:35:16 -0800 (PST)
X-Received: by 2002:a05:7301:d18b:b0:386:b4f1:dab0 with SMTP id 5a478bee46e88-386b4f1e04fmr25979139eec.1.1796074515810;
        Mon, 30 Nov 2026 13:35:15 -0800 (PST)
Received: from hu-mohs-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-386f676c3ccsm26852218eec.12.2026.11.30.13.35.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 13:35:15 -0800 (PST)
From: Mohammad Rafi Shaik <mohammad.rafi.shaik@oss.qualcomm.com>
Date: Tue, 01 Dec 2026 03:04:04 +0530
Subject: [PATCH v8 9/9] ASoC: qcom: lpass: Add support for Hawi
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
Message-Id: <20261201-add_shikra_support-v8-9-5e56d0ad3810@oss.qualcomm.com>
References: <20261201-add_shikra_support-v8-0-5e56d0ad3810@oss.qualcomm.com>
In-Reply-To: <20261201-add_shikra_support-v8-0-5e56d0ad3810@oss.qualcomm.com>
To: Srinivas Kandagatla <srini@kernel.org>,
        Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Jaroslav Kysela <perex@perex.cz>,
        Takashi Iwai <tiwai@suse.com>, Krzysztof Kozlowski <krzk@kernel.org>
Cc: Mohammad Rafi Shaik <mohammad.rafi.shaik@oss.qualcomm.com>,
        linux-sound@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>,
        Prasad Kumpatla <prasad.kumpatla@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796074455; l=5925;
 i=mohammad.rafi.shaik@oss.qualcomm.com; s=20260424;
 h=from:subject:message-id; bh=3hUljeQRRNYiEGPFDQ8FRYP7waGVhPcOEHmhMzAn+BU=;
 b=ec0uGNG5oy/TBUxXSZZwJwKP0CqQkFvLoVbunH1eKBGGRrKE+c7T2EihUeNcK+Rdl0lTftb5g
 c4Xqd8/YNMmAeCd+tYb5Uxzha1WeXxGv5Ghz6e0o8zTVqDAu15jDySQ
X-Developer-Key: i=mohammad.rafi.shaik@oss.qualcomm.com; a=ed25519;
 pk=KZedmYgMGYOzuTpLGv56tdrL+pTLDP8pdmfQ91xemiA=
X-Proofpoint-ORIG-GUID: n-jBhoLPCV3bcI9sN7P0LU8vGgxkZSch
X-Proofpoint-GUID: n-jBhoLPCV3bcI9sN7P0LU8vGgxkZSch
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDA4NiBTYWx0ZWRfXyt/J5EH2zPCG
 JY7S8SzzJaRvG19TFeRor2aji3D4dYeKd7e6znb5QGtOtfEsx6UV1ks82ltk8M7JJOQwYqnN/W3
 Pxq3e9iYbe4r3G26AFGReLQ6ADMyEBTB5add+xRiODm1fnagFJXWg5iJCZwirl6YicZnO0CMUN1
 H/8ZrPMhOyv8c9/S/pMLwuemMBKmJxaPFPIb09EAvQ7oAqApWjPk/UKbMH+hviq9OFbWgitt87i
 jLroNKLCV471RDmNoaBu2VDM2smUTHUlrD/O2SMDqlD3nu6qiiIXo+nwtWDMZEVjzB4/zOvIrFu
 rxl42vsDIx00IBEJfODbazAmHyQGRxZPEwWbF/GxsQCqEFH3S07Nh2Y+2hzp5ALhUb50XF02P8W
 +5yB5Wxw34mxEPMPM2ScQzhZSqL5nR0usORIV1Ip0nHtu2IT6MLkTF04Y0sOiUumiR6wbVwg2TH
 UD/gJoT104yUYU6IiiQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDA4NiBTYWx0ZWRfX8LErHUWjS2F+
 cR7PdPGhxpoPEjeusMpQoXpvdTTJn95aEqchHBa9OYHQQbqIf82rgrsDpYSTKi+zxMe/axZsEZ9
 saYEa0eIjiGA5+0VpbJEr/eWH3ivRUw=
X-Authority-Analysis: v=2.4 cv=V5joQuni c=1 sm=1 tr=0 ts=6b0dec15 cx=c_pps
 a=wEP8DlPgTf/vqF+yE6f9lg==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=EUspDBNiAAAA:8 a=zKpKYew1M8ZmoBANItAA:9 a=QEXdDO2ut3YA:10
 a=bBxd6f-gb0O0v-kibOvt:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_05,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 spamscore=0 lowpriorityscore=0 phishscore=0 clxscore=1015
 malwarescore=0 bulkscore=0 suspectscore=0 priorityscore=1501 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611300086

From: Prasad Kumpatla <prasad.kumpatla@oss.qualcomm.com>

Hawi and Maili use the LPASS codec v4.0, RX macro register layout
of LPASS codec v4.0 matches the v2.5+ layout, so reuse the existing
v2.5 register access helpers, controls, widgets and register defaults
for it. Unlike Shikra, Hawi does not require FS counter bypass or
adaptive filter blocks.

Add the "qcom,hawi-lpass-rx-macro" and "qcom,hawi-lpass-va-macro"
compatibles, both pointing at the sm8550 match data, so the version is
read back from the hardware at probe.

Enable the VA macro heartbeat pulse and the RX/VA macro LPR clocks on Hawi.

Signed-off-by: Prasad Kumpatla <prasad.kumpatla@oss.qualcomm.com>
Signed-off-by: Mohammad Rafi Shaik <mohammad.rafi.shaik@oss.qualcomm.com>
---
 sound/soc/codecs/lpass-rx-macro.c | 14 ++++++++++++++
 sound/soc/codecs/lpass-va-macro.c | 25 +++++++++++++++++++++++++
 2 files changed, 39 insertions(+)

diff --git a/sound/soc/codecs/lpass-rx-macro.c b/sound/soc/codecs/lpass-rx-macro.c
index ada88e5f3b1a..dd5223013574 100644
--- a/sound/soc/codecs/lpass-rx-macro.c
+++ b/sound/soc/codecs/lpass-rx-macro.c
@@ -665,6 +665,7 @@ struct rx_macro {
 	struct clk *mclk;
 	struct clk *npl;
 	struct clk *macro;
+	struct clk *lpr;
 	struct clk *dcodec;
 	struct clk *fsgen;
 	struct clk_hw hw;
@@ -677,6 +678,7 @@ static void rx_macro_disable_clocks(struct rx_macro *rx)
 	clk_disable_unprepare(rx->npl);
 	clk_disable_unprepare(rx->mclk);
 	clk_disable_unprepare(rx->dcodec);
+	clk_disable_unprepare(rx->lpr);
 	clk_disable_unprepare(rx->macro);
 }
 
@@ -688,6 +690,10 @@ static int rx_macro_enable_clocks(struct rx_macro *rx)
 	if (ret)
 		return ret;
 
+	ret = clk_prepare_enable(rx->lpr);
+	if (ret)
+		goto err_lpr;
+
 	ret = clk_prepare_enable(rx->dcodec);
 	if (ret)
 		goto err_dcodec;
@@ -713,6 +719,8 @@ static int rx_macro_enable_clocks(struct rx_macro *rx)
 err_mclk:
 	clk_disable_unprepare(rx->dcodec);
 err_dcodec:
+	clk_disable_unprepare(rx->lpr);
+err_lpr:
 	clk_disable_unprepare(rx->macro);
 
 	return ret;
@@ -3841,6 +3849,10 @@ static int rx_macro_probe(struct platform_device *pdev)
 	if (IS_ERR(rx->macro))
 		return dev_err_probe(dev, PTR_ERR(rx->macro), "unable to get macro clock\n");
 
+	rx->lpr = devm_clk_get_optional(dev, "lpr");
+	if (IS_ERR(rx->lpr))
+		return dev_err_probe(dev, PTR_ERR(rx->lpr), "unable to get lpr clock\n");
+
 	rx->dcodec = devm_clk_get_optional(dev, "dcodec");
 	if (IS_ERR(rx->dcodec))
 		return dev_err_probe(dev, PTR_ERR(rx->dcodec), "unable to get dcodec clock\n");
@@ -3998,6 +4010,8 @@ static const struct of_device_id rx_macro_dt_match[] = {
 		.data = (void *)LPASS_MACRO_FLAG_HAS_NPL_CLOCK,
 	}, {
 		.compatible = "qcom,sm8550-lpass-rx-macro",
+	}, {
+		.compatible = "qcom,hawi-lpass-rx-macro",
 	}, {
 		.compatible = "qcom,sc8280xp-lpass-rx-macro",
 		.data = (void *)LPASS_MACRO_FLAG_HAS_NPL_CLOCK,
diff --git a/sound/soc/codecs/lpass-va-macro.c b/sound/soc/codecs/lpass-va-macro.c
index 87532e4da5d2..1e785a5ad82e 100644
--- a/sound/soc/codecs/lpass-va-macro.c
+++ b/sound/soc/codecs/lpass-va-macro.c
@@ -266,7 +266,9 @@ struct va_macro {
 	struct clk *mclk;
 	struct clk *npl;
 	struct clk *macro;
+	struct clk *lpr;
 	struct clk *dcodec;
+	struct clk *hb;
 	struct clk *fsgen;
 	struct clk_hw hw;
 	struct lpass_macro *pds;
@@ -315,8 +317,10 @@ static const struct va_macro_data sm8550_va_data = {
 static void va_macro_disable_clocks(struct va_macro *va)
 {
 	clk_disable_unprepare(va->npl);
+	clk_disable_unprepare(va->hb);
 	clk_disable_unprepare(va->mclk);
 	clk_disable_unprepare(va->dcodec);
+	clk_disable_unprepare(va->lpr);
 	clk_disable_unprepare(va->macro);
 }
 
@@ -328,6 +332,10 @@ static int va_macro_enable_clocks(struct va_macro *va)
 	if (ret)
 		return ret;
 
+	ret = clk_prepare_enable(va->lpr);
+	if (ret)
+		goto err_lpr;
+
 	ret = clk_prepare_enable(va->dcodec);
 	if (ret)
 		goto err_dcodec;
@@ -336,6 +344,10 @@ static int va_macro_enable_clocks(struct va_macro *va)
 	if (ret)
 		goto err_mclk;
 
+	ret = clk_prepare_enable(va->hb);
+	if (ret)
+		goto err_hb;
+
 	ret = clk_prepare_enable(va->npl);
 	if (ret)
 		goto err_npl;
@@ -343,10 +355,14 @@ static int va_macro_enable_clocks(struct va_macro *va)
 	return 0;
 
 err_npl:
+	clk_disable_unprepare(va->hb);
+err_hb:
 	clk_disable_unprepare(va->mclk);
 err_mclk:
 	clk_disable_unprepare(va->dcodec);
 err_dcodec:
+	clk_disable_unprepare(va->lpr);
+err_lpr:
 	clk_disable_unprepare(va->macro);
 
 	return ret;
@@ -1973,10 +1989,18 @@ static int va_macro_probe(struct platform_device *pdev)
 	if (IS_ERR(va->macro))
 		return dev_err_probe(dev, PTR_ERR(va->macro), "unable to get macro clock\n");
 
+	va->lpr = devm_clk_get_optional(dev, "lpr");
+	if (IS_ERR(va->lpr))
+		return dev_err_probe(dev, PTR_ERR(va->lpr), "unable to get lpr clock\n");
+
 	va->dcodec = devm_clk_get_optional(dev, "dcodec");
 	if (IS_ERR(va->dcodec))
 		return dev_err_probe(dev, PTR_ERR(va->dcodec), "unable to get dcodec clock\n");
 
+	va->hb = devm_clk_get_optional(dev, "heartbeatpulse");
+	if (IS_ERR(va->hb))
+		return dev_err_probe(dev, PTR_ERR(va->hb), "unable to get heartbeatpulse clock\n");
+
 	va->mclk = devm_clk_get(dev, "mclk");
 	if (IS_ERR(va->mclk))
 		return dev_err_probe(dev, PTR_ERR(va->mclk), "unable to get mclk clock\n");
@@ -2188,6 +2212,7 @@ static const struct of_device_id va_macro_dt_match[] = {
 	{ .compatible = "qcom,sm8250-lpass-va-macro", .data = &sm8250_va_data },
 	{ .compatible = "qcom,sm8450-lpass-va-macro", .data = &sm8450_va_data },
 	{ .compatible = "qcom,sm8550-lpass-va-macro", .data = &sm8550_va_data },
+	{ .compatible = "qcom,hawi-lpass-va-macro", .data = &sm8550_va_data },
 	{ .compatible = "qcom,sc8280xp-lpass-va-macro", .data = &sm8450_va_data },
 	{ .compatible = "qcom,shikra-lpass-va-macro", .data = &shikra_va_data },
 	{}

-- 
2.34.1


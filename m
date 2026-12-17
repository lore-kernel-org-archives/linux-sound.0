Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797537004;
	b=QWetPfXp9nU+LP+IiO8HxlSQ0O/PHPJkemJZXoCsC6dhQBSQZKJPTIQASdYahonJR3YA
	 FNZ56fat+u9h+lNfssfJ8boGCHheCZ9ESDyqPiKWfCt/cXjwXVyVqT+nnU7kxx8tp0/x6
	 d951i+xOAsozroct3c7dY/sJ3rziri8G1NIDqRPdg1cWAmDQcc5uDQ5ZopHLLsJLizyGq
	 UbQ9X4+LcyPOOqXoY9O1Wi9j2Lm+fBvvjrlRSb3dI7V3VH5s4FFYo0eDfBNeiyCsaUaQJ
	 6GgmVrsum/RuyhNaiDljUll2tYsV930+URSn+3dJM4k30V9pXhvfhCNbLLiZZZwZqrQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797537004;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=3QrVVbJXDoMRKjOoYQ4xV7n/zxVeoFNQ2/RVh9lBse8=;
	b=BUyTjts54B9d2j7Rfch6lsNZQEQwB+Hcq8fOZaDWDW/5vkyzSMzuIYjfx80+IxYhPsLE
	 pzgtqRaXYMxpm209VdEXVj9WYb5Nv9Vbx48s6FYsJ1EPH6ABLNKIDVkkmhMt2tFcEPzSg
	 leIrSyiAd+lM9WhF+2hUyqbL5CaJW1nnwJf+E/ehY9hs18pB5Jx2WIj8WfVXeZX7oPnHf
	 9OBpeoh85KeS0QnzuBKRk4t2rYkULdkvXGGuZGOPAfv6Zlp/4EJ78MFnf67FeMMI/CY2T
	 EjbdK305kSQGemE3WWYQt2HBJSrb/eHDmreFWTyuST4JzVmZrL9Fyzn8a75zwXkN2Zg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=CpYKeFvt;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=gBtw6ggw;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D60AF606A331
	for <linux-sound@vger.kernel.org>; Thu, 17 Dec 2026 19:50:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D60AF606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=CpYKeFvt;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=gBtw6ggw
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BHJnEFo3086456
	for <linux-sound@vger.kernel.org>; Thu, 17 Dec 2026 19:50:02 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	3QrVVbJXDoMRKjOoYQ4xV7n/zxVeoFNQ2/RVh9lBse8=; b=CpYKeFvtB+riXW8f
	h6Y4GVySa1HLezeOLVCTfGTsj5eXTeM6rGxadJLgjdp97DnG6IsQ21vqLieBONyV
	1CXRyoSBaaMKrQWMNWdpIB2VxxSOxeOajC1w8fu4zunz5EkygnmU4FXo4kpaK62Q
	VvfY9RcmSXsHLyc6dkxOv1uxLRIyrr+/tYHoL2Sre7IjPXTKEjs+Xk2tUIIqUES7
	i6K84thmwENZZcjL3QEZJk4JyTP2WdDpAwsMBGJc0BLsFvYU5jPGzxUTDfxC5COw
	e1KXa0Oa9ifZ1tIO7wwRYBMrsp3eWwolQhNXA3fNJS0lRAt5pdoPprE9ED0DkJgx
	YDMcwQ==
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com [209.85.222.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmp7h81de-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-sound@vger.kernel.org>; Thu, 17 Dec 2026 19:50:02 +0000 (GMT)
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-9493e89d4f9so178217085a.2
        for <linux-sound@vger.kernel.org>; Thu, 17 Dec 2026 11:50:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797537002; x=1798141802; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3QrVVbJXDoMRKjOoYQ4xV7n/zxVeoFNQ2/RVh9lBse8=;
        b=gBtw6ggwPuXdvjujWLIVyVwr22xi9/18o4iPZ5uMsm19ouGm68hMK0+pK5MvmD2LKQ
         37pXMur25cqpxvJX/yTr2JJREsntV7oO5RB2b648AJjPUpiXpSgdx/yrfZS12kK12BQ0
         bdIKyp24pHSVvJaZmtfn7EPZSt6OEfLBI8HmFbSLZ6PCr9ZUaX6xDPFlnAoJiW/5NtlY
         Es03uN7OmsEQCrSaxy3RH5Y65kvAjGGaitjUbEM2aqKV53/qqXAkuZCnHi+56piwmVb2
         QkjuX/yUsd5QDJVMKw+4lp/XrTqEqEBtqylHBvMLVx3OMfBGuA12Kj+dkTAbmrM/KC/l
         LgVQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797537002; x=1798141802;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=3QrVVbJXDoMRKjOoYQ4xV7n/zxVeoFNQ2/RVh9lBse8=;
        b=VHKfuSeFOn31tyEqCGZJVGnNxan7UmCr+96Qate0v0kKkxjZgALkRuQgKr8SXPQ7m8
         fNvFv52B4shpiTpc4j72qZqFNOVE5QwKJ0Ft/vv3N5KPU3y/5q5g2F8v0QggBxK+9Knw
         UhfneT7IAvxgRJjc5JNHQhZSW7JK89nfBjLlqi+IwCB1CZqrnLMgPDuQlU54IxLJ/OML
         GBW1fNilwTXMIiwiceZhuwOIr5Cwvhu3E1ItTSNjusRFLB9POsFXhnls9pDx5cRgyrmT
         bt9bM/KrXKlObUVu7qvtb8EvtAkN3vo8YDfp0t3Vn3TORpazhdY57VTVcHDRAc3wnHMX
         JHmw==
X-Forwarded-Encrypted: i=1; AL+hErGjKfY+jfbNAWrPDxUsr+GP6jSHOV8KQkpri9+EGREynjd188d9eG7sP6pvqum1EXsU3Ar/q4SH/Vhf7Q==@vger.kernel.org
X-Gm-Message-State: AB4q+uGY4nUd1sgrn/JGqxKISS0e8TNpXShQ7eV627bcRDWxVSGANHyb
	mjsMJUncVqYaWCvez3rdwfvg4lC01CeY4pkr5j2gSGYQKuHy7V6ykUHrdLgkF85Eaf96n2LoDzu
	j8SlxG4k8yBy5UkJloHPPAKfImO4U380NBkeyhmNi7lGUu6SZ8mnMevtHhVBEcXP9dBfattreOQ
	==
X-Gm-Gg: AZFdTZejutVN0hzNCEqlUtyKpIH/a+XgrmEIQD9xzU8Yt1fA0hw6puQgcSdEE8dOrcL
	0BiyzogIdiBVwuxy8T1EtYlibvz5PO9UyV+Pk97HkdePFfMqWXJOK4SzzfkeuMJcw2G6A8mPs58
	ZOzmGeG940xupEp3WnK+FMrSs6Y1RbtRzijSNHNVin9otRJyybnjr5aK5197yaWracuFRxccYEB
	0KR8StFRvlyKLLSwAvyNXWEgCml36ovlamOXmTKBNozHi2C8K73Tml8/srtUUR6aVhs9mcA5YxL
	BHVxCuPhStw00INyXiptcMtx7Zm+2P7ATM8cMcOw77KVIBkGPk4obeT72AuDoBhI/NdI0e4yS69
	RXc43KAhOtrJpI2yI14oN5NFdjJzPbGqOePq/2ZbKMpi4mTgc7VLQQoRz9Oo7JwLhH6zJF8PbaU
	x+lvVhz374Z8IT/Whi2wJR8Am1ptTVID8+4Td7kWVif3rTRVNVJNpE6DvO+in+7mBf7VreAzoQ
X-Received: by 2002:a05:620a:564b:b0:94c:b159:dd2c with SMTP id af79cd13be357-94f13e1cb8emr427271185a.81.1797537001788;
        Thu, 17 Dec 2026 11:50:01 -0800 (PST)
X-Received: by 2002:a05:620a:564b:b0:94c:b159:dd2c with SMTP id af79cd13be357-94f13e1cb8emr427263685a.81.1797537001028;
        Thu, 17 Dec 2026 11:50:01 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c565aad5a4sm292560e87.19.2026.12.17.11.49.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 11:49:58 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Thu, 17 Dec 2026 21:49:52 +0200
Subject: [PATCH 1/2] ASoC: qcom: q6asm: fix PCM streams on MSM8996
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
Message-Id: <20261217-q6asm-fixes-v1-1-ab9729a54e64@oss.qualcomm.com>
References: <20261217-q6asm-fixes-v1-0-ab9729a54e64@oss.qualcomm.com>
In-Reply-To: <20261217-q6asm-fixes-v1-0-ab9729a54e64@oss.qualcomm.com>
To: Srinivas Kandagatla <srini@kernel.org>,
        Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>,
        Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>
Cc: Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>,
        linux-sound@vger.kernel.org, linux-arm-msm@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=11467;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=glg2BfpvhdSctxgTI/G7x8IEqkcwUs3jPm91ORji4AQ=;
 b=owGbwMvMwMXYbdNlx6SpcZXxtFoSQ7aKzUOF40nTevtZIg9s2fbi1nVn0Vlzd1yx4RWur//ln
 G/QqFjbyWjMwsDIxSArpsjiU9AyNWZTctiHHVPrYQaxMoFMYeDiFICJNPez/7MLWP75GhMjR6NN
 pVBV/UmpDRzmD2q0am/vV51RkDZFhdWbX2JG5EU/b2E1hwMcjyp+T1us3PRdbN2HpU8Y17vqnz6
 ePI3xs6Pb4031d13e1zDxTL8n4B5zhblJZ6pCt9eKK6c61yknz4mfsmHG5PQPP2MbrpXMKtqUd7
 vCZ1XmN73Nn7/kcPef2m7cLygRweDjomEu9Ka2r5rRa11FStAEYBgYr5zFbiH1r9SkV8P5XPzdL
 beSzzYKT3JuWHZ2olqqpcj7xbw+20omHPhqtfZe6aZjGQFp5X/4OR5zzG48vanlxvfAGbxVNbJa
 Lz/67NHhT9T9cLjdwDer0Ybr6MnjCySyGWdO7Ni0bXE6AA==
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDA3OCBTYWx0ZWRfX1ZL6Sn+iBfvc
 trx/jOTT+PUol/d/kiFbEMGktCP1uGkIIIqrA7Iqsi51plI/nfd9e56fzfGHh/QMb8BdfA045P0
 2TAEi9g692eKParsJ8DDnQYmpBpR+1LDXTebTAYqHA/tWZwviQKE3sFUQ/U/qRwRjd/g7UWpiNl
 JrKQobXjtV1OGtN9+ZX/vUjiRLZ6cda9Ke/p968eM27eRuaA/eGD0Lia+4k9xsa+dBFTUbYDeYd
 dFD3gndbLYLCwk+QsB6xHKlC6/vjO3NEQ9VBDP7Sbv4npS1fqgCGjCP/fJUjybKXmN+juojWSG4
 YSMvcfnRclX1ttG5qud+yUR6sKgNP6/zHADwtwUy8VYWih9/6oN0uCpYxfSAlK0bHkikCKoIpOa
 DcxonVPFU2GNSRaP8b8/QZ7XTq/WL5o3iBsfwPe/r+xk+vW+bgp0LjaVTD/R3/CU+RCfYpKC+qY
 CX04Hbw1gTj4iFvtBug==
X-Proofpoint-ORIG-GUID: gKcTbt9RZecuzg3l-N_Gw8G6FDXpfbxC
X-Authority-Analysis: v=2.4 cv=VOVIDNPX c=1 sm=1 tr=0 ts=6b243cea cx=c_pps
 a=hnmNkyzTK/kJ09Xio7VxxA==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22 a=EUspDBNiAAAA:8
 a=4eKOQDVlWBKRYCVqANsA:9 a=QEXdDO2ut3YA:10 a=PEH46H7Ffwr30OY-TuGO:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDA3OCBTYWx0ZWRfX8mgIqjGbtboM
 iP/RyDGJxGvhctISXKJthXkr79hmqPOx7VVhg3FiVptuZ51QYGeVODfknLzqX5o1mmByu7xgz7K
 A5rOslaekgk/OyMjS949drmEqSgpRmc=
X-Proofpoint-GUID: gKcTbt9RZecuzg3l-N_Gw8G6FDXpfbxC
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_06,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 bulkscore=0 suspectscore=0 adultscore=0 priorityscore=1501
 malwarescore=0 lowpriorityscore=0 clxscore=1015 phishscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612170078

Opening any PCM stream on MSM8996 fails since the driver stopped using
the V2 media format:

  q6asm-dai ...: cmd = 0x10db3 returned error = 0x1
  q6asm-dai ...: DSP returned error[1]
  q6asm-dai ...: q6asm_dai_prepare: q6asm_open_write failed

The ADSP firmware on that platform doesn't report the framework version,
so q6core falls back to AVCS_GET_VERSIONS. The versions returned by that
command use a different numbering: ASM has the version 0x70002, which
q6asm takes for the API version >= 2 and selects the V5 format. The
firmware supports neither V5 nor V4.

It does support V3, which also carries the sample word size and has the
same layout as V4, but without the endianness and mode fields. Make q6core
tell which kind of version it returns and use V3 unless the firmware
reports the framework version. Such firmware also rejects 32-bit samples,
so don't offer them to userspace there.

Fixes: f29b683543cc ("ASoC: qcom: q6asm: fix 24-bit PCM level via media format V4/V5")
Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 sound/soc/qcom/qdsp6/q6asm-dai.c |  9 +++++
 sound/soc/qcom/qdsp6/q6asm.c     | 87 ++++++++++++++++++++++++++++------------
 sound/soc/qcom/qdsp6/q6asm.h     |  1 +
 sound/soc/qcom/qdsp6/q6core.c    |  2 +
 sound/soc/qcom/qdsp6/q6core.h    |  1 +
 5 files changed, 74 insertions(+), 26 deletions(-)

diff --git a/sound/soc/qcom/qdsp6/q6asm-dai.c b/sound/soc/qcom/qdsp6/q6asm-dai.c
index 57cbce2bb0cb..3e339aa3a63f 100644
--- a/sound/soc/qcom/qdsp6/q6asm-dai.c
+++ b/sound/soc/qcom/qdsp6/q6asm-dai.c
@@ -444,6 +444,15 @@ static int q6asm_dai_open(struct snd_soc_component *component,
 								ret);
 	}
 
+	if (!q6asm_is_pcm_32bit_supported(prtd->audio_client)) {
+		ret = snd_pcm_hw_constraint_mask64(runtime,
+						   SNDRV_PCM_HW_PARAM_FORMAT,
+						   SNDRV_PCM_FMTBIT_S16_LE |
+						   SNDRV_PCM_FMTBIT_S24_3LE);
+		if (ret < 0)
+			dev_err(dev, "constraint for format ret = %d\n", ret);
+	}
+
 	runtime->private_data = prtd;
 
 	if (substream->stream == SNDRV_PCM_STREAM_PLAYBACK) {
diff --git a/sound/soc/qcom/qdsp6/q6asm.c b/sound/soc/qcom/qdsp6/q6asm.c
index ee1930e41d4b..b83d58ca30ed 100644
--- a/sound/soc/qcom/qdsp6/q6asm.c
+++ b/sound/soc/qcom/qdsp6/q6asm.c
@@ -40,6 +40,7 @@
 #define ASM_PARAM_ID_ENCDEC_ENC_CFG_BLK_V2	0x00010DA3
 #define ASM_SESSION_CMD_RUN_V2			0x00010DAA
 #define ASM_MEDIA_FMT_MULTI_CHANNEL_PCM_V2	0x00010DA5
+#define ASM_MEDIA_FMT_MULTI_CHANNEL_PCM_V3	0x00010DDC
 #define ASM_MEDIA_FMT_MULTI_CHANNEL_PCM_V4	0x0001320C
 #define ASM_MEDIA_FMT_MULTI_CHANNEL_PCM_V5	0x00013222
 /* ADSP ASM service API version at which the V5 PCM media format is supported */
@@ -103,7 +104,10 @@ struct asm_multi_channel_pcm_fmt_blk_v2 {
 	u8 channel_mapping[PCM_MAX_NUM_CHANNEL];
 } __packed;
 
-/* Note: in V4 the channel map precedes endianness/mode (unlike V5) */
+/*
+ * Note: in V4 the channel map precedes endianness/mode (unlike V5).
+ * V3 is the same, but ends after the channel map.
+ */
 struct asm_multi_channel_pcm_fmt_blk_v4 {
 	struct asm_data_cmd_media_fmt_update_v2 fmt_blk;
 	u16 num_channels;
@@ -220,7 +224,10 @@ struct asm_multi_channel_pcm_enc_cfg_v2 {
 	uint8_t   channel_mapping[8];
 } __packed;
 
-/* Note: in V4 the channel map precedes endianness/mode (unlike V5) */
+/*
+ * Note: in V4 the channel map precedes endianness/mode (unlike V5).
+ * V3 is the same, but ends after the channel map.
+ */
 struct asm_multi_channel_pcm_enc_cfg_v4 {
 	struct asm_stream_cmd_set_encdec_param encdec;
 	struct asm_enc_cfg_blk_param_v2 encblk;
@@ -969,17 +976,36 @@ static int q6asm_ac_send_cmd_sync(struct audio_client *ac, struct apr_pkt *pkt)
 }
 
 /*
- * Both the V4 and V5 multichannel PCM media formats carry the sample word size
+ * The V3, V4 and V5 multichannel PCM media formats carry the sample word size
  * needed to describe e.g. 24-bit samples held in a 32-bit word. V5 is only
- * understood by newer ADSP firmware (ASM API version >= 2); everything else -
- * including when the version query is unsupported and ainfo is left zeroed -
- * uses V4, which the QDSP6 firmware has supported since its introduction. (The
- * old V2 format, which lacks the word size, is no longer used for playback.)
+ * understood by newer ADSP firmware (ASM API version >= 2). Firmware which
+ * doesn't report the framework version (e.g. MSM8996) numbers its services
+ * differently and supports neither V4 nor V5.
+ */
+static u32 q6asm_pcm_fmt_id(struct audio_client *ac)
+{
+	struct q6core_svc_api_info *ainfo = &ac->q6asm->ainfo;
+
+	if (!ainfo->is_fwk_version)
+		return ASM_MEDIA_FMT_MULTI_CHANNEL_PCM_V3;
+
+	if (ainfo->api_version >= ADSP_ASM_API_VERSION_V2)
+		return ASM_MEDIA_FMT_MULTI_CHANNEL_PCM_V5;
+
+	return ASM_MEDIA_FMT_MULTI_CHANNEL_PCM_V4;
+}
+
+/**
+ * q6asm_is_pcm_32bit_supported() - Check if the firmware accepts 32-bit samples
+ * @ac: audio client pointer
+ *
+ * Return: true if 32-bit PCM streams can be opened
  */
-static bool q6asm_pcm_fmt_v5_supported(struct audio_client *ac)
+bool q6asm_is_pcm_32bit_supported(struct audio_client *ac)
 {
-	return ac->q6asm->ainfo.api_version >= ADSP_ASM_API_VERSION_V2;
+	return q6asm_pcm_fmt_id(ac) != ASM_MEDIA_FMT_MULTI_CHANNEL_PCM_V3;
 }
+EXPORT_SYMBOL_GPL(q6asm_is_pcm_32bit_supported);
 
 /**
  * q6asm_open_write() - Open audio client for writing
@@ -1024,9 +1050,7 @@ int q6asm_open_write(struct audio_client *ac, uint32_t stream_id,
 		open->dec_fmt_id = ASM_MEDIA_FMT_MP3;
 		break;
 	case FORMAT_LINEAR_PCM:
-		open->dec_fmt_id = q6asm_pcm_fmt_v5_supported(ac) ?
-			ASM_MEDIA_FMT_MULTI_CHANNEL_PCM_V5 :
-			ASM_MEDIA_FMT_MULTI_CHANNEL_PCM_V4;
+		open->dec_fmt_id = q6asm_pcm_fmt_id(ac);
 		break;
 	case SND_AUDIOCODEC_FLAC:
 		open->dec_fmt_id = ASM_MEDIA_FMT_FLAC;
@@ -1160,13 +1184,20 @@ int q6asm_media_format_block_multi_ch_pcm(struct audio_client *ac,
 					  uint16_t bits_per_sample,
 					  uint16_t sample_word_size)
 {
-	bool use_v5 = q6asm_pcm_fmt_v5_supported(ac);
+	u32 fmt_id = q6asm_pcm_fmt_id(ac);
+	bool use_v5 = fmt_id == ASM_MEDIA_FMT_MULTI_CHANNEL_PCM_V5;
 	struct asm_multi_channel_pcm_fmt_blk_v5 *fmt_v5;
 	struct asm_multi_channel_pcm_fmt_blk_v4 *fmt_v4;
 	struct apr_pkt *pkt;
 	u8 *channel_mapping;
-	int pkt_size = APR_HDR_SIZE +
-		       (use_v5 ? sizeof(*fmt_v5) : sizeof(*fmt_v4));
+	int pkt_size = APR_HDR_SIZE;
+
+	if (use_v5)
+		pkt_size += sizeof(*fmt_v5);
+	else if (fmt_id == ASM_MEDIA_FMT_MULTI_CHANNEL_PCM_V4)
+		pkt_size += sizeof(*fmt_v4);
+	else
+		pkt_size += offsetof(typeof(*fmt_v4), endianness);
 
 	void *p __free(kfree) = kzalloc(pkt_size, GFP_KERNEL);
 	if (!p)
@@ -1177,8 +1208,8 @@ int q6asm_media_format_block_multi_ch_pcm(struct audio_client *ac,
 	q6asm_add_hdr(ac, &pkt->hdr, pkt_size, true, stream_id);
 	pkt->hdr.opcode = ASM_DATA_CMD_MEDIA_FMT_UPDATE_V2;
 
-	dev_dbg(ac->dev, "%s: fmt=%s rate=%u ch=%u bps=%u word=%u (asm api %u)\n",
-		__func__, use_v5 ? "V5" : "V4", rate, channels,
+	dev_dbg(ac->dev, "%s: fmt=%#x rate=%u ch=%u bps=%u word=%u (asm api %u)\n",
+		__func__, fmt_id, rate, channels,
 		bits_per_sample, sample_word_size, ac->q6asm->ainfo.api_version);
 
 	/*
@@ -1201,14 +1232,13 @@ int q6asm_media_format_block_multi_ch_pcm(struct audio_client *ac,
 		channel_mapping = fmt_v5->channel_mapping;
 	} else {
 		fmt_v4 = p + APR_HDR_SIZE;
-		fmt_v4->fmt_blk.fmt_blk_size = sizeof(*fmt_v4) -
+		fmt_v4->fmt_blk.fmt_blk_size = pkt_size - APR_HDR_SIZE -
 					       sizeof(fmt_v4->fmt_blk);
 		fmt_v4->num_channels = channels;
 		fmt_v4->bits_per_sample = bits_per_sample;
 		fmt_v4->sample_rate = rate;
 		fmt_v4->is_signed = 1;
 		fmt_v4->sample_word_size = sample_word_size;
-		fmt_v4->mode = 0;	/* default Q-factor per bps/word_size */
 		channel_mapping = fmt_v4->channel_mapping;
 	}
 
@@ -1459,14 +1489,21 @@ int q6asm_enc_cfg_blk_pcm_format_support(struct audio_client *ac,
 					 uint16_t bits_per_sample,
 					 uint16_t sample_word_size)
 {
-	bool use_v5 = q6asm_pcm_fmt_v5_supported(ac);
+	u32 fmt_id = q6asm_pcm_fmt_id(ac);
+	bool use_v5 = fmt_id == ASM_MEDIA_FMT_MULTI_CHANNEL_PCM_V5;
 	struct asm_multi_channel_pcm_enc_cfg_v5 *enc_v5;
 	struct asm_multi_channel_pcm_enc_cfg_v4 *enc_v4;
 	struct apr_pkt *pkt;
 	u8 *channel_mapping;
 	u32 frames_per_buf = 0;
-	int pkt_size = APR_HDR_SIZE +
-		       (use_v5 ? sizeof(*enc_v5) : sizeof(*enc_v4));
+	int pkt_size = APR_HDR_SIZE;
+
+	if (use_v5)
+		pkt_size += sizeof(*enc_v5);
+	else if (fmt_id == ASM_MEDIA_FMT_MULTI_CHANNEL_PCM_V4)
+		pkt_size += sizeof(*enc_v4);
+	else
+		pkt_size += offsetof(typeof(*enc_v4), endianness);
 
 	void *p __free(kfree) = kzalloc(pkt_size, GFP_KERNEL);
 	if (!p)
@@ -1493,7 +1530,7 @@ int q6asm_enc_cfg_blk_pcm_format_support(struct audio_client *ac,
 	} else {
 		enc_v4 = p + APR_HDR_SIZE;
 		enc_v4->encdec.param_id = ASM_PARAM_ID_ENCDEC_ENC_CFG_BLK_V2;
-		enc_v4->encdec.param_size = sizeof(*enc_v4) -
+		enc_v4->encdec.param_size = pkt_size - APR_HDR_SIZE -
 					    sizeof(enc_v4->encdec);
 		enc_v4->encblk.frames_per_buf = frames_per_buf;
 		enc_v4->encblk.enc_cfg_blk_size = enc_v4->encdec.param_size -
@@ -1597,9 +1634,7 @@ static int __q6asm_open_read(struct audio_client *ac, uint32_t stream_id,
 	switch (format) {
 	case FORMAT_LINEAR_PCM:
 		open->mode_flags |= 0x00;
-		open->enc_cfg_id = q6asm_pcm_fmt_v5_supported(ac) ?
-			ASM_MEDIA_FMT_MULTI_CHANNEL_PCM_V5 :
-			ASM_MEDIA_FMT_MULTI_CHANNEL_PCM_V4;
+		open->enc_cfg_id = q6asm_pcm_fmt_id(ac);
 		break;
 	default:
 		pr_err("Invalid format[%d]\n", format);
diff --git a/sound/soc/qcom/qdsp6/q6asm.h b/sound/soc/qcom/qdsp6/q6asm.h
index 2d969dbffcff..09c47b002c49 100644
--- a/sound/soc/qcom/qdsp6/q6asm.h
+++ b/sound/soc/qcom/qdsp6/q6asm.h
@@ -144,6 +144,7 @@ int q6asm_stream_remove_trailing_silence(struct audio_client *ac,
 					 uint32_t trailing_samples);
 int q6asm_cmd(struct audio_client *ac, uint32_t stream_id,  int cmd);
 int q6asm_cmd_nowait(struct audio_client *ac, uint32_t stream_id,  int cmd);
+bool q6asm_is_pcm_32bit_supported(struct audio_client *ac);
 int q6asm_get_session_id(struct audio_client *c);
 int q6asm_map_memory_regions(unsigned int dir,
 			     struct audio_client *ac,
diff --git a/sound/soc/qcom/qdsp6/q6core.c b/sound/soc/qcom/qdsp6/q6core.c
index 48825756a7ab..1bb33ea49633 100644
--- a/sound/soc/qcom/qdsp6/q6core.c
+++ b/sound/soc/qcom/qdsp6/q6core.c
@@ -269,6 +269,7 @@ int q6core_get_svc_api_info(int svc_id, struct q6core_svc_api_info *ainfo)
 
 			ainfo->api_version = info->api_version;
 			ainfo->api_branch_version = info->api_branch_version;
+			ainfo->is_fwk_version = true;
 			ret = 0;
 			break;
 		}
@@ -282,6 +283,7 @@ int q6core_get_svc_api_info(int svc_id, struct q6core_svc_api_info *ainfo)
 
 			ainfo->api_version = info->version;
 			ainfo->api_branch_version = 0;
+			ainfo->is_fwk_version = false;
 			ret = 0;
 			break;
 		}
diff --git a/sound/soc/qcom/qdsp6/q6core.h b/sound/soc/qcom/qdsp6/q6core.h
index 4105b1d730be..b96170523cab 100644
--- a/sound/soc/qcom/qdsp6/q6core.h
+++ b/sound/soc/qcom/qdsp6/q6core.h
@@ -7,6 +7,7 @@ struct q6core_svc_api_info {
 	uint32_t service_id;
 	uint32_t api_version;
 	uint32_t api_branch_version;
+	bool is_fwk_version;
 };
 
 bool q6core_is_adsp_ready(void);

-- 
2.47.3


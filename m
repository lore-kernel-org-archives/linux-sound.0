Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797422292;
	b=Yyvuvs+nVhCMoGb2fEVHGDgeId3uHIyJfr93Gy8GnJmygaZD8yOKF6rsmBhUXVcBmyrS
	 r/Q+SlL65n9Xum3silynGcTLd7Z3RS2F3ZwqTHSpUHj+vZFv0hgn9EXUJZ3i3TYc692eO
	 qOdfu0qEKs88+M0NojVlJ0wWSxLLk7C9c+t7ZazbRnq7oTZlgORQxxttnwSjk1qJbI3y/
	 dHoA66e9Il65HWeEMGqZzq+goBuwiKqu2idWafC4B8vQE402kVLNslXhtgbUec7obM6ya
	 0wNUkDPF8g0HF9sLnTAyxeei0zGhBixyZ3N2HhliAAGZThJHk6YKjSuPTr3UhZR1p9w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797422292;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=xXGMWBF04Lh/OFpiv2FxSA3aRIf7B3S/6zZlDwz6++w=;
	b=qym0C7O7RF7wXZSfr8qdBhEFK2Uq0gOEOmpKRzLzXbzvzqgKkB0dpECFWAz6cohjT4db
	 JAilNujsvmBidhi5I6utX3xVqRLhgiZnzd5WbPGSdJwVUvov9hUWqZLlih5wmPnrNdCk6
	 LeD+TJUbCXV3EkF2tyN2Qj77UYKMlF5KGufm7NmEp3ixzi7Jc+lh0lSMc5Ie7Hu3RYcRM
	 ARRWUxNrQRLy/bUXuyfUJ9Stb/4xqO4c0ruPjw0jZ/wRotBAXTqGDshYqfRGnq3k6feJ/
	 GmFc/DxrENnm7RVL7F9DuW78nwnCiESZlfAP9buUD6FtxNywNyq3Kfygbtb8QxktD8Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=JgX9Azj9;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=WMi9sOEB;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EC5AA606A320
	for <linux-sound@vger.kernel.org>; Wed, 16 Dec 2026 11:58:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EC5AA606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=JgX9Azj9;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=WMi9sOEB
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BGBbKZA1405473
	for <linux-sound@vger.kernel.org>; Wed, 16 Dec 2026 11:58:10 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	xXGMWBF04Lh/OFpiv2FxSA3aRIf7B3S/6zZlDwz6++w=; b=JgX9Azj9/NQnXKeE
	/89V6D8A7oQvUeJQ1UgiARU4kcTCVJcqKWDseRKGf3k/4HPgKV9ynm5+FbFQx9hk
	fPDY437uNl12X5lf0Aj+xe53LxYWSDDDcBjv07vwMgI1oijk92KUehVkMNdimPFd
	WJoCZq33euxjkoTAc9rj7bls8opT3MjsUhQEkaNaQxmBQnGpuRNH9DItH+k3cT6L
	7u2eYKPDezH7kBSTQ9aL41x5S6m/h2B1DGIn5ocjIIqDn8gfY7tuijf8eeP5a0i5
	V5xzrzJuEUWfwgjEMUa6XnU29FmQ3VN9U/x/qLMRmmTMZoK8+nSUNQwA+UDdWTX/
	5NbJsQ==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com [209.85.222.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkbp5bk1p-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-sound@vger.kernel.org>; Wed, 16 Dec 2026 11:58:09 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-93f3969a2a7so298960885a.2
        for <linux-sound@vger.kernel.org>; Wed, 16 Dec 2026 03:58:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797422289; x=1798027089; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=xXGMWBF04Lh/OFpiv2FxSA3aRIf7B3S/6zZlDwz6++w=;
        b=WMi9sOEBF0d2xWqWatux+Dm8yuD1xdkINbsL0MZE0gsBzk2RpFaAFpEtrETA91il1O
         uYP13RFvKw/hv0MWUKicbnc6YLBTxdUlPO+G2xbfQsJ8pqSwCgSOCme/AyJRaDWCQXw5
         SICbRaejo69pXFRW+ELa6XEFzfIqSsADera0w5npwoC40IlmJkoXELO2S/wnFL3MCo/F
         J31CzCZUyIEOGUaHKEnKgU1YHfEeYeKd8l7FIHmHddfKN1NoEbw+Mb464mVZ9BCognXl
         QN4AR13R3KAy/mBx7fgqH1BopXGtAKfcoabrclYsT29GD11R0A8l9qevC87kgZKvCpgY
         SwWw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797422289; x=1798027089;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=xXGMWBF04Lh/OFpiv2FxSA3aRIf7B3S/6zZlDwz6++w=;
        b=K8duX5ujmpYxH1FungahdhHsLLEWtTq+PxdOyQm7StEX7sdJqCmgU780fkdp6Z7KjF
         eIam+O53Jyx0d4Z16aYc0X9L90GRoz7xT0y1Cr9rn0AIDHE4wC6GR9z/2J2eE3gA/0NA
         SgBDpESVkxkIY4NQY0CZ1aBsqOSOiDuj6ot2d4DphNE7jUoEWDxR4b8wUUF0eFe6fLgG
         W4yjq5YcXGoHQE4TQbTsY5v/PsLXSqJ0jm7TzQkpkWpndxLUvrz12AkbG3TBrZQkm19T
         FzC5cK4raGnFmHgySF32LJ37NqO/QNdRZAiWoB30fiGTGECKRcTE1sJUToZYQsO5erOJ
         g4IQ==
X-Gm-Message-State: AB4q+uGIyIQt1YfI9Dz/4peyNIT/gD7th4xmqrroqjZoAwbDHQa57xUm
	Fzi2mFSyqSIkV59jqWZbpnDkxgOrhha5TuUvtCySOwbXSuKsKxVoItdpxyHJDGZwA6fQcBy2Gkk
	gTWa3hUbtUbWj79PsGuEmDsp9+gT1p9CQ8+jWZXfUwS6rdpDoCyZ6Dhyq7Z0KqFzaLCQoQJPyQg
	==
X-Gm-Gg: AZFdTZes+RDemoBtxYvxE1jHUcur7S3cUdC6FaFVO0HOgjcrqlTleCpk+ubj+JInFdG
	kut+QW8obnEtfIidxu4LqxRCJ7Uq5b/W9c4XiIyeVXZV+knIWDpAtoDdT/My4zBiT3nt1c//CTw
	I0GPdefPBBQrnR/g6Bm3PTlTAspytChOcTwzIJOnBEWGw9NdSC1ttzoKfS6ZJSvm4mW4N0Zgrpx
	KHwosIs7+N9BpfIPWQKQmkBYIUntiRytzbTdRk/ECRiuOfXbqsWojP9hYULKAyz5ofU2A6XAWHv
	XrcH0AFcD5M00TW2t4cWkCYJQUc5hyze5Rkb14ePuZmPpVCIFEVyeX2ofaYvI4kBGeBI/xD3iKG
	EP8Apn83gNSc7dxNQgTPGmq7k7XBcye//usfDg6sDabeGtGrF0QNLEAa+Ck6+nJx0mTzjEQZV41
	iSC5nKIHK6TF8dN0z8BKGTPwv7auCJv8F40SBTqjn4zp9qukNUNuT8brX4JWphkCxyyVo3mnVz
X-Received: by 2002:a05:622a:1a8d:b0:55d:3508:e7e1 with SMTP id d75a77b69052e-5603d959f25mr49501641cf.0.1797422288802;
        Wed, 16 Dec 2026 03:58:08 -0800 (PST)
X-Received: by 2002:a05:622a:1a8d:b0:55d:3508:e7e1 with SMTP id d75a77b69052e-5603d959f25mr49501411cf.0.1797422288246;
        Wed, 16 Dec 2026 03:58:08 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c54040cbb2sm1150222e87.60.2026.12.16.03.58.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 03:58:07 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Wed, 16 Dec 2026 13:58:01 +0200
Subject: [PATCH 1/2] ASoC: codecs: wsa881x: keep SPKR_DRV_GAIN in the
 register cache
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
Message-Id: <20261216-wsa881x-pa-gain-v1-1-4508f1e8322b@oss.qualcomm.com>
References: <20261216-wsa881x-pa-gain-v1-0-4508f1e8322b@oss.qualcomm.com>
In-Reply-To: <20261216-wsa881x-pa-gain-v1-0-4508f1e8322b@oss.qualcomm.com>
To: Srinivas Kandagatla <srini@kernel.org>,
        Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>,
        Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>,
        Pierre-Louis Bossart <pierre-louis.bossart@linux.dev>
Cc: linux-sound@vger.kernel.org, linux-arm-msm@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=2284;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=S5/xBbZof7TnsQAa1esQtC9HwzN8zytpYgm9pEMvnA0=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrInzLwQsd3tHex0EH7G1ef4hY83QJfWb44w52s
 Qk8JPDQpI2JATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayJ8ywAKCRCLPIo+Aiko
 1VZBCACXPcirQVPqwpgxZwhtyTEAKfXfIbutMuXBtpuOFXfScUqaS1pqWugyJEUV7OxUPpdA/fv
 6FH8Em+1Is2OOk7y4vunxEcByh/F0Bc9xsLKsQ7LnJj8YpyaohMseO60eKZcg6hh1WOuK5eY8tS
 p4NSuJsK7+Dzc5d2wEGk0xhXLCDDu+3CTvAuK9M0gMGGsoxMOEjklOKRS9R2zNGEDN1HQ+10Axf
 hFYlNoWfpljjuWQYioQi1QWUZWo9U1D8SKq54Ezu22TpD3v3WebPRx5IhLDVt/CRlkDUv9bI7l7
 P9dLbx9Kg1yBj5aTG7imRr8f4jAuyGreswINZCiqsipYtef4
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA0NyBTYWx0ZWRfX8+6uhR6EtNLa
 tpYO5zk0RSfZnvT/ynJIPedHezw8ftmcmY5frJE9b5PVrEMClJQJ30TTS13qIMbVdCpIeFVs7cl
 smxdKyJjdSSaHhQNweQoPRJwdaH4wk0=
X-Proofpoint-GUID: aZXDUXxaE03UdORe5tblLJxLFV4orsHL
X-Proofpoint-ORIG-GUID: aZXDUXxaE03UdORe5tblLJxLFV4orsHL
X-Authority-Analysis: v=2.4 cv=PddqFShd c=1 sm=1 tr=0 ts=6b227cd2 cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22 a=EUspDBNiAAAA:8
 a=r7ilvAtBpXjVeeRAtLQA:9 a=QEXdDO2ut3YA:10 a=IoWCM6iH3mJn3m4BftBB:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA0NyBTYWx0ZWRfXzwyr8o/l6s8K
 q07JChemIBDvgNDICMvh+RHwktT4VjV2WBN0y3drGt7ivvWNdCMsQy+OeKy0aSBadNKv1pbeG6V
 dYmmESkOj240Kv4qAo+daz79qumXmodYZSypQ5fN6rHCSViCY/hMXIgHtn3F4iOajFGJCSYKwBx
 dQf2c1sWEpUcBCarpW41+zQmQbefurTqBo6uERKqqGrVXsILH1k/ddLubquXpW6lkU6BtGUnbR4
 uzX/gjDtTDbeT+3Yov2vENnkgRj7lT5zoDJWcXKpnccGAb2ht+/PbnCfsZrGFbeiI/DbCJXpPf1
 GEI/YlrlfFQLRW64E6sLJyJMCkepMy0aO1/NZrLnnwra2OZ0C6oper4cOeTkEo8XwfSUCJhw+ub
 jHAkrKAGyyswFYcpD315dyc/+guRwlHEchspSIeMQzftTxi9TvIlnq4uePEVrbEjj/Z4K2/zCmQ
 Bm7QYh/nUZcjiZaWQDw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 clxscore=1015 lowpriorityscore=0 bulkscore=0 suspectscore=0
 adultscore=0 spamscore=0 priorityscore=1501 impostorscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160047

Reading the "PA Volume" control while the amplifier is runtime suspended
fails with -EBUSY:

  wsa881x-codec sdw:1:0:0217:2110:00:3: ASoC error (-16): at soc_component_read_no_lock() on sdw:1:0:0217:2110:00:3 for register: [0x0000311b]

The control is backed by WSA881X_SPKR_DRV_GAIN, which is set by the rev 2.0
register patch. The patch bypasses the cache, so the register is cached
only after something has read it from the hardware, and once the
amplifier suspends the regmap is cache-only.

Write the value with a regular write on the first attach instead, so
that it is cached. The register has no default, so regcache_sync()
restores whatever value the cache then holds. Do it only on the first
attach, as the amplifier attaches again on each resume and the write
would replace the volume set by the user.

Fixes: 8dd552458361 ("ASoC: codecs: wsa881x: add runtime pm support")
Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 sound/soc/codecs/wsa881x.c | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/sound/soc/codecs/wsa881x.c b/sound/soc/codecs/wsa881x.c
index d2599b142199..d88adf2d0c6f 100644
--- a/sound/soc/codecs/wsa881x.c
+++ b/sound/soc/codecs/wsa881x.c
@@ -356,7 +356,6 @@ static const struct reg_sequence wsa881x_rev_2_0[] = {
 	{ WSA881X_OTP_REG_31, 0x01, 0x00 },
 	{ WSA881X_TEMP_ADC_CTRL, 0x03, 0x00 },
 	{ WSA881X_ADC_SEL_IBIAS, 0x45, 0x00 },
-	{ WSA881X_SPKR_DRV_GAIN, 0xC1, 0x00 },
 	{ WSA881X_SPKR_DAC_CTL, 0x42, 0x00 },
 	{ WSA881X_SPKR_BBM_CTL, 0x02, 0x00 },
 	{ WSA881X_SPKR_MISC_CTL1, 0x40, 0x00 },
@@ -673,6 +672,7 @@ struct wsa881x_priv {
 	struct gpio_desc *sd_n;
 	int active_ports;
 	bool hw_init;
+	bool drv_gain_init;
 	bool port_prepared[WSA881X_MAX_SWR_PORTS];
 	bool port_enable[WSA881X_MAX_SWR_PORTS];
 };
@@ -688,6 +688,11 @@ static void wsa881x_init(struct wsa881x_priv *wsa881x)
 	regmap_register_patch(wsa881x->regmap, wsa881x_rev_2_0,
 			      ARRAY_SIZE(wsa881x_rev_2_0));
 
+	if (!wsa881x->drv_gain_init) {
+		regmap_write(rm, WSA881X_SPKR_DRV_GAIN, 0xC1);
+		wsa881x->drv_gain_init = true;
+	}
+
 	/* Enable software reset output from soundwire slave */
 	regmap_update_bits(rm, WSA881X_SWR_RESET_EN, 0x07, 0x07);
 

-- 
2.47.3


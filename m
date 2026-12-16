Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797408230;
	b=YQP45jiiYp1MC0J8KPj5/NL0INW3wrIQCtFsgViXHnkav54C+dHk+AvKAJwnqAMFvmwE
	 +VTG2p+2Rkur+lQtEIFQiw+lr3HyitmoyKoEJM84Lgvp0qokJV4t/OEIALE4RWxGjFaWM
	 WHcPXCkNioZMbZThHH5kt+N15DKIr4wxb4wDT6uIDtiknaQVDPIEVgUjQ+uuFMZZ3bvos
	 dj/WHBak8HuPTLqqVFt9UwkGlBnvDsc2gkH5MJJGuvMkokjsGQk9Ui4LCs35PE2w5AnG4
	 UWPgkN0vfz5+O6UIQR4CVPuq2uraH5icJCMmne9Bx/m6r/exxkK5ao7BVTbv+Q/nomQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797408230;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=UnvI5gRP6W5+mOM3togEdPtEBHaybySo2wCE5nU7Xco=;
	b=DT380PAAlNlp/zh9E99q12uUtDODrX62AYLIkHezA+lrgcSTFIb2V2dSD6kbdO+6pOtY
	 sUxp+pCIMCIMDC9qcBsyKmDpLuCNIm9KPm74NqPJCj4AysczxIvNlEOT4Umzgz2JNljSo
	 SpV0Mq3MtlU1B/qCK6jZpfkiSwhqnqwLVpU+WC/DUCfsM4DyBTGMxTKycCavt9vjc1gyc
	 GlIFBLKFM3KfOmjrbDsdEBS6emYY5MlQohYCOIEHv5y2ErR4ZinUYGxzddlzkn8ybs+zF
	 JOBDlDrfr3U2StzYfnQCG170SiO3RVdLtvg1nyFHaIFG1SjhpD/SVJqQbbP5g/9xa5Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=FZnoenB0;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=aya6uq9L;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9BBCA606A689
	for <linux-sound@vger.kernel.org>; Wed, 16 Dec 2026 08:03:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9BBCA606A689
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=FZnoenB0;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=aya6uq9L
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BG7cc4l088294
	for <linux-sound@vger.kernel.org>; Wed, 16 Dec 2026 08:03:48 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=UnvI5gRP6W5
	+mOM3togEdPtEBHaybySo2wCE5nU7Xco=; b=FZnoenB0SCTdDiQDNoSBQN1PA75
	OCDku3qCEjNvo6JF8L3YL4Cf+zF3RSOZePIomCUqR1lHmwtaegh/wwTvUS8DM7E4
	hov2THMhvRqxjwTfKQ4KhOmEqnCN6wYWejCtkTFgCW4AIm3blRLgI7Eg0SfxZ3aK
	ELxX3kEfbT9qlIIWxHkNaAVILtnLntRuJeXkGX/3SLdhheFrm3D2oCFpW5Gihybb
	s/X/oW+kmtB0YLKjCvEyZkARBvpT0riXJli1A2xZh5pdP1NpkpAljvECP/2dUhwQ
	JTj1Xh2xdWbV4cCClr8wOfZHtlzFJyWjN31pxmLjI6EU1dUB9J7axJJ/3Cw==
Received: from mail-vs1-f71.google.com (mail-vs1-f71.google.com [209.85.217.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkbqvjjf1-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-sound@vger.kernel.org>; Wed, 16 Dec 2026 08:03:48 +0000 (GMT)
Received: by mail-vs1-f71.google.com with SMTP id ada2fe7eead31-7db0d4cd685so1196438137.0
        for <linux-sound@vger.kernel.org>; Wed, 16 Dec 2026 00:03:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797408228; x=1798013028; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=UnvI5gRP6W5+mOM3togEdPtEBHaybySo2wCE5nU7Xco=;
        b=aya6uq9L9KXyApheskC/0A02rp3BFh7jQ6wIs0RIPFM5tBdg6TwuW7n2yMG8sxS0az
         +FSHh6ojyVx8ghNuT8+r+VKUcgnUGkCBilY1yaZNAHZmbm+Mm7bgQ+IuvH+nsggCJNhY
         e0Ib/tg045Y10cp6ZAVgdKeNHg/L7kkvmdITny8UNxKm3j0DGo1pmvrlBJxnC7iv6ler
         SYRX+QDXHqbVEMT5TGRW7qkgGrp2HdHfMEhLI/aE4W9WaBSHT/9WXRndksnYxRut1Qng
         FEg4iO/wQ76EBmYEFyNzgJ1sdcd45dSUL6zzijO+sJAGYgywi1eQOMfAqzbjAWEBVVdO
         VHqA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797408228; x=1798013028;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=UnvI5gRP6W5+mOM3togEdPtEBHaybySo2wCE5nU7Xco=;
        b=F42G5GcG4yp/c2MiK5K2Xxcdc8qpJSjKrKYPE6Cd28Fu4J6dnWRlFhZD0etZ0f1wEe
         9K77D/wmbV75unicdOQ+6yxmpvh7mPmCn2Oj/RNpXCDzAmSRFKGFvXl3LUa4vBU3pxsg
         Mg4YqVicjlaNTmcZ5TLtIydRWQM43cQzxfOwKNuaf/Nxs1XMWTsnW/9HRFuepVqZsQ0o
         nBEmkL/DX9QY2iLr+P6Axf4Fme5lW8xZy5/px8svEFyfNEFPrHr6IEfOwIxpbgDId8dK
         RhScxrDGxqMWHXLTY5HE3sagI+SPhdVcegRfi/DwQWqIy1VQ8Toe//xENzCfJzV/uLuW
         oFzQ==
X-Forwarded-Encrypted: i=1; AL+hErE2q/1gpcKiRQWDal88YSVQnAbxNGxRYtu6Hmq6DNNg+awPZyUbQCcjo2XE4MYZiSO2+KlmryCVhUjQdg==@vger.kernel.org
X-Gm-Message-State: AB4q+uEdF6NOyx1jjOpZNaftykizLfJ8nrbvj4/AfEnEQcone32zGmmY
	8YM2ajqrGXxmAc3LGT1PSNWAk2oU5DAJtPhv8dEn9sA+w85Z1wN7FUwTxFpiYxxViKxcPgYnio8
	ZiNggsqI6PWXphgMRmnXU/p8GD5V1PHDusAILBzylPc87vY1uqYbk1C9B5au+IDKUWQ==
X-Gm-Gg: AZFdTZcIKn2n1PRn7RBHrHCVhBhL/sNcpLt7NZ8i5Lyo4dxopufKxPyi7h44bvMpSQs
	eVSqglKeuebStmlziPfrP982yBvY4fdS3eNVTL/9gGjBpt1wDCzAxaJXgCVQpsiIFoncmvGCg2t
	RKfOzONCEHs4IoHa+iYqpynz7UWpEga1YsbPaeYl4RshamAeZ1i3rybZEFWdIX1dAGVYTYnu2u8
	lMBneH0rpDYa8s6BfDQ09mparYepjRt7NdZlvgHlaHEtUly/oYIUd63Sn2CRpkeYmCEgmfe9VSR
	OKLuMS37SDCOLxZRyJduJvTuhQyEF69rWy3Cm+Mt1A6ucebpYo980mvJ1gDbU2v5hwbE3f6exOh
	vEgNt0NWCLScXxwc8+aN08dRyV+YbBVmGys+HSMZoD67Lv5kue3KR9rvBqz0lspWx66eYfHzVis
	s=
X-Received: by 2002:a05:6102:580a:b0:7d0:57e3:d480 with SMTP id ada2fe7eead31-7dbd019e9fcmr1050077137.11.1797408228159;
        Wed, 16 Dec 2026 00:03:48 -0800 (PST)
X-Received: by 2002:a05:6102:580a:b0:7d0:57e3:d480 with SMTP id ada2fe7eead31-7dbd019e9fcmr1050055137.11.1797408227749;
        Wed, 16 Dec 2026 00:03:47 -0800 (PST)
Received: from debian ([5.133.47.210])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5c3283e2sm4012574f8f.40.2026.12.16.00.03.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 00:03:47 -0800 (PST)
From: Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>
To: Mark Brown <broonie@kernel.org>
Cc: Liam Girdwood <lgirdwood@gmail.com>, Jaroslav Kysela <perex@perex.cz>,
        Takashi Iwai <tiwai@suse.com>,
        Kuninori Morimoto <kuninori.morimoto.gx@renesas.com>,
        Pierre-Louis Bossart <pierre-louis.bossart@linux.dev>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Jonathan Corbet <corbet@lwn.net>,
        Randy Dunlap <rdunlap@infradead.org>,
        Shuah Khan <skhan@linuxfoundation.org>, William <william@mantly.vip>,
        linux-sound@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org, alsa-devel@alsa-project.org,
        linux-doc@vger.kernel.org, linux-kernel@vger.kernel.org,
        Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>
Subject: [PATCH v6 03/25] ASoC: soc-dai: export snd_soc_dai_stream_valid
Date: Wed, 16 Dec 2026 08:03:01 +0000
Message-ID: <20261216080323.19893-4-srinivas.kandagatla@oss.qualcomm.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261216080323.19893-1-srinivas.kandagatla@oss.qualcomm.com>
References: <20261216080323.19893-1-srinivas.kandagatla@oss.qualcomm.com>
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
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDAzMSBTYWx0ZWRfXxhAnKWgptHSK
 8TPSPz7liZXZCQCzDlCcwtzqfCZPZrdGQckCCbEnKqppul73WmS87xab2aVQDOY2R1YbSrm+KLh
 z7ShMcBF/kOQjRWQmP1is087yrJ1pak=
X-Authority-Analysis: v=2.4 cv=bb3+w+PB c=1 sm=1 tr=0 ts=6b2245e4 cx=c_pps
 a=P2rfLEam3zuxRRdjJWA2cw==:117 a=ZsC4DHZuhs/kKio7QBcDoQ==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22 a=EUspDBNiAAAA:8
 a=cE0UM4t--Vybx2cbpv4A:9 a=ODZdjJIeia2B_SHc_B0f:22
X-Proofpoint-ORIG-GUID: pQ0isEcoeUdqZBkY16JmEWDY2ARAu2Ex
X-Proofpoint-GUID: pQ0isEcoeUdqZBkY16JmEWDY2ARAu2Ex
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDAzMSBTYWx0ZWRfXz/dpkrP7DSIR
 XrAbAWf1l2/JeLRJJFHAUKRHCni7/ayTtmEmml0cBoCwMhQV2w+7VMiH7IgRvLBORUhC0q+D35v
 RGH5FkimV2Rg45ftaYY6FGGIdVJsXfNJP9kvcYKObG91wDAlP48rM69I5pLARkeGoCmW4/8sIbk
 J657LbmBxLASbyHLNzc3NT1bMeBFAcMMDTxyoh8l1WIO2Six4fVMnHBV7l73z9HbVRGjouiQm63
 pz3zxUyRbzTSgfJ5yITRdNegX7O/Iaavcu+Qfsbf0WMfnbU73acj4ObiYi42VG7OdOPL/NbBRpD
 KySTohWqMpKxu9iqw4GUJ8zSXS17v6NT/dNtU5q5cyWTZfuf37AGV0z4wEFttybdzMIksERmaq5
 omWAa7+IU5ivgHEUgbAIC5e8Dx06MXHFYDWpzDdWNTc4g9nSrp9+AtMXkWLOS5zpOyNf440/gsJ
 CDyp/PI7YFW1/z2RinA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 spamscore=0 clxscore=1015 phishscore=0 bulkscore=0
 priorityscore=1501 adultscore=0 malwarescore=0 lowpriorityscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612160031

Modular users outside soc-core need this helper to filter DAIs by
direction (e.g. the qcom SoundWire machine driver, which iterates
codec DAIs on a multi_direction_codecs BE link to handle each
direction's stream runtime). Export it.

Signed-off-by: Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>
---
 sound/soc/soc-dai.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/sound/soc/soc-dai.c b/sound/soc/soc-dai.c
index 6db677df91b6..9c61efbf1840 100644
--- a/sound/soc/soc-dai.c
+++ b/sound/soc/soc-dai.c
@@ -706,6 +706,7 @@ bool snd_soc_dai_stream_valid(const struct snd_soc_dai *dai, int dir)
 	/* If the codec specifies any channels at all, it supports the stream */
 	return stream->channels_min;
 }
+EXPORT_SYMBOL_GPL(snd_soc_dai_stream_valid);
 
 void snd_soc_dai_active_update(struct snd_soc_dai *dai, int stream, int action)
 {
-- 
2.53.0


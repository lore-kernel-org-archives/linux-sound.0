Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796129325;
	b=yURPUlZHoQCTYR4fgmYfTjj+FJMcB+aa3Rs8WME81j1A9LPF2TCXaJD8/9ApPtMIImNY
	 Kwc1bs7EetAAT72z6SiKY6EVUdn7g3YkuY4xqR67CCYWEviLub5qCYj2bRgTewRH/zliP
	 LFw9Wx85dMT708h4yV5GK4eIvfTmY9qoA3HWl+b5PUDUojJ7O9yCRr4zA87d7UKptV93L
	 /3TlZpSiIjGUTRSoykv400NJ9M5vdlvHnsoE2GyxOM+BIkyTg4tbWnh46ANj3S/v7tCmc
	 By/Osv+bD5U8DT4/+IfHUJvtXzpJ6cnI7xuoBD3GVu7MhQjNZRks0liyu/APfqnp6mQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796129325;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=+d8c0i3hNU5mKTZP7Y//KNrPmV7Pw5Q18mW2WOEBugY=;
	b=vy7GXEKo9k56d/kk80wO/BLOjqIdE9iZtTx7oHsd7GecEnx6lFVgKjkHt/IAe7E8+IdW
	 fPxRnN/m7kl35c3sBrj10nQTGhnPTWXQSt074UBsjmy0TcvsutERDHAuIuY4dkUWG0tGH
	 J2sHX53+5kq6vinNNjGGrr7Ih0USe19HU2qS2+YkEGLiW3pbE9vw8AGYQRUTwjgV9dxo1
	 dt+RsESBfS/89NjcZj1+3TigTo0MqnSRJWYm8Pv7y0ULtYx1o81hWcUgoqg5a0vEQiZjA
	 Ov5g97K3nIr0+VGATp30zI7oAmC1f8m/QMaz5ymlt71BDfFupprF0yfMztcBio58AbA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=iwZ09V6l;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=PgZ8fpQk;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C4AC260A2633
	for <linux-sound@vger.kernel.org>; Tue,  1 Dec 2026 12:48:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C4AC260A2633
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=iwZ09V6l;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=PgZ8fpQk
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B1AQbE31379159
	for <linux-sound@vger.kernel.org>; Tue, 1 Dec 2026 12:48:43 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=+d8c0i3hNU5
	mKTZP7Y//KNrPmV7Pw5Q18mW2WOEBugY=; b=iwZ09V6lj5wuiOOIQ54sygbANgi
	Ez3l6dW3jJboCbQtdzOEulKTHImxQuS1XwqAA0vhWMAtJS6X3xP8Q4ooiwA0kfI+
	4M6dbVtueBecd6GQd34C4rtiGvS98DkD2i/dl6uR/XBY6xz3GWLh0EUDdf+QyHxf
	wt1PQYjqAAoDZX4LY7T2p176sJKhdJtaguKrObLSkkDVOyDnWUDuA1/JwTIsRCpU
	HKEdCwGNEhOeQw+7jFmCwmkmbKEBbYGq9AipbNGq24sp6hsnydtqvX/Mlk5SmXhs
	6VMcSntbecwww+TKcmuna3gM/1xKylG5wFA4rLo8H6PL6mC0Dsp3goj5Jzw==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com [209.85.222.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9gnbkbq0-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-sound@vger.kernel.org>; Tue, 01 Dec 2026 12:48:43 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-93f5844cb60so1899801685a.0
        for <linux-sound@vger.kernel.org>; Tue, 01 Dec 2026 04:48:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796129322; x=1796734122; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+d8c0i3hNU5mKTZP7Y//KNrPmV7Pw5Q18mW2WOEBugY=;
        b=PgZ8fpQkpcXAtbuRwKxE0R0GVvELDMmHmyGGwjeoxWvNiO1JSBJT6LRWSJDyLgeHev
         SW0sGAIEDjP4zmbZ3BFg35+zPTl0fo4FlMfTfMwbp1UcTxk4m7B4Jwr5XwyWppow8CRS
         Bd3wYhgutJ57Im+RvnkZu0qerF+WyLwgriet8lpjS3DmwuIA7l+D5WaPYRZC8OjHio3O
         XlhI2HifhnxySvZSphooqtn+AlzPek1AWKN+USvuhdlMlWaYkhel1ELiyt7USrrNYqZv
         ErV4x5cgEELyGcaXQbR3pZulPBJyzhQBfl0m6A1c12TVFXWnU08zLXkzeRlS547V9eHd
         ZSYg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796129322; x=1796734122;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=+d8c0i3hNU5mKTZP7Y//KNrPmV7Pw5Q18mW2WOEBugY=;
        b=nAmxEdSOVDnIJcz+bXT0dYkKakqzeNWh52DfBrJx89KGjMajLiu5jF98z9YPsHguH0
         W8of0vaeL5j8dNjBQZsND3lsawpacJMgsj25ZpDXXRh2ZQ+2iHu73iU/yj+FjpCARSC+
         L6A2kqWCpWD0wK4i1GAerdOqHKnDYMShiFa5312woa982uMrQ6/J9z2D5cZDsLPjtKNJ
         e5zWeAo6MHXIulD2pT48uy0UfpbTgOnUfC+5y0cADjrCaLgbBhYIz3d/b4JYzYsfroOM
         l1XnlUI0IUGePJiExEZ5GLQzfQZ9yOn3kK0y7UKeigyGIZfYnoJ1KdB7M+2nT4wpLvUd
         0RMA==
X-Forwarded-Encrypted: i=1; AL+hErHojmxRJ5RkPH+5kt3LahlGpIb5wS5bkrXgBnpJzqQbOUVTOn1dgemsKrIny4xl4sVJxUQcWZM49/O8Ww==@vger.kernel.org
X-Gm-Message-State: APuU4Z95UsKLO44e7jP+5+7GEdIS932OPWI0AOHT1nsahvMjSQxjczL0
	oMD9nFf3RnJecTl2t7WwW/nJMZRuRpMvnc/eP0Ueu0W8wzlCrTTZvJtaw/WFcogOQ7kgCx4Rmi3
	V7t+3o99ZxAbfO/DU8WWybAuUR75MfPV9dYWz89Nm8KTCpr2mnbd9B5JBBQdE50hcDg==
X-Gm-Gg: AZFdTZc2RegC/cxPOJDVQJyXyyqHtAsQ/Msu/3vhgXp1b3RaCfvOwlqP2LxH+qPK05b
	nrUDdUZ6GPbuN9wjpnQytbgWwJBRxaIyoehV30nBH3PyCkcINDoYPWYcY2TjSe2oHEmWV58OPBh
	/qRxQ+Tnw8ssTOpNpDqIOaDN3OZf/Uf/EpZx5pPUA6D5k2cc6HGPuDqYDDR5CfphkHtVSfM8PN6
	lc2heNlmxH6z0QbVdEXMfSFQ1K0GE9QRqoPOnNjDsveGCPO7++7wAX2z36/h0Y5sYcHC6mp2o+z
	YcmNMg7nj2eP4Nmx02MHJsdVumrojWBq36O9LcrfXzHSAVM1V4vXfqAZ0yw1v5vcJBn9K/ilkVG
	ksHvmfr3PUOzNsVs4lqGIQ02HbvA/NOxUF9g5bJE16xBupP1DOFVNag4QDgJFeL92
X-Received: by 2002:a05:620a:2792:b0:93e:64ac:5dfd with SMTP id af79cd13be357-949b3402246mr6409563685a.3.1796129322142;
        Tue, 01 Dec 2026 04:48:42 -0800 (PST)
X-Received: by 2002:a05:620a:2792:b0:93e:64ac:5dfd with SMTP id af79cd13be357-949b3402246mr6409560485a.3.1796129321712;
        Tue, 01 Dec 2026 04:48:41 -0800 (PST)
Received: from debian ([5.133.47.210])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb853a9687sm1131892375e9.10.2026.12.01.04.48.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 04:48:40 -0800 (PST)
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
        Shuah Khan <skhan@linuxfoundation.org>, linux-sound@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        alsa-devel@alsa-project.org, linux-doc@vger.kernel.org,
        linux-kernel@vger.kernel.org,
        Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>,
        Abel Vesa <abel.vesa@oss.qualcomm.com>
Subject: [PATCH v4 24/24] arm64: dts: qcom: x1e78100-t14s: add WSA speaker protection VI feedback
Date: Tue,  1 Dec 2026 12:47:53 +0000
Message-ID: <20261201124753.196748-25-srinivas.kandagatla@oss.qualcomm.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261201124753.196748-1-srinivas.kandagatla@oss.qualcomm.com>
References: <20261201124753.196748-1-srinivas.kandagatla@oss.qualcomm.com>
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
X-Authority-Analysis: v=2.4 cv=Y9BtIReN c=1 sm=1 tr=0 ts=6b0ec22b cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=ZsC4DHZuhs/kKio7QBcDoQ==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22 a=EUspDBNiAAAA:8
 a=07M9w8tHMIt6-5hUJIIA:9 a=bTQJ7kPSJx9SKPbeHEYW:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDA1MCBTYWx0ZWRfX7CddNfmdI5Sq
 zYa+JSB+wmnhzWbhBMQzCaXw/eBW5jOqMZyemvurVFBfDJfyOq+IsRqyXF2s7xD2stxpAsLRrjG
 keMz3zu/M3bOFYVIWP9/ar5e2T6K5tA=
X-Proofpoint-GUID: KhfWiqmLTdOdGue-wUu76ZGYBWkQhbaf
X-Proofpoint-ORIG-GUID: KhfWiqmLTdOdGue-wUu76ZGYBWkQhbaf
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDA1MCBTYWx0ZWRfX2kEM8wlRov9Y
 KOsjWnW8y5Ns5kE9SGl8nihmktL9ufykAT5tz9umERxWtzg2XyudHUjoS1+xwdd1jA6j/kVRGqh
 B5BqM/iA0e26ghTgEe+4QlWNmSwQxtN6KeYa3Sxna+9tbKwHc3M6PazfGZaRraws0vPtSXtBWLj
 MOxwlp7yY9v23DENKPGHpvhk0u6R13vJifLoL5nmWFc+kw4B2B4HyRyeSfHbyBJkfg1KMyPwziv
 hSqs0z1hBpyq7k5aJJuVbsk+lzOy06TK20nfPxwxxzOVnCeweTxHdb9190yvzNfE19XyY5h0wZ1
 exUMKnW6MCsL7E5C8xD6VE2loppUUaZNRRweyJYqaD2VGPrwKk0owXyYTN3pbo1iQEUFLEJz8ON
 xT9/6UMhpEnBhCzn1aWurKgZZjnyWj1AHcQsjtNw5bdKG5E4pupS/M78zYGwY8OfsqXcDI50GYk
 AziXlFRNI+fCL2t8XaA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_02,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 spamscore=0 phishscore=0 adultscore=0 malwarescore=0
 clxscore=1015 lowpriorityscore=0 priorityscore=1501 impostorscore=0
 bulkscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612010050

Add the V/I sense DAIs of the two WSA8845 speakers, the SoundWire VI
ports and the WSA macro VI capture DAI to the WSA Playback link, for
speaker protection. The speakers now expose two DAIs, so give them a
'#sound-dai-cells' of 1 and address the playback DAI explicitly.

The VI sense master ports (10 and 11) are picked up from the VISENSE
slot of the per-speaker qcom,port-mapping, which differs from the
mahua-t14s Gen 7 layout (12/13).

Signed-off-by: Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>
Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
---
 .../qcom/x1e78100-lenovo-thinkpad-t14s.dtsi    | 18 +++++++++++++++---
 1 file changed, 15 insertions(+), 3 deletions(-)

diff --git a/arch/arm64/boot/dts/qcom/x1e78100-lenovo-thinkpad-t14s.dtsi b/arch/arm64/boot/dts/qcom/x1e78100-lenovo-thinkpad-t14s.dtsi
index 93c7e3a02041..c5fb20ef9f1c 100644
--- a/arch/arm64/boot/dts/qcom/x1e78100-lenovo-thinkpad-t14s.dtsi
+++ b/arch/arm64/boot/dts/qcom/x1e78100-lenovo-thinkpad-t14s.dtsi
@@ -477,8 +477,20 @@ cpu {
 				sound-dai = <&q6apmbedai WSA_CODEC_DMA_RX_0>;
 			};
 
+			/*
+			 * WSA SPKR playback-side codec DAIs plus the WSA
+			 * speaker-protection VI capture-side DAIs. One MM1
+			 * playback open brings up both chains via the
+			 * machine driver's multi_direction_codecs flag;
+			 * the SP<->SP_VI control link in the tplg handles
+			 * the DSP-side pairing.
+			 */
 			codec {
-				sound-dai = <&left_spkr>, <&right_spkr>, <&swr0 0>, <&lpass_wsamacro 0>;
+				sound-dai = <&left_spkr 0>, <&right_spkr 0>,
+					    <&swr0 0>, <&lpass_wsamacro 0>,
+					    <&left_spkr 1>, <&right_spkr 1>,
+					    <&swr0 10>, <&swr0 11>,
+					    <&lpass_wsamacro 2>;
 			};
 
 			platform {
@@ -1340,7 +1352,7 @@ left_spkr: speaker@0,0 {
 		compatible = "sdw20217020400";
 		reg = <0 0>;
 		reset-gpios = <&lpass_tlmm 12 GPIO_ACTIVE_LOW>;
-		#sound-dai-cells = <0>;
+		#sound-dai-cells = <1>;
 		sound-name-prefix = "SpkrLeft";
 		vdd-1p8-supply = <&vreg_l15b_1p8>;
 		vdd-io-supply = <&vreg_l12b_1p2>;
@@ -1352,7 +1364,7 @@ right_spkr: speaker@0,1 {
 		compatible = "sdw20217020400";
 		reg = <0 1>;
 		reset-gpios = <&lpass_tlmm 12 GPIO_ACTIVE_LOW>;
-		#sound-dai-cells = <0>;
+		#sound-dai-cells = <1>;
 		sound-name-prefix = "SpkrRight";
 		vdd-1p8-supply = <&vreg_l15b_1p8>;
 		vdd-io-supply = <&vreg_l12b_1p2>;
-- 
2.53.0


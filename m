Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796383918;
	b=OXzkHKWj7jbgO6B8QCRXRTUB2t13MotYWZdc7QzpbWUB3TNu8/ogGO44gN3MsBuD9Zah
	 NTbqwBa3ne2VpbDXyjfEfxgvP+5lT/ovA+da80jt1UqcrMlwMtngLKhBWWkSMTyOigy8Y
	 7iu9q2BAuP4937Ln9RQOuXphaXHBTQeM08RNthdPZl2o5eSUTj8wMaQCeuKq8owG/o+Um
	 usJamB1XISB1NOBPTJ1qdv4uMx23ZeSzpgKhmeGnxZZP4rd0BWIVE4mpTq2e30dj/RCqm
	 yjAJR+/jIb2m1/e/gGJMMCSa9i75D0Y4luwvNXPRC5293MsCRmLJleDV+YJiah4ZXBA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796383918;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=JE6OeoeYruhy5HlihlT7qeBVa0nBRbfX3nv/YicHrHk=;
	b=blPKsAivlwIxmpQ9bqvw9FZiHSdLEnaZPNJXSjcRZTt2thzFNBQDD4epvJBr04M1rnNq
	 8z/pWPzOnVfAb158huNngNR9AL+Y1+rhC31JKLZ/KAAA6wgXYMfw+lSE/q0gPOpRWwo3c
	 ZO5s0U+3GW9rI1zw/LZ3wKCaKZmAJhtZqKHvoKvrLlB0Ys4EH1fXOm9fwNRDjYme6yIsW
	 49SBXpE6ivddQxQKDerRyhqw8rQ3YPQJEyQiEtjzcsWlqxdwNBkgDsDY01Ech+9VbzB2m
	 eVh6QZuXY2I5/O0Y6ZH5jhpnnqrN4hxoHqGhySVWzlf7FLIfKu1pp15qUMhuFwsFUPQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=WyKVjhwz;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=f5Twj9ZI;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B931360A3811
	for <linux-sound@vger.kernel.org>; Fri,  4 Dec 2026 11:31:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B931360A3811
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=WyKVjhwz;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=f5Twj9ZI
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B4BJ2E2242563
	for <linux-sound@vger.kernel.org>; Fri, 4 Dec 2026 11:31:56 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=JE6OeoeYruh
	y5HlihlT7qeBVa0nBRbfX3nv/YicHrHk=; b=WyKVjhwzgI3Br1llHfpbXOvv3As
	OYgwmjs3n73bKy9DTd/YQPj9RA9SZA4ekzVkNcGMdEubK9VLePbNi2ajUyyWGOUr
	DE8F8wWO6EXLXa5SXckHVuVewIvhP6rDs2wCVgqHLSq0rIW0IZisgEDoqLpjrmK5
	EOMre/wqx9C0Vrja74qNv//Gg1wm0iTyUAEpdemq7RlFEBO/X1xziAwVjdeTIKmP
	h2JiKRSyXZfCz91qh0HX7XDEt1Tzx99aZeGjB8phOaYcbJbgs/yclk1rjm/9UBYU
	XRDIPvQedEu7NEEraaDIq9Zxit71Be18gR3LLTDiLnDhPuuhYRPQOkyojxw==
Received: from mail-ua1-f72.google.com (mail-ua1-f72.google.com [209.85.222.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jbq7w94bf-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-sound@vger.kernel.org>; Fri, 04 Dec 2026 11:31:56 +0000 (GMT)
Received: by mail-ua1-f72.google.com with SMTP id a1e0cc1a2514c-9907539aff7so559668241.2
        for <linux-sound@vger.kernel.org>; Fri, 04 Dec 2026 03:31:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796383916; x=1796988716; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=JE6OeoeYruhy5HlihlT7qeBVa0nBRbfX3nv/YicHrHk=;
        b=f5Twj9ZI5fZgLul3BaHntghAlSJuQuGruPljZL5yebjUG5qFri9IYgtsL8TfMV1xSZ
         nSutsB+DdJs4ND0LkRiKM04QhFiszjOLb+8T6GfZQythOJghTT7njDyvW4RlkdMq+BFO
         WNx+HQrxqqhgnQzwevL1NjeV7Jo66Zg79BTB0DKmvPdpJwEOF7EhSLUjE3aVM66sHBIu
         cIC6pHiOpQeJ3QJqonsvUHxe9LxPlQGzTkfM0DusEQBUQqz2JllROkTS8XNDfzcqePM9
         r1onbascn0eUu03tgpYUs96ZIIzAIkAqN5vAf/vcrwytNdJ+luZEyhKTmHYu/hzW410y
         nDBQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796383916; x=1796988716;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=JE6OeoeYruhy5HlihlT7qeBVa0nBRbfX3nv/YicHrHk=;
        b=lxmPh/p65QyxUcFenm74I0CBpHJE0ViefDl3NDky/4AnBe8RPrGpYqHJjSVdwn0b81
         zy0zJqs8znZuD2gafQLT+Q+1BIeS86UCbzlHq1RP80kyqD5svboFElzgdtB22JCLfRPB
         wsaC9tVkSgn/YH//qt17xcghvKJhSfLNx0Fe0C7sbI8/Q8AsQeOBqQWVP/TJNuBJltsW
         Kj5HO4OymaM02J0dEVqzsBF0gFztxoxpzhjuAzAYC2PrbXrKrx28oJGliY29TqPw7Uor
         TfA+DSdwC0WbNUzsS58YLhOGoHMue1L2pIUy/URd9CtTFwWWyKRXWs0JDSCDjqZqMBSn
         9gXw==
X-Forwarded-Encrypted: i=1; AL+hErG3yVmtbytPy4CTX38FlD4n2zDpjtMmDhb08K2LtN0Esa+azWryqnSti6FhHpZLq6qeGD+EzNoOliykeA==@vger.kernel.org
X-Gm-Message-State: APuU4Z8qlBRdjWYeALTvuOC+UhMTdiXZnf6JjBkoL/BRi8cyApuqZA/+
	Qgfnu1qm86Tr6jpP2Pf12t7PAzG2xWE52Ek9U32nHvqp3X8rqJtDzQu9X9fmtEYuBoo7iAtmXli
	vCoCg11/u3IX5GvJUVtWuL2ZjulCHm/I6U94Ww/GuUuisTKHh2f9Ow1PJg3FnYUKkww==
X-Gm-Gg: AZFdTZfuLQ4EX2NjQ65YNEHh86YBvXu3FVogMw87QPw+kS1I1RjzrlXAH3nlWBK9p/u
	YFpSyTm849yBUQ6US0supNU9s5IOY+pcRbxEuVcNNpwZFWXVVRQAFCupPF/rd0qH7cg8FTcKHGK
	2F8GObYEL/rA66s9+XfheOe96ua+i+CqV7UECVTMraQQ74NTOqzn8YEi4/k1LDe6ZlZM/mNvxuP
	AJz/Zxd5xaHyWIO02XsSN8I0QeUtF7bknAQssJIe2Y2t1GN//hL1AORHUfyUomZjVP2MQqErVUG
	IT0b0EPiyU4fYi+79gRIiroSPF9MJDeEvxV/SZ8RsDcrB8FXK/m5qanHafx/MHQYw5lMbqzdzzt
	JrBnEgvLxfmrnZzObdK1FSKAhfNVk4BZus1w4uDr0dKP3lkF63YLtqrVqTKFD65w0
X-Received: by 2002:a05:6102:3f13:b0:7d9:19e4:3878 with SMTP id ada2fe7eead31-7daec7e29cemr1190663137.20.1796383915988;
        Fri, 04 Dec 2026 03:31:55 -0800 (PST)
X-Received: by 2002:a05:6102:3f13:b0:7d9:19e4:3878 with SMTP id ada2fe7eead31-7daec7e29cemr1190628137.20.1796383915552;
        Fri, 04 Dec 2026 03:31:55 -0800 (PST)
Received: from debian ([5.133.47.210])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d1737db151sm4562774f8f.34.2026.12.04.03.31.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 03:31:54 -0800 (PST)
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
        linux-kernel@vger.kernel.org, Ravi Hothi <ravi.hothi@oss.qualcomm.com>,
        Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>,
        Abel Vesa <abel.vesa@oss.qualcomm.com>
Subject: [PATCH v5 22/24] arm64: dts: qcom: glymur-crd: add WSA speaker protection VI feedback
Date: Fri,  4 Dec 2026 11:30:58 +0000
Message-ID: <20261204113101.1141644-23-srinivas.kandagatla@oss.qualcomm.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261204113101.1141644-1-srinivas.kandagatla@oss.qualcomm.com>
References: <20261204113101.1141644-1-srinivas.kandagatla@oss.qualcomm.com>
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
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA0MDA0NCBTYWx0ZWRfX9qsy/nOHq8sO
 +WEbZRzBE+R3eNdi+CzmmUfRFGfljb/FQKznWQejXzj8ujGe1FutafxSQsmqJa1Ec9nbBUeyBak
 JmejXlghpWOWjJ6uKXF0ywjibE1n9a0/z5aq+WodlBgUopPgzgHG/ysRWsY4JlySkUrLFZ/PKYN
 pDkOS7ZGc5CEgJ1pDoxI5bndwNgUY2SrVLbBNy/VeWlHPk4cbeOhE8ZSzUszqfch6aQxA96ZiK/
 a/QfZ2N0FMo1MDqDOSW8TosCLG5KBozMF1TmnKrLrFAZKxel24qh5Tdqffc5pSKjcf5FZoAz8Vu
 Vwam7ACAsEKDB89cR714DwaAuEwAo5xt55h2tcrQo4bJGlo6wtY1brucfEM3W81DXJwpGicnwE4
 IatVE25iFMCKPeB05wsElGkCyEgVlsb91Xg/jZooP9JVA94pIM5F8LBuJURdxDob78mtaJI5LrL
 tdrJ/tBHgZWw2aK0Qfg==
X-Authority-Analysis: v=2.4 cv=S55MU4sP c=1 sm=1 tr=0 ts=6b12a4ac cx=c_pps
 a=ULNsgckmlI/WJG3HAyAuOQ==:117 a=ZsC4DHZuhs/kKio7QBcDoQ==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22 a=EUspDBNiAAAA:8
 a=Iq1yyRatR_DTk_j4oukA:9 a=1WsBpfsz9X-RYQiigVTh:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA0MDA0NCBTYWx0ZWRfX7CM4S5P21n7f
 8OuWcbXkUKiut6qu8biJgFuivLk4TyIRxH+NqTQMDvUXaCHRGPrc/mIxZrx0sY4XALetnBoacSo
 R3K11ey3q5k9vXGGvfpI6AwsDV9Rs5g=
X-Proofpoint-GUID: qBYIc-hyB7GJyqtmKwMBppfUtIRDBYZ7
X-Proofpoint-ORIG-GUID: qBYIc-hyB7GJyqtmKwMBppfUtIRDBYZ7
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-04_02,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 phishscore=0 malwarescore=0 adultscore=0 priorityscore=1501
 impostorscore=0 bulkscore=0 lowpriorityscore=0 suspectscore=0 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612040044

From: Ravi Hothi <ravi.hothi@oss.qualcomm.com>

Add the V/I sense DAIs of the four WSA8845 speakers, the SoundWire VI
ports and the WSA macro VI capture DAIs to the WSA Playback link, for
speaker protection. The speakers now expose two DAIs, so give them a
'#sound-dai-cells' of 1 and address the playback DAI explicitly.

The playback-side WSA SPKR codec DAIs sit next to the speaker-
protection VI capture-side DAIs on both WSA (left) and WSA2 (right)
buses on the same WSA Playback link. One MM1 playback open brings up
both chains via the machine driver's multi_direction_codecs flag; the
SP<->SP_VI control link in the topology handles the DSP-side pairing.

Signed-off-by: Ravi Hothi <ravi.hothi@oss.qualcomm.com>
Signed-off-by: Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>
Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/glymur-crd.dtsi | 20 +++++++++++++-------
 1 file changed, 13 insertions(+), 7 deletions(-)

diff --git a/arch/arm64/boot/dts/qcom/glymur-crd.dtsi b/arch/arm64/boot/dts/qcom/glymur-crd.dtsi
index 58158b51fe29..93bee2a97e54 100644
--- a/arch/arm64/boot/dts/qcom/glymur-crd.dtsi
+++ b/arch/arm64/boot/dts/qcom/glymur-crd.dtsi
@@ -257,10 +257,16 @@ cpu {
 			};
 
 			codec {
-				sound-dai = <&left_woofer>, <&left_tweeter>,
+				sound-dai = <&left_woofer 0>, <&left_tweeter 0>,
 					    <&swr0 0>, <&lpass_wsamacro 0>,
-					    <&right_woofer>, <&right_tweeter>,
-					    <&swr3 0>, <&lpass_wsa2macro 0>;
+					    <&left_woofer 1>, <&left_tweeter 1>,
+					    <&swr0 12>, <&swr0 13>,
+					    <&lpass_wsamacro 2>,
+					    <&right_woofer 0>, <&right_tweeter 0>,
+					    <&swr3 0>, <&lpass_wsa2macro 0>,
+					    <&right_woofer 1>, <&right_tweeter 1>,
+					    <&swr3 12>, <&swr3 13>,
+					    <&lpass_wsa2macro 2>;
 			};
 
 			platform {
@@ -923,7 +929,7 @@ left_woofer: speaker@0,0 {
 		compatible = "sdw20217020400";
 		reg = <0 0>;
 		reset-gpios = <&lpass_tlmm 12 GPIO_ACTIVE_LOW>;
-		#sound-dai-cells = <0>;
+		#sound-dai-cells = <1>;
 		sound-name-prefix = "WooferLeft";
 		vdd-1p8-supply = <&vreg_l15b_e0_1p8>;
 		vdd-io-supply = <&vreg_l18b_e0_1p2>;
@@ -935,7 +941,7 @@ left_tweeter: speaker@0,1 {
 		compatible = "sdw20217020400";
 		reg = <0 1>;
 		reset-gpios = <&lpass_tlmm 12 GPIO_ACTIVE_LOW>;
-		#sound-dai-cells = <0>;
+		#sound-dai-cells = <1>;
 		sound-name-prefix = "TweeterLeft";
 		vdd-1p8-supply = <&vreg_l15b_e0_1p8>;
 		vdd-io-supply = <&vreg_l18b_e0_1p2>;
@@ -951,7 +957,7 @@ right_woofer: speaker@0,0 {
 		compatible = "sdw20217020400";
 		reg = <0 0>;
 		reset-gpios = <&lpass_tlmm 13 GPIO_ACTIVE_LOW>;
-		#sound-dai-cells = <0>;
+		#sound-dai-cells = <1>;
 		sound-name-prefix = "WooferRight";
 		vdd-1p8-supply = <&vreg_l15b_e0_1p8>;
 		vdd-io-supply = <&vreg_l18b_e0_1p2>;
@@ -963,7 +969,7 @@ right_tweeter: speaker@0,1 {
 		compatible = "sdw20217020400";
 		reg = <0 1>;
 		reset-gpios = <&lpass_tlmm 13 GPIO_ACTIVE_LOW>;
-		#sound-dai-cells = <0>;
+		#sound-dai-cells = <1>;
 		sound-name-prefix = "TweeterRight";
 		vdd-1p8-supply = <&vreg_l15b_e0_1p8>;
 		vdd-io-supply = <&vreg_l18b_e0_1p2>;
-- 
2.53.0


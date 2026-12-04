Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796383921;
	b=BUIR086esEwMQ5Jskl2+3ZIxV+RooaWEjF6ZHJHpfjKGrE6Aa23PUVh+G4e1qE/BLR9o
	 sbGOF0WGYbH3fqYHl6AlGDi9kmVQZ6YNqQKBAZN6XhyDliZY1tSbbgYvFVdBSMnpZkf86
	 BAEPSvf5Y4OKCQIIHuO3yX35diBzK2dPCHpvM4tPv61Gmoy9/beWfK/iboDDlaO6MwCq+
	 +eFF9gHD6u9tPBcIMPR216IUwfIef6pW73S+Kni/URyFbPP/HoWAC4dWUp5HHUfzOf746
	 NNmMNYbukUWaheLxHApdWeLaTpU8k6N7z9a7KbUbUoohxRTBeCEPlFKoGlwmgz6XF8A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796383921;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=JuorYAq5Cooe7BrDzYyJrmC2EQRE+HnNeQ2wsjZf3UM=;
	b=tB8Bk20DVZFDEJHq5zHC7S8Ggb4HK29TFhoCatxveU8s5aasHswZ/tiSvEmYvR2xwmev
	 VBgr97ZTtKpAqozxOYFeiKACXArPdK/RvI52Kyq6RsHmTwKJINGSHQEimV+ZgeI7M5sM/
	 WINAnCMgvk9yAelEerhfzAcckgUz91GnHunTuvdSJZ29flua96HK2r3Tde5nt18sRFhSe
	 /hOH161LwNuOJcicy3PdCedS7eJu4okxvAVxpjtw3O75280c6k1c+hludXtYDAsdbXxaa
	 yi96XCX1JlJicpyaKcsDPg2moNdEdwiU7a0bpXfqtugSKRJzXVi18J9hahixA+s739g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=jKvW9Fif;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=atmgi4Ke;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 821DA606BF3E
	for <linux-sound@vger.kernel.org>; Fri,  4 Dec 2026 11:32:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 821DA606BF3E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=jKvW9Fif;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=atmgi4Ke
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B4BINlM3557994
	for <linux-sound@vger.kernel.org>; Fri, 4 Dec 2026 11:31:59 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=JuorYAq5Coo
	e7BrDzYyJrmC2EQRE+HnNeQ2wsjZf3UM=; b=jKvW9Fif6L7wKG2WCeIz0KEiB+8
	CyMyfur+UNbmBGnqvjRhlozp9F7d1gVxn3UrRG9Tnk9ASilSFKO0k6e1jEqkc07H
	JH61xQp2h8VQSQEmbzjZPwo5M85tA/MoqGgBUrPu9MOvLVWeVlO5H5Go2rc1GNco
	mfjEVJjC85xw54lq3kQQo9NTIDnT4Qntw/GzPR3rkJtaWBHpysK5AFLMwdAcfwq7
	lEr6tkxK+leJ2ECV7Qa+7QFUNozNlnGkSzeRB6LRbd1f/4JBhrLSkTJ8LZsiZcqy
	vk/mK3/Zf1TBQnHr4f7IJ9FvB3dUjep5HyWRwkD67Cxbu3sIG4C4SvreEIA==
Received: from mail-ua1-f70.google.com (mail-ua1-f70.google.com [209.85.222.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jbq7s14eu-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-sound@vger.kernel.org>; Fri, 04 Dec 2026 11:31:59 +0000 (GMT)
Received: by mail-ua1-f70.google.com with SMTP id a1e0cc1a2514c-990835cec5aso560638241.0
        for <linux-sound@vger.kernel.org>; Fri, 04 Dec 2026 03:31:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796383919; x=1796988719; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=JuorYAq5Cooe7BrDzYyJrmC2EQRE+HnNeQ2wsjZf3UM=;
        b=atmgi4Ke2a0MZznunRIljgev2xbxrmKsUj5lmyinST+fWDIGWlQEBH/+4P1FRRhiVM
         p5BldeBRjKuIjPTXSoFTsaRgIq/fXkY/NneWpzyAzI0wZLPnRCJUCBAyLiUYV3JNlf8f
         4tUPGi1HFNAIyGXXcAssV8dr1l6HsUx5UnbICAzXqSWjmn9IAYmAuSWKtIJkPpg3QKZj
         Y+FW03D/FPYwnTbnpe+cVHC4f/jixugBfQUtZ1vUMASf1KqpC8g/mnIwYGFLnH8y0Cbb
         MIDjbkiIQa7S6FZSMhk9AYkimmDzW9nq81JLXl00v3PO3U3BXjcDDIhqU0ZOjSaV4acP
         BLmA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796383919; x=1796988719;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=JuorYAq5Cooe7BrDzYyJrmC2EQRE+HnNeQ2wsjZf3UM=;
        b=HPe7JWCz7CdC9PcQzx63XqGQ0lYfZxlgSZJBq99htGcDkjka0Fg/ug8vOsqPF++UHI
         0x6wAGLOhT1gv6F1FHEG14C3tS9+IXswinPPzq9ewH5506HlW3g5/8zcS7AHlE8vgu77
         Ie823qwNVNzYMCleHyoGtNJ3OhIRX3WITLG8Mebu3opCtyw7oucH/IPV6BBG+cWN/zYH
         1Rg5Oa3wqEpfyRr+i7CMPdHRRfrWrF1Jmu/oonFar+zy+xPUWeKF69R/niXbeb8kQV+I
         IzLMYtgrWSrhG5TcvFqwk2yqtchMm8piC4/U2o9cX/rsZjR626XERE/61v1MaNHf0w9F
         4ZLw==
X-Forwarded-Encrypted: i=1; AL+hErGbXZ7fhPDr1BwmqYdQzSvt9aL8aUcSFUX28u83g0aZzsM8uD7ZbwXztoeQxSZuOndU4+o5N07SSQ2AZw==@vger.kernel.org
X-Gm-Message-State: APuU4Z/J9We6z/GW5tvnSvR/UaVwLQqft0dB/sVZAq24jVPv6Ffv165U
	skDU+D1C2YXdfz1WZFx/DetdykmmwfU+kjCuQQUWnAZd6GR0uzAhsC4K/tCOgHV/eGY5VPeTzqe
	JN+ASl74TsTwWsY8LExXCdQ37pUKCxoi4IznI7AwWgvaoqIz18VrqdqyCFtBv7aQOfw==
X-Gm-Gg: AZFdTZcQ15dtCBAFA1rUob+RveuR1APop+6VJefdfrrvMBuV/2yQFyRqcZiHkTjvskM
	4HMLoXCKP1AnWWWSFMeVIMO4R0cA7kG9HgLT5GoCQvaebytIoxNZSSaHiKao0W9lKrPd4vxxiTt
	vQzcJvoEOCGHAWuQ4gMadiWgGxFTDf3iGZDMZiw/0ckEHtDcbLftVJnLOS5o58cPnry6g517WUk
	dHkvt9IwtVsaM12Eig3ehMnu/9J6Z/y9N0D0oeD5YdRFMndKzHfE7dTimWTaAoymvpJPXwlC2vs
	ynj+gq2/YUwZPZnaYNclWShp1AUgd6QoTNYiyDIQv547cFAR97pq0FX60Iu8stSu0U9uIyzoKDY
	SiE4cED/9i0BKIZbSp2/051RAZS5xasRoYBEqgS6zZfsMMMndVScHhjCB61ZhKr/Y
X-Received: by 2002:a67:e118:0:b0:7bf:8ec:4996 with SMTP id ada2fe7eead31-7dad6a16297mr2704312137.20.1796383918902;
        Fri, 04 Dec 2026 03:31:58 -0800 (PST)
X-Received: by 2002:a67:e118:0:b0:7bf:8ec:4996 with SMTP id ada2fe7eead31-7dad6a16297mr2704297137.20.1796383918460;
        Fri, 04 Dec 2026 03:31:58 -0800 (PST)
Received: from debian ([5.133.47.210])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d1737db151sm4562774f8f.34.2026.12.04.03.31.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 03:31:57 -0800 (PST)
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
Subject: [PATCH v5 24/24] arm64: dts: qcom: x1e78100-t14s: add WSA speaker protection VI feedback
Date: Fri,  4 Dec 2026 11:31:00 +0000
Message-ID: <20261204113101.1141644-25-srinivas.kandagatla@oss.qualcomm.com>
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
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA0MDA0NCBTYWx0ZWRfX8/CzL7DlXgE+
 htqhd4JhJ/9q0D/qD487I2Lt9cGRxCZMbRgIf7Eu/MJKGEPvNwFOAd0rL7SOLrKKjMWD4OQAeio
 NR+iBspMdR8KeXq/s8BlQsTZTgSLqXWpm+sl0dt3v2oXh1Kj61S/GO3O8b57zbWDsEkKFKyYmMF
 mYumXCgVZdkoSpsrkPuRBS+FttKeNeF3SkserAvBa4k7GdyHCtYgX4kKnHkq9ntPzJ89UExUOIW
 uoKwxOT1HcFeu2n9ZMGpwx2IlwUJkL+ZHh5//9MLA1A0/jk4Hhx9lFxuC6vEyBc6dif1Sn/1eqM
 RTTen0Sg1CIW4EWT9gEw2aWWS57cTASRwpq1pj+CQqDONq+0Y2QTXECAy10Oo6nXOyKqT3BnUwU
 nfvNPnDhKwKWIO94PzeURktk9NiIv/gE/tSShHo4wB/6tXs7xtUhxvPqYOAkafs/8OuzZqJsOCQ
 Cly1AePneG5TSmN7o5w==
X-Proofpoint-ORIG-GUID: UOQ_HMJWVDZVS1YAAyPwXaZ4fnCiKb9G
X-Proofpoint-GUID: UOQ_HMJWVDZVS1YAAyPwXaZ4fnCiKb9G
X-Authority-Analysis: v=2.4 cv=AOKPfg2Y c=1 sm=1 tr=0 ts=6b12a4af cx=c_pps
 a=R6oCqFB+Yf/t2GF8e0/dFg==:117 a=ZsC4DHZuhs/kKio7QBcDoQ==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22 a=EUspDBNiAAAA:8
 a=1BEd9In6Z6Z53C4sQqAA:9 a=TD8TdBvy0hsOASGTdmB-:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA0MDA0NCBTYWx0ZWRfX0OtCzmX/zp54
 0l1Z0BuWMjSgmYrp+HChNNBjtax+X4tejiR4Uua+3YeYGU3vWkJ0hQRrR2bwUO0OA4FoXEk4pTK
 o6iAVjFWBQtJKlt1+0M/nXrreaTeObw=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-04_02,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 impostorscore=0 malwarescore=0 phishscore=0 bulkscore=0
 suspectscore=0 priorityscore=1501 spamscore=0 adultscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612040044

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
 .../boot/dts/qcom/x1e78100-lenovo-thinkpad-t14s.dtsi   | 10 +++++++---
 1 file changed, 7 insertions(+), 3 deletions(-)

diff --git a/arch/arm64/boot/dts/qcom/x1e78100-lenovo-thinkpad-t14s.dtsi b/arch/arm64/boot/dts/qcom/x1e78100-lenovo-thinkpad-t14s.dtsi
index 93c7e3a02041..2242bbe59d94 100644
--- a/arch/arm64/boot/dts/qcom/x1e78100-lenovo-thinkpad-t14s.dtsi
+++ b/arch/arm64/boot/dts/qcom/x1e78100-lenovo-thinkpad-t14s.dtsi
@@ -478,7 +478,11 @@ cpu {
 			};
 
 			codec {
-				sound-dai = <&left_spkr>, <&right_spkr>, <&swr0 0>, <&lpass_wsamacro 0>;
+				sound-dai = <&left_spkr 0>, <&right_spkr 0>,
+					    <&swr0 0>, <&lpass_wsamacro 0>,
+					    <&left_spkr 1>, <&right_spkr 1>,
+					    <&swr0 10>, <&swr0 11>,
+					    <&lpass_wsamacro 2>;
 			};
 
 			platform {
@@ -1340,7 +1344,7 @@ left_spkr: speaker@0,0 {
 		compatible = "sdw20217020400";
 		reg = <0 0>;
 		reset-gpios = <&lpass_tlmm 12 GPIO_ACTIVE_LOW>;
-		#sound-dai-cells = <0>;
+		#sound-dai-cells = <1>;
 		sound-name-prefix = "SpkrLeft";
 		vdd-1p8-supply = <&vreg_l15b_1p8>;
 		vdd-io-supply = <&vreg_l12b_1p2>;
@@ -1352,7 +1356,7 @@ right_spkr: speaker@0,1 {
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


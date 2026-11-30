Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796073833;
	b=b6PT66hPgnP9m1pxDoGc8Zy8Cos6Vzl6Kqu9NRVjLqr98hI0xkT30q/n6aN7qHDyDXqk
	 ubDenVJmY7tzaXlv366wf0Iec/o+VAH4rVNUpg7zbsNxREzo0T6TnaEQ0kG0EE6vX/RCz
	 ZLRUtLbiDx81Z/VRejRXY7xHtn5EZBE2H/dH5P1in+jiW83Tn5YL4U6QIZ/3EfMUah3yS
	 kuF69JKK3C5LGKtCgDZ0fE0h90/oHWtdSW7+9q5jlWp6/E2j5Z+CPKu9cOOLrdBujLb++
	 Fa85fP2cbdsGBGSr6/OrsY/1k/w6bm+ekp7JT7oje64m+2x+77l/+5JRDzSGdq7HO/g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796073833;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=95xF7iVDzzyYqm/M9rREQZwCw5MTwzADi9HlLQP5JGM=;
	b=vfXBODn5jxE4rejLfukUBAMXzkMi96DQoMfFHL5iCYH+hsYlCB8giMCSo7fCCzWAsrPY
	 lVCDfrSWREUQ2YSN2I+fZ6CwQ1rTvrASuA8FSDSSSGUhGXsMDTP/OZjFRTlC30Vz5bHcO
	 Nhf9p8JxQ/bbcCcBgPLuthTH+MLQEzMsyl+lnpamBvmQI+d0eyTsM14bgSKokSaYtl3vn
	 SsCkRxDED9cwYJxsLVGU5FEvUKdoKlIyVNM2bMwPvoGmGAwsSEPcSdmoJiLMHGkP8qmSU
	 Biagp76/liQN7MmjMebu5u30sxzQXYSHB++ktsMjBZSIzrZ0Y9rYziDdpfLP8BIvpAQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Mq+YuFdR;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=e0+LgJfZ;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AB6DA60A3801
	for <linux-sound@vger.kernel.org>; Mon, 30 Nov 2026 21:23:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AB6DA60A3801
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Mq+YuFdR;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=e0+LgJfZ
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AUKQM1M3186512
	for <linux-sound@vger.kernel.org>; Mon, 30 Nov 2026 21:23:52 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=95xF7iVDzzy
	Yqm/M9rREQZwCw5MTwzADi9HlLQP5JGM=; b=Mq+YuFdRcTJThzUpn83/8y1IwEd
	cG8tQFoDl9xxi2mbvngen9Hh6Ma2FNeyC8MYA+PRf20urzzaxX16YT2FMu2/NM+4
	JDWwwtPV64am2DgRLYdzAkXE22zWEPk7GDPKkz0P0QuIysfBDncwiC/jcSNb4/cl
	KlOIad898lOikdPy+2pElpKBUdW4tCxBrNmMwxX1Xet91fE9AQ4uh8VOECcerNXL
	vgAfjf2OJCEHH7735hawZ8yhGcfGHwc5mAHu8Vmp5Os9vavua0rcELSV1F4i6/cB
	lIQS7TMKnTsXV+cFb/BLvzDW6ocdMn7vkdqgqiVQDhT94HQjd+tFlxYYDjw==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com [209.85.222.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j94wfu9xn-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-sound@vger.kernel.org>; Mon, 30 Nov 2026 21:23:52 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-93f2005ce21so1678350685a.3
        for <linux-sound@vger.kernel.org>; Mon, 30 Nov 2026 13:23:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796073831; x=1796678631; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=95xF7iVDzzyYqm/M9rREQZwCw5MTwzADi9HlLQP5JGM=;
        b=e0+LgJfZ5lnkBBrspnc01MsRJYdoTIuONHjPhr0zId9oTwmhWaM5J4buRLU7eFWqOC
         eWs7oJn+pggmRcNHretqv4EFEztxT4aIpsOe462v3TDqdSqCod41st6mGMB0R42Criy9
         shAvFkqc3gndHZyNFAIg4vAhs8rytQvHi1qn9xSldIhPEzmocVRp7jkBCN/pCg9eqMTv
         +4dm9VmE/3tMfNxpEpV3f2ZuqH00BmBQr8/Mmzh63BynImC48Vo9b4IfMrfw82hOeWb7
         xYnMpB6+PMP//XVPgDc+U0fsMMFhvtWE50h/rvXuuD4SIe5dzcjVYNb+68myqyDefsoJ
         PIaQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796073831; x=1796678631;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=95xF7iVDzzyYqm/M9rREQZwCw5MTwzADi9HlLQP5JGM=;
        b=Mxou9x4pm1i5x/GPldAYhaX5l727dLua7uscRsGPMH/KttknlAsAO7NtnkQdVhY8X0
         CQMy8uinLYkeI7MKpUeX2n6lDQYkbGSbj0RFMHKrZwKDxMBtZx7XMi1J2wyx7zOKguUY
         jvDI0T1A0YBunjj1FwCG7gx6qm0HixrZGkIPlJTmPB9482wmAxb0jnu1pPeZPuFGd0Fq
         K7dGSVgvp3ztbW/vEb2BJlO73ABFvKVEx8RiXVjHpM5be5p1YAg3qYdrHqoa6s7Jjbuo
         D7vSpOQ2ytPKumn5poErk8YTNdC1wqblzcQP16pWVlFMmHeM3Rz5bPPnEndx46Q3iAk+
         3AkA==
X-Forwarded-Encrypted: i=1; AL+hErH9kZKq+zb1JjSfVux5YXCnBN0PV/FUWvm2odEBivMtjoWDFtzojSDvM1IerSXfVpOpGnJibDAWXW+bzg==@vger.kernel.org
X-Gm-Message-State: APuU4Z8E4W6uz+0W9tM4mO3/KAEFRP1QEbLvipYh2S28Oxo1FRfLFbef
	O3g/a9jos/x42zBg99onR5KWeEaCywHVoTsjWUK3lGoPN9RjDWA1zMmkKyOoY2nhzRP1x3ST+8T
	2XXz7lSSfbNfVTAMUJW0cUPV1AyOtiMIN5OeYS3CLVwJxEXSLAE0JIFY5Trxby53cSw==
X-Gm-Gg: AZFdTZceiwugvjee2lB6RS5SdkJdoCvAJiJki2PJ/qfBSbO93psQ3zLL/lzqC4hWo9k
	8zoUVUZdcZdHdnADzy4e/YUXO4KFqknBocY0wVgUWWHlNXBKbVp6L3MfqQdshhahFPx+aNfRJ1E
	DZDXgvrZ1BOdlGNa6uc4GAZxqZPMyiM1iMFmbq7xQv5lii1Q4bCTSyrhaRBQk+dz1XRVSk/Fj92
	lC8QpocasPDynADICcK5uoF2vwfjeT5F17cY8qgk+RmIiVva+DQM8XnCT8JKc4uUT1+8cW7D8uD
	g3FZ1S2llAHUT6ODFeeYU62LbdCWF1atnUz6YKTN5/ImUygmgFUza5Om8mT/WQxTU5R/moVFfIS
	IK1v3pem6IthH4EFjw+3S+v7lO0C4skVotzafk+WZhMl/NoDnWNK0QmBlrSKk/Vpb
X-Received: by 2002:a05:620a:4608:b0:949:710e:2cdb with SMTP id af79cd13be357-949bab27025mr6581543485a.69.1796073831064;
        Mon, 30 Nov 2026 13:23:51 -0800 (PST)
X-Received: by 2002:a05:620a:4608:b0:949:710e:2cdb with SMTP id af79cd13be357-949bab27025mr6581538885a.69.1796073830631;
        Mon, 30 Nov 2026 13:23:50 -0800 (PST)
Received: from debian ([5.133.47.210])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb88402ce9sm792580515e9.0.2026.11.30.13.23.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 13:23:49 -0800 (PST)
From: Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>
To: Mark Brown <broonie@kernel.org>
Cc: Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>,
        Ravi Hothi <quic_rhothi@quicinc.com>, Jaroslav Kysela <perex@perex.cz>,
        Liam Girdwood <lgirdwood@gmail.com>, Takashi Iwai <tiwai@suse.com>,
        Pierre-Louis Bossart <pierre-louis.bossart@linux.dev>,
        Kuninori Morimoto <kuninori.morimoto.gx@renesas.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Abel Vesa <abel.vesa@linaro.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, linux-sound@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        alsa-devel@alsa-project.org, linux-kernel@vger.kernel.org,
        Abel Vesa <abel.vesa@oss.qualcomm.com>
Subject: [PATCH v3 23/24] arm64: dts: qcom: mahua-t14s: add WSA speaker protection VI feedback
Date: Mon, 30 Nov 2026 21:22:57 +0000
Message-ID: <20261130212258.7376-24-srinivas.kandagatla@oss.qualcomm.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261130212258.7376-1-srinivas.kandagatla@oss.qualcomm.com>
References: <20261130212258.7376-1-srinivas.kandagatla@oss.qualcomm.com>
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
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDA4NiBTYWx0ZWRfX1I4gaV/LsqTx
 1y4ftPnsixqc62RAX4o0irStfcQhX6/ZXfwT4xUlaB+7jdGdLWawD586l6R0BPw50+sPGQjUjEm
 9tX9zvtOOc3ozHpAIB9IrgGYf5379Cg=
X-Authority-Analysis: v=2.4 cv=BZ1NQbt2 c=1 sm=1 tr=0 ts=6b0de968 cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=ZsC4DHZuhs/kKio7QBcDoQ==:17
 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22 a=EUspDBNiAAAA:8
 a=PlqI54VOmiubEWYg86QA:9 a=IoWCM6iH3mJn3m4BftBB:22
X-Proofpoint-ORIG-GUID: a4E8XSvV3WKCviYwETIcBClOFehd9_GS
X-Proofpoint-GUID: a4E8XSvV3WKCviYwETIcBClOFehd9_GS
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDA4NiBTYWx0ZWRfXxW7he9jtRVe8
 X3tLWeIdcrednah/DkyyEDgL5EoHYGUdpL5pef+QVrVWLk8dXGoQHGOyGBnZs3caFV0ZsLg2XRF
 IGzBTYWdmuYMrO+HFCHL1LkCCRSX7/vRGtQ8xjmJijKeIoX7ZesJVHfyRkpknIzAEgAFtkRIOC5
 RlQshzGjv/O31ZE/jQTcwLPajDevYbEbSTN1GL8qmVceEzsruo0DIzyninfVFDCcq2gwh4/vJXw
 6QSp43Rw8kDYAkM11jW3qsaMERQV5472bzSrKH8S90aLMmhPzWuNK2g0x9IsQ/LL2aKqfJ/1Z6X
 dUb3Wdfi4qlJfzDdHFjvxobpYCcgoXd/vE/KamWyTYs+iMWOKdFOzC1Olh7y47i0zb6uc0pCboc
 nW78JvyDg7ntpNNj3BGDE6dhRuEJxU6g1wTOXpJ//e27N2HhM60DhV2agxBEnbwpMovoSbEZc69
 tFiX+kQ5pkn2RpEOsDQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_05,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 priorityscore=1501 suspectscore=0 phishscore=0 bulkscore=0
 malwarescore=0 impostorscore=0 clxscore=1015 spamscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611300086

Add the V/I sense DAIs of the two WSA8845 speakers, the SoundWire VI
ports and the WSA macro VI capture DAI to the WSA Playback link, for
speaker protection. The speakers now expose two DAIs, so give them a
'#sound-dai-cells' of 1 and address the playback DAI explicitly.

The playback-side WSA SPKR codec DAIs sit next to the speaker-
protection VI capture-side DAIs on the same WSA Playback link. One
MM1 playback open brings up both chains via the machine driver's
multi_direction_codecs flag; the SP<->SP_VI control link in the
topology handles the DSP-side pairing.

Signed-off-by: Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>
Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
---
 .../dts/qcom/mahua-lenovo-thinkpad-t14s-gen7-lcd.dts  | 11 +++++++----
 1 file changed, 7 insertions(+), 4 deletions(-)

diff --git a/arch/arm64/boot/dts/qcom/mahua-lenovo-thinkpad-t14s-gen7-lcd.dts b/arch/arm64/boot/dts/qcom/mahua-lenovo-thinkpad-t14s-gen7-lcd.dts
index 34ec5a52aa02..627c665eef43 100644
--- a/arch/arm64/boot/dts/qcom/mahua-lenovo-thinkpad-t14s-gen7-lcd.dts
+++ b/arch/arm64/boot/dts/qcom/mahua-lenovo-thinkpad-t14s-gen7-lcd.dts
@@ -267,8 +267,11 @@ cpu {
 			};
 
 			codec {
-				sound-dai = <&left_spkr>, <&right_spkr>,
-					    <&swr0 0>, <&lpass_wsamacro 0>;
+				sound-dai = <&left_spkr 0>, <&right_spkr 0>,
+					    <&swr0 0>, <&lpass_wsamacro 0>,
+					    <&left_spkr 1>, <&right_spkr 1>,
+					    <&swr0 12>, <&swr0 13>,
+					    <&lpass_wsamacro 2>;
 			};
 
 			platform {
@@ -775,7 +778,7 @@ left_spkr: speaker@0,0 {
 		compatible = "sdw20217020400";
 		reg = <0 0>;
 		reset-gpios = <&lpass_tlmm 12 GPIO_ACTIVE_LOW>;
-		#sound-dai-cells = <0>;
+		#sound-dai-cells = <1>;
 		sound-name-prefix = "SpkrLeft";
 		vdd-1p8-supply = <&vreg_l15b0>;
 		vdd-io-supply = <&vreg_l18b0>;
@@ -787,7 +790,7 @@ right_spkr: speaker@0,1 {
 		compatible = "sdw20217020400";
 		reg = <0 1>;
 		reset-gpios = <&lpass_tlmm 12 GPIO_ACTIVE_LOW>;
-		#sound-dai-cells = <0>;
+		#sound-dai-cells = <1>;
 		sound-name-prefix = "SpkrRight";
 		vdd-1p8-supply = <&vreg_l15b0>;
 		vdd-io-supply = <&vreg_l18b0>;
-- 
2.53.0


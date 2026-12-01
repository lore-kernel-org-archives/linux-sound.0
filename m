Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796129323;
	b=nDszvUOxJ56GaqggWeb5p0Qu1Q9mnyIVB4nEO/MYMIW0/3daFLtnFaXpnzVAeuWpNlCx
	 nEtzQiRlAr+7Im98augeQ0vYwfOjVOPXQOjfAPbJJWEWoCCz62kty3suB2UP+3vzQ2tXR
	 nch/dzozCc2PyQXG0JeOudgVc1UcbAWU2V42rIf9Fb7zoaTGY71Mn60x11s1QZrzKhFfX
	 Z8OOc6+WuggOEzkCIm41JmiTzKgJSPLr8xiLC6tW2Y96911mVO2ctNae3Zvgm5ulWS1ac
	 jJ7MEzbf9xnHeLy8Znroj+6RAcUMlKhgWlDaxafpBtTOMu2nq5sUqOu8jDNB0+wwjAg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796129323;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=jGkkTM3LLt/pkOZfvU7EmHj8OsPB8aJ7Tsh4UyDzAkM=;
	b=Kz3mpWDwTCz4QFCbBsygRSk88TufUDCc0uv/Ec9jPOrD9mriJGVfChz0AnpfJd7ltdPo
	 FLhGmEcVR8MRwFgayFZQLn2aGt0UU/0YQlRBOx/kFM+8ouo1B8mETFHKIcH2g+DYNdfZg
	 8S1PMkTvlCm9PnOPkrBEmCqLYYuwEm++7X4U4OnPkLkzQEmHdm6gMHSZaXRECF+w90ujC
	 2QRrvMnBEv/zGotCXDpLrXAZSTY0whs+uleoKxCXs5HYMrhEVFcyFLYaENWfVr7okmCCQ
	 8h6xU1jJ7yqKxKzeLU9ns8U4Fx7Oyh5irUPgl2PO6mKE4Y379fR2fMUgOIcbTN5zhqA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=DH9vwGEv;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=dBO92zwV;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 74D58606AFF8
	for <linux-sound@vger.kernel.org>; Tue,  1 Dec 2026 12:48:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 74D58606AFF8
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=DH9vwGEv;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=dBO92zwV
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B1AQbOc1379172
	for <linux-sound@vger.kernel.org>; Tue, 1 Dec 2026 12:48:41 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=jGkkTM3LLt/
	pkOZfvU7EmHj8OsPB8aJ7Tsh4UyDzAkM=; b=DH9vwGEvTgxxOFlNt2YsftAdRxY
	XKFtzfadFjUish9CDTo9ihjzpKO8fSu0LHPAaSpMdm2yl4AmwZF8PR5LGKJ3iY4o
	7bsGq4ip1KCnMR3n1ONLfSogPXX6KbPTFOO7n3gSAyHi2+u2ssyFagUrG4BHu5LH
	LO0RqLwskufoSCjbifDIDSARCo2Zdaq+WrU38biZdYih8iH0FYD4KvOqc3xYRAqs
	8G8QCXQwMUYimoQ/FTh8ntyjRDIz+sMYvqTXyvSQr5A+YKlzh+n2CB406kqawa2n
	T2oM93uunQQlEVR4Bqe+JNOt8ijJKKPDoX5FBwwz9dwY7V5jX+IBiBehklg==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com [209.85.222.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9gnbkbpv-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-sound@vger.kernel.org>; Tue, 01 Dec 2026 12:48:41 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-934963b2bc0so2007585685a.3
        for <linux-sound@vger.kernel.org>; Tue, 01 Dec 2026 04:48:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796129321; x=1796734121; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=jGkkTM3LLt/pkOZfvU7EmHj8OsPB8aJ7Tsh4UyDzAkM=;
        b=dBO92zwV/Ja8w7hp+veiEFDUzqdTGB5adtF1fosaYtO21J+VLt3KdX2X5ow5yomM+w
         qu71/yZsewjoHMuDIqeXF1+nific/NYsDHP3CLRIMFZys78uaFn1ydd1TO4OYy7GEPmI
         +Kqsj0Y/TU1Gxo+qshbJH66td2jmXazYup6llyzuGY6gTwIX0jDIQT3DS1b1RzLIWaa6
         7H+mmFwA+5vGntGcYBbsTz3J8OQUBs6b3FRCbLCiBiW5Z05cqmePDPmDPHTOq2IkDDzQ
         Lat5eEgoEbiHF1Y0VDyDtuGnwjB0aueq0kcuf983+MTMlG4L4x7eyHiYjH64doKHTiN/
         NP8A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796129321; x=1796734121;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=jGkkTM3LLt/pkOZfvU7EmHj8OsPB8aJ7Tsh4UyDzAkM=;
        b=Z6Vi5lAhEDc9f9vbg5L26Yz+6i9ovWA5/QaQwwNEFKv5ZUjnIDFMjPYuRcPRPb9A3t
         3XXvs0wYV56jNwtFviwhwEs+tW5kyJIav67XmIXXe6AAJ7N52c2AI+Ch64hb1rKblxTY
         UeMHoerui19BlqywjoYfy7dkvL/1l3QjD/EHh19YRnEogdYpwKGd6kzkbyjh1SjM1OIe
         hiwNLBPZ6TyJmTm4O4lssCUiEkwnpU2y+cfn5fPJerQ6Y0t5ZZXSjm5BL0svlLJU2Le4
         Ws9t84jf8Tz5sEAjbPJ2fbQb3U+qrwjGdS5WQTPyL1SOs0T3TxtNfKC+7IgbDxJto4vX
         qBRA==
X-Forwarded-Encrypted: i=1; AL+hErH7p8p4p/sqoFek7oD9A/NBpJxo2ovBcnoNcX+CqWm8n6R47EnHM469d6MBwhw5Y6tcCVjq+Gg04ZNJHg==@vger.kernel.org
X-Gm-Message-State: APuU4Z9bhb6ethoZGqi3bnkPEV6dl9hbK9zMrkTHq9bEDbtfdQoL4JBe
	oxD8i1JpNt/M47hDQlfFk3G+zaD3/zgVY0xraiPvq2z3lLAE8TtGKduzOSckVNL6ZiqxSyMnIKB
	JyLtWRT/sVJrjtkVoDFEGGmEmcKMxd6wk5X5yvNjHCzEPunMx52oIw/ghEqrUO81dKg==
X-Gm-Gg: AZFdTZcYeIlAunywpcm/JmXIx+08A2x98jA+hjMbl8FGTTacn3uVi8jxsBv90xDlWPm
	yyVzwHXuuO15Aczzs6hv1ViH+0dLKMT6sWXy6CHD5niycPUdE9cCdTI1wvu0jto/fqzJDJ0NoYO
	whiS9WUsgQ/1PBNHZpkz/IKzX0ni3rTelnjbIEbqyejfNpB+zOc5seSdeBFCI6ufZHsDzZDytS8
	ocXPhvwMHx4jfI05MK7Omwlr6LcQNwT8cW2GaQ46WCDOSX62JauJFDbSeqZXvGVA3JuYKMVHLm/
	5CfmBHDof+se5jnKtDXWeML80PHwZgNqsAsSjJMwbfNuuiC4KDHUM1j8rulCfr0DPWhafIV2bvC
	6mhDVcy/I1gKz3E0Sl87CAJMSkc1rZ50sqpa7JsSHWNOMiMHscJYoLMn3qCiptxEZ
X-Received: by 2002:a05:620a:480e:b0:949:816f:cff3 with SMTP id af79cd13be357-949ba82355dmr6917198385a.5.1796129320684;
        Tue, 01 Dec 2026 04:48:40 -0800 (PST)
X-Received: by 2002:a05:620a:480e:b0:949:816f:cff3 with SMTP id af79cd13be357-949ba82355dmr6917192985a.5.1796129320178;
        Tue, 01 Dec 2026 04:48:40 -0800 (PST)
Received: from debian ([5.133.47.210])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb853a9687sm1131892375e9.10.2026.12.01.04.48.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 04:48:39 -0800 (PST)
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
Subject: [PATCH v4 23/24] arm64: dts: qcom: mahua-t14s: add WSA speaker protection VI feedback
Date: Tue,  1 Dec 2026 12:47:52 +0000
Message-ID: <20261201124753.196748-24-srinivas.kandagatla@oss.qualcomm.com>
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
X-Authority-Analysis: v=2.4 cv=Y9BtIReN c=1 sm=1 tr=0 ts=6b0ec229 cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=ZsC4DHZuhs/kKio7QBcDoQ==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22 a=EUspDBNiAAAA:8
 a=PlqI54VOmiubEWYg86QA:9 a=NFOGd7dJGGMPyQGDc5-O:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDA1MCBTYWx0ZWRfX+lBBcFLc8NKi
 mgbrjTpyeOmKk6LD/00smXTmkaw0IWpf8gLKs9AWxzBrqFBXQOlIUtfo2RL05qAcDqZQkB6oiQn
 0ua/cd39W8vwMAu2HELu+urPGgv4WLk=
X-Proofpoint-GUID: jkRaSCFUmzicqIeBIsLgjMzvuhYXVIvQ
X-Proofpoint-ORIG-GUID: jkRaSCFUmzicqIeBIsLgjMzvuhYXVIvQ
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDA1MCBTYWx0ZWRfX18Ijkra0SzIB
 WYAFhp4Q8ca6m47lECI/RtT5J2WbpTIkJsHp/W7gOc7fiKt772bFi19jEPCXOuqw6rIEUXTa5yY
 ZrxwTs9uq9pS5JDN5wSHbj+xFgUj6d3o3yXtX45GUHo+n6TwNaHHuHLO2caiy/MB8ElA0/jK7P6
 qiAHCfLmMOMLw/VpD8ew+ZOHCSPFIO7ou1bgigHmj3t6UWVm3MPXjHMDPxBb5IxaoDles/ii6Tw
 tPnbAlL+PHDT8U7kcgox7awguOLh5X6VGB1u7VfD723sjZag8YQcFjlf1x8cm+LU88xBYvJLrlf
 OaWWkfhwGZYDb4pYyCLmvg7Pl4TGaLT5v7iw74vnbDH8zYp3IogiXouYHKXxd9bDFiZg+zj0h7R
 pvUOO6gHsVfGt8bEo9cacuHR4YzsMSmD375Lso9YTHLsjqFtlj9gGQbvqk3XEtLbUKBscH83v7J
 0GcOAyybiGb/jlNXCEw==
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
index 26d6d8285e04..35419545d715 100644
--- a/arch/arm64/boot/dts/qcom/mahua-lenovo-thinkpad-t14s-gen7-lcd.dts
+++ b/arch/arm64/boot/dts/qcom/mahua-lenovo-thinkpad-t14s-gen7-lcd.dts
@@ -269,8 +269,11 @@ cpu {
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
@@ -928,7 +931,7 @@ left_spkr: speaker@0,0 {
 		compatible = "sdw20217020400";
 		reg = <0 0>;
 		reset-gpios = <&lpass_tlmm 12 GPIO_ACTIVE_LOW>;
-		#sound-dai-cells = <0>;
+		#sound-dai-cells = <1>;
 		sound-name-prefix = "SpkrLeft";
 		vdd-1p8-supply = <&vreg_l15b_e0_1p8>;
 		vdd-io-supply = <&vreg_l18b_e0_1p2>;
@@ -940,7 +943,7 @@ right_spkr: speaker@0,1 {
 		compatible = "sdw20217020400";
 		reg = <0 1>;
 		reset-gpios = <&lpass_tlmm 12 GPIO_ACTIVE_LOW>;
-		#sound-dai-cells = <0>;
+		#sound-dai-cells = <1>;
 		sound-name-prefix = "SpkrRight";
 		vdd-1p8-supply = <&vreg_l15b_e0_1p8>;
 		vdd-io-supply = <&vreg_l18b_e0_1p2>;
-- 
2.53.0


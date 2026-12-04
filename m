Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796383919;
	b=pS/x3YsGqMIeVWAnnKORFaB1jC6LkePzFl9fWwGXjOYGbFLPL2FFKChduLIHBTPnenLy
	 79ESZns6hS6tT9wKq2/HdWFt0Dl0ycEOQrkaSEFJKMAv18pwRk/CZ4VY4JvnRKIuejh5Q
	 g272lXV+G5dtsxqDuPlcFMQsINMJnp27oMhs6GuOWJMj6XZFTUazaooMQ8/4q2wQgHD33
	 Z0on6iSQMZW3Box/bkdVWABv43Yie7O5rXqQh5m1sYclLJEAVd7i5vXCAplhuk/LQlk7O
	 MzRk4b1UArHBAqb5ScXvm6guR93P2BMBXQJQEyJUYDtCOKp2Zm7hFfy1Co505oYuiVw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796383919;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=jGkkTM3LLt/pkOZfvU7EmHj8OsPB8aJ7Tsh4UyDzAkM=;
	b=CmbrHn2UdggpQ0DYsjbx41wM95+8ZiyIyqJxVzpSuCUNN/cu344aeTe13cwe1teggjNg
	 GiAa3LrivA8WFbdWWANuDFCeb+KPJBJ1g0lyKA9VjZMZPPeMjcFBssyLX0MBsa/iB/X22
	 KKEq5kRqtj6SwbQcU2RMOZ6WNK/8baL2mPENudUaQRnTWihkVcvTtlQA1dnSTEFj+5ONa
	 vLBj5Ob8Qvs0mglFCehhcnxvl6JQxXxwWEzjxd5JMeATupCN9oTiGGrS8Gp0KXnAGRkXh
	 eX06uIWhAdhgQSk5+CjnOON/AhSiUa5Qfl6rwsH+yG08HD3SxOCz8IPQSHfh4YF70jg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=oh3oM7KH;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=JLRLld5D;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 11592606BF17
	for <linux-sound@vger.kernel.org>; Fri,  4 Dec 2026 11:31:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 11592606BF17
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=oh3oM7KH;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=JLRLld5D
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B4BI4NV2756257
	for <linux-sound@vger.kernel.org>; Fri, 4 Dec 2026 11:31:58 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=jGkkTM3LLt/
	pkOZfvU7EmHj8OsPB8aJ7Tsh4UyDzAkM=; b=oh3oM7KHSflWmy4EXqoPaNLcXtS
	/Km9XnooQcsX1ZaDPHX0LBmD9Ibcy+dLQGXYHS6eaDquvZdJZ+qWodyaVGuYXUoh
	gMerCSGOztgSJFgo9ljONYMMsxW8yqUlGn9eA6A9O6XUtFm+SVIrQ3TURGYo7ieO
	CQzsoTdfdYPwRyd8IN/D3VILkRv6semY4GbEWUxe5unIer55lvbtDzZ2udCf3m86
	YlO0AWNEBxZcuWRawCWrnVMEUNm2ZbE1OxiuMrr1H+IeLIvSAGGM4K3DWmHdOWhl
	2sAA1JILk/0M/0yvWnJn4VXeLzys7L0O4ymIfRdfUV1/5eAkRCCUpRjxVug==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com [209.85.222.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jbq7r13dw-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-sound@vger.kernel.org>; Fri, 04 Dec 2026 11:31:58 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-93f2c0e6653so133020185a.1
        for <linux-sound@vger.kernel.org>; Fri, 04 Dec 2026 03:31:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796383917; x=1796988717; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=jGkkTM3LLt/pkOZfvU7EmHj8OsPB8aJ7Tsh4UyDzAkM=;
        b=JLRLld5D6LaJ4tc9vDTnG7CFiBAeOFgKT3GjS23VpT+pqQ5bcqJdunT2dZpo4lsbWB
         SOlHIyUWE6FUf/a3gLNBcy8PJQy9bpG1gjYIHPuXmkg2kyq3KFVH6UzkLAwKb+i76+7y
         eEmTnQhWrCfLpJuTPzl9TgJJgRAhQ6dVJCJsYDiO4cKqdpzJuCWRXRbXiX8qYJ7Jj4ex
         D3MqyW/CyRm5LJp4sN0oTkJ8+4hmhwH9hYeVbil5yShTnlWBFdQIAHJENjxQyO3Um6wO
         FLGBZtr+HJVoRhdkciUj6O68KC/bdgcRMVcXyoCs51EzdzKoYvn7YjmxCpgfDm7EQaoH
         sh3Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796383917; x=1796988717;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=jGkkTM3LLt/pkOZfvU7EmHj8OsPB8aJ7Tsh4UyDzAkM=;
        b=iUwDUVgWpcc0cbNCwQRJxbAlFpRV2McbwU+I3iOUQJMAvbCoOJ0zXEvjiYENAC5P7l
         7N40kGhpkhMPI4miearl3giFHKaFriLGLHhn8Zi8YTPQc3hyHHK18qkp89o7j+FogCVG
         OY38zsBUVRANV+hlQoJ9EsTTw2ILBKNnfdD+O9tpiBqs1yLR+eKixGj0ZWbsqoTQhQ9S
         2lqRoR/7CvF5HmuKSxcfybQkJoGNpkgEbmaduMAEOGcGl05L6mDTXYRrtZ6SlHxcyqGM
         3FWZCuw9uXGZNQdYfHGqV+kGjfEOo14S1l6xK365hYlu0JaI1jae2xPmcgrF05ITvDJ4
         CZyQ==
X-Forwarded-Encrypted: i=1; AL+hErGvMU09pXE3Zsiuh5pX7EzU4fHmNjHvmCoMhEumYlUv2L5YEeb1PWf9NuczZrraZrT7NES5vZhfW1UILg==@vger.kernel.org
X-Gm-Message-State: APuU4Z9H5XCBHzxwDllfZYKD9dMt1GAuVmoyqk0sa1L0Dh8/XIYEFoHE
	toQjuBSXXFUb+4sZpK9Xaea6PQBQn1mcRC55idTvch4NgggkT5rbf99g2yG7b53l7RSK1G51mrQ
	NaLE+gOQf9Zr/n06DkvqHHOmgPt0gqp2UmyO9mEZWGHl69YNsw60LZssRd/8RIlWKog==
X-Gm-Gg: AZFdTZd2r2bOjArNwLkiNBR53cA2U/b/z9ICA9wvOEShysjALU482xrKMaD0mDIs64I
	Uk1W1h6Qnc3ZmevUoFjTn+r1nVOTUTQbeunjZDHhlA22UUPYffN/ltVTDJK+Ds3c1Vanab6hWPS
	/MESYwCmxbg2ljRPCDA7mx6JOzqxA9mwlib6/k9RoEei1OhEOL2QNQuWF9MofFhM82hdNuw3kYa
	uj4+XCbb9nqCcdwRr0lAwz59lJ2QIuVZBx4pULTXj7orySwfrzMKlk+MlQOwmePNBUrYYGKQuzC
	awKcPI6e4Ftt3WwLmvNz/B/Z3uQYrWHwfXWIY7U+zw3Gpe+mpD08PjQwigidS98hBoAXGqtiZpi
	OLJ1ejHZeFs7+808rihXPNU7rrKcXGfNwMwMaMA+Oiczk0TNtHv+2fffx936auDNk
X-Received: by 2002:a05:620a:46a9:b0:949:72c3:def2 with SMTP id af79cd13be357-94a82e19051mr255096485a.69.1796383917523;
        Fri, 04 Dec 2026 03:31:57 -0800 (PST)
X-Received: by 2002:a05:620a:46a9:b0:949:72c3:def2 with SMTP id af79cd13be357-94a82e19051mr255091985a.69.1796383916964;
        Fri, 04 Dec 2026 03:31:56 -0800 (PST)
Received: from debian ([5.133.47.210])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d1737db151sm4562774f8f.34.2026.12.04.03.31.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 03:31:56 -0800 (PST)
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
Subject: [PATCH v5 23/24] arm64: dts: qcom: mahua-t14s: add WSA speaker protection VI feedback
Date: Fri,  4 Dec 2026 11:30:59 +0000
Message-ID: <20261204113101.1141644-24-srinivas.kandagatla@oss.qualcomm.com>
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
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA0MDA0NCBTYWx0ZWRfX/LNflV8Ckji+
 Bii8Lj8HaIiiRoCzhE4SGGUCaJTtg5XgOWp+6n08iu7Qn3MRqn10fsy0+L4rZhx0rCGcUWy1MOq
 JZBuwtdgqS5DGsNdl3L6oKa8AkvHxMOd65sc4dbf+RxhGHJaPsPZgVUptu6pkcuIX7l2fDOJqTl
 Kojl5BPcabb0/R+BOQpbqXcWvOV1GwrSF1T/eflWR8CBJ6HNidrLUaT2RZJHF8a5RGaeny42i/P
 ejxFdjIWDXyL4uf1031pR00C+j/2emeG9AGbDUQh1S9oBenU0/RmmxMxmfX+SJIbBmwtHZqast6
 KqidrIQjCU8SoVTeor/NP3G7lvp1L7cb+6b9Oh6dUbWZA1do/j4BdZSCouV/xYt8YrPLZ8JTkqC
 aB2Lwb2NIiKk1sF9QdapO1gN2F2ar0j2zmXAKcWJs3FY/0EoUuYWjd5uugUIqckdYf8eZPzsgJb
 Pb6X3gzpbLAVareaJBQ==
X-Authority-Analysis: v=2.4 cv=VsC2kO2n c=1 sm=1 tr=0 ts=6b12a4ae cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=ZsC4DHZuhs/kKio7QBcDoQ==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22 a=EUspDBNiAAAA:8
 a=PlqI54VOmiubEWYg86QA:9 a=bTQJ7kPSJx9SKPbeHEYW:22
X-Proofpoint-ORIG-GUID: vFIsB1qu-jjyu7keBjW8CJR81BP1Ncdt
X-Proofpoint-GUID: vFIsB1qu-jjyu7keBjW8CJR81BP1Ncdt
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA0MDA0NCBTYWx0ZWRfX2/JXp1O7+wj4
 OUEWokuG5s8GM94XT6U88IChsiydSxfGTIBPABXnH5q+hrQ2mkhEs5vZ3ErregynTHjwCn+xzJ9
 Ql0Qdxuyrcgih5YeQKDbjeE3NQbQ7I0=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-04_02,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 clxscore=1015 bulkscore=0 spamscore=0 lowpriorityscore=0
 phishscore=0 impostorscore=0 malwarescore=0 priorityscore=1501 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612040044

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


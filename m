Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796304351;
	b=NV5GbbIUNCOJFO27cHtmTLDh0bSfOF9jgXjricofi1gXwZxKlUVL5YGS6Pp0s5ihUbm+
	 3+X5TzMDSs7jz5B1bQwrPZgtF8bm5hvR7A+Q7+kuDyyHaJ7GAuXwAwbGdJiTvIpmYewm4
	 BrpqauNDzFtGuZAdWuCrPM+fq+TntgpDN0GUp448fAyAG2ApUlzcU7c71IIjC4MQP+c7+
	 Az5KOlmDvrTcKpBXq3HGgmX0ScNA2ahvfavILgsATPwYj+1b1r6BjvhfNc1GlKSRoxW9h
	 qjAXSVr3hJcw1Ds8EiNcV/Go9D8rTT+zxR4bvQQBlSyzuUc+V7RxJeU5IuoVPs4J7Bg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796304351;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=0EOiP6u1UQ1/RD5MV24BTiK3hh5o1t4MKDHM7rhpI8M=;
	b=AMBCI7KyTiEyM//CBN8xolDqdt5bvlD/Yze/LKXEU0Wdp9T0CttlUR0OTUHcY/a94DLG
	 alkjp19Gk0fShasn7/HcrwZ3bcCl3QkmY3TCm/ftGY4NMHBywZYZGPcbvKhSO4U22ic6F
	 X9MUOm5PvATE0tYv6Qvqbu4ylBxaHR6+pvrqRO/+pcGZSQT/e0RWkncIFeUJW/HmsS8sZ
	 IV9LfxdnUXWwo6I+NqtBfeOUKCj0qXPJm7DISe+Fe8DxXVGXN0WAlxo/TiMotrIXKJ5ap
	 3SE90GNxs013DrB+e6bmMx1p4bPsYGPO7NX6S4ddHqGGa0bO8paW7ynggI/2BM5HyQw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Jcrgov12;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=d1NSpjxo;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B28EE606A339
	for <linux-sound@vger.kernel.org>; Thu,  3 Dec 2026 13:25:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B28EE606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Jcrgov12;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=d1NSpjxo
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B3DGAOW2089682
	for <linux-sound@vger.kernel.org>; Thu, 3 Dec 2026 13:25:49 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	0EOiP6u1UQ1/RD5MV24BTiK3hh5o1t4MKDHM7rhpI8M=; b=Jcrgov12fZ4A9tcu
	vrG/M8V3asP3cmUc7Fi4ZdG0PSuF7Jb39ZACIZnZB+zI7/leQPU6bmgbxneUtBco
	QvAuWfHlt7uejkblTwjV3kbn74dWYD8pOBfV5VJAgyrmXFrIlHybQKcGN8NIBzoh
	KSBh7beIx3G1HfRZa20AD4vTMXSGu6vdp5n9mlqUKme6klx983ztADkcDUixnJMB
	7Ju5JDK7tluIdpIZGukFwwZuPyaw8NvIb1sRPmEXcUXB5AsvnTLMBTtzlnLrqrN+
	W/h5x8lxnC1HzxiJxlir2H0nhVTiWWyKitFiTrrrUKQ/woZYgAgNg+fwRac+2aEH
	jKAYOA==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com [209.85.222.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jb6durrwj-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-sound@vger.kernel.org>; Thu, 03 Dec 2026 13:25:49 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-946038e22f5so1759404185a.0
        for <linux-sound@vger.kernel.org>; Thu, 03 Dec 2026 05:25:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796304349; x=1796909149; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=0EOiP6u1UQ1/RD5MV24BTiK3hh5o1t4MKDHM7rhpI8M=;
        b=d1NSpjxolhNJSY5HVd7KgHyVwyaemKv3rENxaoqU2NLyojmCoZdpJw2NiiftZzOLfY
         hSC1TmMr7lQyZRTgMQclXdbw5IhecBaGly2Ce6SW51BFiEsOG5fSK/qkLi6kIiHcQqju
         6tmNys8dIa0ccN4CbqvWMT/OixAagW21WHHRAMu3/8dcado+CQ5eP0HSYv01EFNm0kI6
         TDoAJ2R06zorF8TdXE8Qk+9a+bdeH8CmHHs1Gaxyal9LNxbxNIaPcakZK0bNnC56ZGmZ
         veFMLUSJTW0S9+f2wvOQBYQrhUwxE1QTa7AQ+dKcbO3afFAbpk8jyIjF2lU3AnNVNUT+
         ui0g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796304349; x=1796909149;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0EOiP6u1UQ1/RD5MV24BTiK3hh5o1t4MKDHM7rhpI8M=;
        b=fz7K9yG9jbN/1SIjHeP8G+Zd6hP3X+ypbOAtHOA5QdJGIIsldojAUUUIJcq7xk8+93
         2v8yedOXro2YnaeqB2vKucYO7SOk5EEYTuR0EwjIYPvgAtZvEODAjo69HNsnYpK+7JZU
         CyRq0NPoCL1cbQK2uUG2EsSp7XMd8Ih2FK6uL1AIzpYZmQsuxaKy0w/Kun5OqK8f7fVf
         adjWG6JJAN9RByw2km6y61AxxoQp1/otWQ3Q3oK9QXeKbAO5yQW0TI00+TnSQk+Htu9r
         F3S7x8jJbOOFCKxKemUExE5kQ/5NF40QrhRgBDL16QrOA7XsdgnTInS9K9Xt1eJCCrzX
         XwFA==
X-Forwarded-Encrypted: i=1; AL+hErHX0Lk2IpgUmLQ+MynAMbWalHkhKbwCFYlWW6JISpuaCVHLtiuI+5Nj/JH83BGswO0sjJC5zdJnb66aPw==@vger.kernel.org
X-Gm-Message-State: APuU4Z8slCEJrxdSxiie7PKCEyWNCraOU3IJNS9jxNVTM5ZRKxmMQW92
	JaVg0PsFZXVWQzbL1hQLgNgKrYr4zjPY6lIiRPvUlt7XoptBwKEYCAGVWnEi5DpzPGXCUR3Dgzo
	SRe3dHrHkmBwnT8YIOFxwDpm1CQsucqH7LK7CSTKWqvx4NVQm5kVFDvtl0dsPoT2vtA==
X-Gm-Gg: AZFdTZfPgEvjO1tS7ASOQZnVxMiRcMB+JEkajrEDvN5vmMXK9TNZd95P5w+6qZ3aNhw
	XvbT4wsEEQUTcPXTlBSaM2tz9NWZ5pa1Sp9lGBNBWEbXviTYS6Km3Rx5/rfG7rjrjlq8Skn+440
	zTqb95pSll6Wfn7sthu3ZtFR2orCnGGrEhVwhUTnHB6PZBWNBXgjsUF36/VtI4SK590c6YkZkGQ
	KzIcPv47QSQ4QX1++H4Uf8PRhA8ejrSEt6bIrjfxpvHWxoUnfQh/qmsik2k/QAsi3o2Jet88L22
	03To0kJRcSswOvzkHnvdQpiJSFPxZxwTysz0odPN9HGHYs/yHG3kXQaUBxQ+cYcQddhis0nbuOQ
	f2eR16oMwctynVoS4D4I49g/28hrLkKelkSzDK/TCnd9rzixJYvrSNmB/tBx8DMISpsrVra8klC
	RD
X-Received: by 2002:a05:620a:700e:b0:93b:db80:e0cf with SMTP id af79cd13be357-949bab5101emr7603557985a.60.1796304348747;
        Thu, 03 Dec 2026 05:25:48 -0800 (PST)
X-Received: by 2002:a05:620a:700e:b0:93b:db80:e0cf with SMTP id af79cd13be357-949bab5101emr7603551985a.60.1796304348037;
        Thu, 03 Dec 2026 05:25:48 -0800 (PST)
Received: from [192.168.68.120] ([5.133.47.210])
        by smtp.googlemail.com with ESMTPSA id 5b1f17b1804b1-4bb905f1489sm825160515e9.0.2026.12.03.05.25.46
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 03 Dec 2026 05:25:47 -0800 (PST)
Message-ID: <dfd8612d-fb96-4f8f-9d62-a35a97f72b84@oss.qualcomm.com>
Date: Thu, 3 Dec 2026 13:25:46 +0000
X-Mailing-List: linux-sound@vger.kernel.org
List-Id: <linux-sound.vger.kernel.org>
List-Post: <mailto:linux-sound@vger.kernel.org>
List-Help: <mailto:linux-sound+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sound+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sound+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sound+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 1/7] arm64: dts: qcom: glymur: add LPASS macros and
 RX/TX SoundWire
To: sashiko-reviews@lists.linux.dev
Cc: devicetree@vger.kernel.org, linux-sound@vger.kernel.org, robh@kernel.org,
        conor+dt@kernel.org
References: <20261127155520.358909-1-srinivas.kandagatla@oss.qualcomm.com>
 <20261127155520.358909-2-srinivas.kandagatla@oss.qualcomm.com>
 <sashiko-outbox-237869@kernel.org>
From: Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>
Content-Language: en-US
In-Reply-To: <sashiko-outbox-237869@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: VZN_QNfKwkRdX5fYcapuzd0IvG_gQtM6
X-Proofpoint-ORIG-GUID: VZN_QNfKwkRdX5fYcapuzd0IvG_gQtM6
X-Authority-Analysis: v=2.4 cv=ZsJ4uN7G c=1 sm=1 tr=0 ts=6b116ddd cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=ZsC4DHZuhs/kKio7QBcDoQ==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=MEsHMnc-0Csdqs2Sx3AA:9 a=QEXdDO2ut3YA:10
 a=bTQJ7kPSJx9SKPbeHEYW:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDA1MyBTYWx0ZWRfX7diHp4CGPQyc
 VXJ6nVZ+nrXdHA4x3NilOMbyzqByZK6dULDn7UsWEwCu+EIrk/kRJcjtXxF3sA2XpZ98C2vTxaJ
 H/wuJwyHGawwui72mQ7xcyeMMRbMknAOT4ECgqCwRRdEqvbx6ZtrkanSBQ1vtXOpO4zcYeUmbGf
 1ua+pM5xRIOXd943JYn1t9fEuFl2d8OfS48mNxsswD9fLDwP5XI2CYpKEe6qZMPtI/68bq9KshC
 x+5zgdVwJlZa/H60eNKlgpaNLg83alC50R8aQQAl7vtHwxHgb6ujJFd3IhzF2yT1iMLrqbddJVE
 /JIxo9G9PFWs8YBsrJwVHzPt+8VDvOd7tF1LoUsVLS+XhngbJW3Ach6FtYwNrwVskF0Klg0FWm0
 C3fJhd0wVJhGsRqZeeNRMrDI7Z01db+y0V4GbEuIyoMPEdIcYoovd+BnOKKE+MPgwmmMeLdE2Aj
 x5x77vzID+OffntcfdA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDA1MyBTYWx0ZWRfX+Wtif6FN8TC0
 kElX/ZdR3jOIja8BcW509P50p+xKEXvVvGv1uiurTJSxtvM5LuSpDsjzwOkrHT4mY9oupWODh/D
 wGZg7KGAvuqRhhNZ/h+98DB/TMjDm7c=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_03,2026-12-03_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 phishscore=0 priorityscore=1501 impostorscore=0
 suspectscore=0 spamscore=0 adultscore=0 malwarescore=0 bulkscore=0
 clxscore=1015 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612030053

On 11/27/26 4:20 PM, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 3 potential
> issues to consider:
> - [High] arm64: dts: qcom: glymur: unmatched lpasscc compatibles defer
>   swr1 and swr2

https://lore.kernel.org/all/179626972540.564856.9724686092948959567.b4-ty@b4/
already applied
> - [High] arm64: dts: qcom: glymur: lpass_rxmacro fails probe due to
>   unhandled codec version 2.9
this is false positive
> - [Low] arm64: dts: qcom: glymur: undocumented lpass-rx-macro and
>   lpass-tx-macro compatibles
https://lore.kernel.org/all/179571303906.142532.12603531757351486618.b4-ty@b4/
already applied.

--srini

> --
> 
> commit 8d403c82a4073e4e3d1e793a05a1ce2568c6a1a7
> Author: Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>
> 
> arm64: dts: qcom: glymur: add LPASS macros and RX/TX SoundWire
> 
> This commit adds the LPASS RX/TX macro codecs, the LPASS audio and reset
> clock controllers, and the swr1 and swr2 SoundWire controller nodes to
> glymur.dtsi.
> 
>> diff --git a/arch/arm64/boot/dts/qcom/glymur.dtsi b/arch/arm64/boot/dts/qcom/glymur.dtsi
>> index 165dfa11f17f5..9cb7506656fba 100644
>> --- a/arch/arm64/boot/dts/qcom/glymur.dtsi
>> +++ b/arch/arm64/boot/dts/qcom/glymur.dtsi
>> @@ -4669,6 +4669,66 @@ q6prmcc: clock-controller {
>>  			};
>>  		};
>>  
>> +		lpass_rxmacro: codec@6a70000 {
>> +			compatible = "qcom,glymur-lpass-rx-macro", "qcom,sm8550-lpass-rx-macro";
>> +			reg = <0 0x06a70000 0 0x1000>;
>> +			clocks = <&q6prmcc LPASS_CLK_ID_RX_CORE_TX_MCLK LPASS_CLK_ATTRIBUTE_COUPLE_NO>,
>> +				 <&q6prmcc LPASS_HW_MACRO_VOTE LPASS_CLK_ATTRIBUTE_COUPLE_NO>,
>> +				 <&q6prmcc LPASS_HW_DCODEC_VOTE LPASS_CLK_ATTRIBUTE_COUPLE_NO>,
>> +				 <&lpass_vamacro>;
>> +			clock-names = "mclk",
>> +				      "macro",
>> +				      "dcodec",
>> +				      "fsgen";
>> +
>> +			#clock-cells = <0>;
>> +			clock-output-names = "mclk";
>> +			#sound-dai-cells = <1>;
>> +		};
> 
> [Severity: High]
> Will lpass_rxmacro fail to probe with -EINVAL on Glymur?
> 
> When lpass_vamacro probes first as the fsgen clock provider,
> va_macro_set_lpass_codec_version() sets the global LPASS codec version to
> LPASS_CODEC_VERSION_2_9.  Unlike the VA and WSA macro drivers,
> rx_macro_probe() in sound/soc/codecs/lpass-rx-macro.c does not handle
> LPASS_CODEC_VERSION_2_9 in its switch (rx->codec_version) statement and
> falls into the default branch, returning -EINVAL before registering the
> lpass_rxmacro DAI or the iface clock needed by swr1.
> 
>> +
>> +		swr1: soundwire@6a80000 {
>> +			compatible = "qcom,soundwire-v3.1.0";
>> +			reg = <0 0x06a80000 0 0x10000>;
>> +			clocks = <&lpass_rxmacro>;
>> +			clock-names = "iface";
>> +			interrupts = <GIC_SPI 155 IRQ_TYPE_LEVEL_HIGH>;
>> +			label = "RX";
>> +
>> +			pinctrl-0 = <&rx_swr_active>;
>> +			pinctrl-names = "default";
>> +
>> +			resets = <&lpass_audiocc 0>;
>> +			reset-names = "swr_audio_cgcr";
>> +
>> +			#address-cells = <2>;
>> +			#size-cells = <0>;
>> +			status = "disabled";
>> +		};
>> +
>> +		lpass_txmacro: codec@6a90000 {
>> +			compatible = "qcom,glymur-lpass-tx-macro", "qcom,sm8550-lpass-tx-macro";
> 
> [Severity: Low]
> Are "qcom,glymur-lpass-rx-macro" and "qcom,glymur-lpass-tx-macro"
> documented in the Devicetree bindings?  Neither compatible appears in
> Documentation/devicetree/bindings/sound/qcom,lpass-rx-macro.yaml or
> Documentation/devicetree/bindings/sound/qcom,lpass-tx-macro.yaml, which
> will cause dtbs_check warnings.
> 
> [ ... ]
> 
>> +		lpass_audiocc: clock-controller@6a94000 {
>> +			compatible = "qcom,glymur-lpassaudiocc";
>> +			reg = <0 0x06a94000 0 0x1000>;
>> +			#clock-cells = <1>;
>> +			#reset-cells = <1>;
>> +		};
> 
> [ ... ]
> 
>> @@ -4772,6 +4832,37 @@ lpass_lpicx_noc: interconnect@7420000 {
>>  			#interconnect-cells = <2>;
>>  		};
>>  
>> +		swr2: soundwire@7630000 {
>> +			compatible = "qcom,soundwire-v3.1.0";
>> +			reg = <0 0x07630000 0 0x10000>;
>> +			interrupts = <GIC_SPI 761 IRQ_TYPE_LEVEL_HIGH>;
>> +			clocks = <&lpass_txmacro>;
>> +			clock-names = "iface";
>> +			label = "TX";
>> +
>> +			resets = <&lpasscc 0>;
>> +			reset-names = "swr_audio_cgcr";
> 
> [ ... ]
> 
>> @@ -4787,6 +4878,13 @@ lpass_vamacro: codec@7660000 {
>>  			#sound-dai-cells = <1>;
>>  		};
>>  
>> +		lpasscc: clock-controller@7680000 {
>> +			compatible = "qcom,glymur-lpasscc";
>> +			reg = <0 0x07680000 0 0x10000>;
>> +			#clock-cells = <1>;
>> +			#reset-cells = <1>;
>> +		};
> 
> [Severity: High]
> Should lpass_audiocc and lpasscc include "qcom,sc8280xp-lpassaudiocc" and
> "qcom,sc8280xp-lpasscc" fallback compatibles (and be documented in
> Documentation/devicetree/bindings/clock/qcom,sc8280xp-lpasscc.yaml)?
> 
> No driver matches "qcom,glymur-lpassaudiocc" or "qcom,glymur-lpasscc"
> (drivers/clk/qcom/lpasscc-sc8280xp.c only matches the sc8280xp compatibles).
> When a board enables swr1 and swr2, qcom_swrm_probe() requests the
> "swr_audio_cgcr" reset from lpass_audiocc and lpasscc, and
> __fwnode_reset_control_get() will return -EPROBE_DEFER indefinitely because
> neither reset provider ever binds.
> 


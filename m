Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796129530;
	b=v4RBDAaMKDcydj7XcFMzkAVb5Nzqz/ljQZhPilMpwTCXi7+kjBVJSfvDcGibOVm/tfSJ
	 I71H0rnqrJ+NAbjIdbAiZNqlujcJmR1yXkw09KiTB3GzqjTtQ7ZV4v8MPqeWVfKKfGWj5
	 ZBOKIDctKawWV7ONYPYqpfG46N/zrOvgV3/GN5XcS9akAqtbf8TyInR4eoGC88JlTIE/l
	 xuAz6wPAexBsKFUufdRpwBwN5C4PyIMn25CzlUHArE39Kf/rdDEybwgpmJCsisMSlqETH
	 0VlKXgc9MaVstQJJuMy1NxMGoQq2G/74ABzWU4cbLZkXBfkkQmwklqxmDkqsMrUZYgw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796129530;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=5aHaCRw8SemeZc/HZWZNmCo/LJHSs0wgf9uIsjlFbAc=;
	b=TwKGKC5Imb2EA+6DveB50SUj1mROcMf7KRXwnFAgtasPENLF0f7r/KSK5cnPDpOuyFaw
	 gmjmqPr95mWsFI7okrhkGYe2joKhNobCW9acQ8dW+m5C27OReIetWQ5O/E31YU/p22ASW
	 2eLVY1dDo1PIqYkk1IzsxTVLw+QRIXCHPpunnYhk7GZHOsof9fYB0qacApC8btAD76Mgn
	 onA16upTCBtSn7Q+oUdt/JUXXCPli4c3BwO1rrJnkE1bXu2g8vDv0dEeRnE2vT1Ttebt+
	 rUbkJUpKrHf4jrB04qJbprI/tpDn9R+WKaT/HHYODj5pho8Cr9rknUzVaPZfzeVeQHQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="JR/2Vh9a";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=adPrYf2u;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E2892606A31A
	for <linux-sound@vger.kernel.org>; Tue,  1 Dec 2026 12:52:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E2892606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=JR/2Vh9a;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=adPrYf2u
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B1AQDQh1099230
	for <linux-sound@vger.kernel.org>; Tue, 1 Dec 2026 12:52:09 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	5aHaCRw8SemeZc/HZWZNmCo/LJHSs0wgf9uIsjlFbAc=; b=JR/2Vh9aDVz1Po+1
	PCx77awCUvdappWvwsW48tOM/QdGQLw236o/YiG1B4kpbO0xhXv65dU/XB7zjLdE
	bzY8aOc6dRjJyYJWZag/USxyG2dfEQkVeaQLyXfOhphoOUZdXP4Ax/9Ad2rp9HFl
	V5WkMTs0aHS/mnik19Jb0kGW9LfNipsE2NoaNkgWvDaQfFCuxsDMmXMrSFku0Mj+
	lZe8qI0fI7snNa47EkHCRIK6OwbPDcZ1F/ySpTTBVE5YCHfWmYog5yYt+/zbx1hf
	Z3juFDt3dqP4S1hVEhMuVNV4I8k3bl9QF9OvevB1J8zEAa4OKB56hgIq+2QdQCVa
	Jlp6eQ==
Received: from mail-vs1-f69.google.com (mail-vs1-f69.google.com [209.85.217.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9tvg91cf-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-sound@vger.kernel.org>; Tue, 01 Dec 2026 12:52:08 +0000 (GMT)
Received: by mail-vs1-f69.google.com with SMTP id ada2fe7eead31-7d2ec12d9e6so376967137.1
        for <linux-sound@vger.kernel.org>; Tue, 01 Dec 2026 04:52:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796129528; x=1796734328; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=5aHaCRw8SemeZc/HZWZNmCo/LJHSs0wgf9uIsjlFbAc=;
        b=adPrYf2u/64vz+fZxc1HJ0tegGlURaDivIb9rleCDSETgDlGgwMQdai5ZKtqOlyxwf
         eACh/d4at4m4KhmKKK/x3urVdmLpRSUs2XeSh78qg9MptRBMsdP8/sNrBDrYwTW6EchL
         O4aff3BIyLpcL70CP8oRa0dRnvlHXJSQ8gBNOVYrYTkGCjIuE0CTnDkWloaB0hj4WZko
         nv8vmJ5OxSaJuGMNvUMElu237hU8Lwi5lEbfg1ddLONHWj4HbA75S7WqDBZ4psaGLIsk
         TnKU8RNm5RzxHxYDOUPQsfCE8XetgB/d7FB3vkR+IlGqVZDW8fLmVugvg6BumXmxHVpN
         epFw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796129528; x=1796734328;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5aHaCRw8SemeZc/HZWZNmCo/LJHSs0wgf9uIsjlFbAc=;
        b=CnWz/wyM1tWFp6ex2Q+ZPRfmbFIB06/KjKYO/2EEeqCLENVan83wD3jIeU9wMRgTqw
         eWhJutx+Enm2X518LuePS+GaXjH4IJ5vdoEb1u8Od96OeJFpRdg8SWED3c8fePtJkR7h
         9+ck2wb1unPwW3Cib3ZaJZZFctqSQ4HJyT8Y8Nin1TI383diMA8f7bahnYwyZLzUb06V
         XofqDdoyD5FunhNdFFrOO8MSS8arWqMXvKGpxbBRFziDx7UR4gYjoWQfp7jGivg7DwRl
         q/RemDi3AwRhkCmB+mpHEsrS44gVwdmpW9th3PtqKgcdehRWvwIIEzLWKEzTVPB4RZmV
         OIPQ==
X-Forwarded-Encrypted: i=1; AL+hErGle9rA8mia7wu3A7927BlLj4Ka87KS0cbV3le9KT+FwrIGlBLvBPHzcg7eRHGf5qAfo2He5O/vh+TnzA==@vger.kernel.org
X-Gm-Message-State: APuU4Z/td0bS4+X6q9Boj2cYvrGS+gUuDfBRnS47nZ7qhJne4CFn/LlN
	nFqk0hmAQRBsw88qnH4EU6zzSVPEo1qsdJD5RVvHK8Xya2JoW7r1PfBkDOSpXYi515m0lmRs+w5
	uvsPNzfqkX6SLyO+ZAxVwofwSzqnAb9JX51zNu6HXZTWfdHfDOUZr/Plmbmy2jHO7qw==
X-Gm-Gg: AZFdTZdE94BQqz2V+Y4nGSiYib42OSRpyLtDDHgQ2i8Dg7OxZZYSKi89ScUDTcMQcnF
	aY7Npml9nbJjB6UfOnR+jYlBKM3sVORLe9e4CF64lbORv6po1524ryjk0iMDUNsieh6q0j0itK0
	YgCO1HwBM3YvOayguTDTQKi869wMGdzKHCAP+wQOdc+sq9xgLHz6SyXboB9NUnKOK8ePbhgPLkR
	Mwpi+FqjBdcb53iJyb0eJFTCFqQrK0QShMY1CR83jCyHMHInkt3DVdIm6os30u1q5L3evcz9YAw
	Wi0ydeJ970WrEsqAzNB3V85+Fv1Rr2s8ISiYJZQmITBchC0cm80OXpvXT9HESjDrBI+6WPXXbnj
	SAARdV7mfyzobI1mJzfHLdxj1DGy7OgqTh+ffH8+py04+E+hgiFfRgv10O36ADtKC6mtQGQ==
X-Received: by 2002:a05:6123:424b:20b0:5c9:91ba:5d7a with SMTP id 71dfb90a1353d-5ee8adf2d02mr25521701e0c.1.1796129528217;
        Tue, 01 Dec 2026 04:52:08 -0800 (PST)
X-Received: by 2002:a05:6123:424b:20b0:5c9:91ba:5d7a with SMTP id 71dfb90a1353d-5ee8adf2d02mr25521672e0c.1.1796129527739;
        Tue, 01 Dec 2026 04:52:07 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513aea6e29sm1232693566b.43.2026.12.01.04.52.06
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 01 Dec 2026 04:52:07 -0800 (PST)
Message-ID: <bda97e0c-2fe8-449e-9c73-1951c03fcc13@oss.qualcomm.com>
Date: Tue, 1 Dec 2026 13:52:05 +0100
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
Subject: Re: [PATCH 2/7] arm64: dts: qcom: glymur-crd: enable WCD9378 headset
 codec
To: Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>,
        andersson@kernel.org, abel.vesa@linaro.org, robh@kernel.org,
        krzk+dt@kernel.org, conor+dt@kernel.org
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        alsa-devel@alsa-project.org, linux-sound@vger.kernel.org,
        linux-kernel@vger.kernel.org
References: <20261126183806.172485-1-srinivas.kandagatla@oss.qualcomm.com>
 <20261126183806.172485-3-srinivas.kandagatla@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261126183806.172485-3-srinivas.kandagatla@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-ORIG-GUID: 0qsJtVh-j7WlbyLVyVuzoMEEU2-XegxC
X-Authority-Analysis: v=2.4 cv=I8nw19gg c=1 sm=1 tr=0 ts=6b0ec2f8 cx=c_pps
 a=5HAIKLe1ejAbszaTRHs9Ug==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=EUspDBNiAAAA:8 a=DS-4lZ_gFZ0KjRYaRKEA:9 a=QEXdDO2ut3YA:10
 a=gYDTvv6II1OnSo0itH1n:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDA1MSBTYWx0ZWRfX/oGftjBKBjxx
 5llUIGttQWSAjL5pChbtGO/aMsBMdTRYHFmIzJeTHEyp4jNvlUh9a9f/HtvFMhKz9bTPPBXYR4w
 eMfNWPbOkguyIDD6fTb5gM5PJZQVsvOB9xarRP/tfh9KT7nfgjsu9uVT3qFJUoFwztIpNc3jAH9
 0CqOOIb4tfCJz3RJOvhZv7jq9CFpgpEGAcXFnI4N88tym/fVbsSaWU85xrxORgBKP8re37V5lBF
 25I6Lo9Vhv/GlixuMLHAVNxQ08b/9eKYLrgEJlplYTbB2cG6ad7ljgCVt0TQ7KNYWoxed7xYIA6
 +ftXIEz+7sYNuYhJzPDBXLj1kBDWiGPFQWQLcc+y+T11Jz419OQJxQ6dSTEXI9eBBNupriIbwyt
 xWi8ft7XgF2X4AijyZC1sAyfw8RXNplXhpdRwgQY+FOUhj9Livzxl/CIAZqi4BSlJsCVVU3eNwU
 OvcQfjvR1KR0s5nM2lA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDA1MSBTYWx0ZWRfX7slCCKOy1CHX
 EA3apX20MO/la99bT08y5hUYilteWdmJgKnD4tPOGNGs/JBl7xCNoKV5142OuwE9cCf/Ihybi6d
 Ul4sxJQDKUubylHD+x/ZmXtEXkMfpwQ=
X-Proofpoint-GUID: 0qsJtVh-j7WlbyLVyVuzoMEEU2-XegxC
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_02,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 bulkscore=0 priorityscore=1501 clxscore=1015 phishscore=0
 spamscore=0 impostorscore=0 lowpriorityscore=0 malwarescore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612010051

On 11/26/26 7:38 PM, Srinivas Kandagatla wrote:
> Enable the WCD9378 SDCA-compliant headset codec on SoundWire.  swr2
> is the SDCA primary and swr1 is a DATA-only multi-master dependent
> (lanes 2/3); the WCD Playback and WCD Capture DAI links run through
> the LPASS RX/TX macros.
> 
> Signed-off-by: Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>
> ---

[...]

> +		wcd-playback-dai-link {
> +			link-name = "WCD Playback";
> +
> +			cpu {
> +				sound-dai = <&q6apmbedai RX_CODEC_DMA_RX_0>;
> +			};
> +
> +			codec {
> +				sound-dai = <&wcd9378c 0>, <&swr2 0>, <&lpass_rxmacro 0>;
> +			};
> +
> +			platform {
> +				sound-dai = <&q6apm>;
> +			};
> +		};
> +
> +		wcd-capture-dai-link {
> +			link-name = "WCD Capture";

'c'apture < 'p'layback

[...]

> +&swr2 {
> +	qcom,multi-master-mode = "primary";
> +	qcom,multi-master-peer = <&swr1 5>;
> +	num-lanes = <2>;
> +
> +	status = "okay";
> +
> +	wcd9378c: codec@3,0 {
> +		compatible = "sdw20217011000";
> +		reg = <0 3>;

The unit address suggests <3 0>, but I assume 'reg' carries the
actually-correct value

> +
> +		pinctrl-names = "default";
> +		pinctrl-0 = <&wcd_default>;
> +
> +		qcom,sdca-compliant;
> +
> +		qcom,port-mapping = <2 2 3 4 5 6 7 8>;
> +
> +		reset-gpios = <&tlmm 191 GPIO_ACTIVE_LOW>;
> +
> +		vdd-buck-supply = <&vreg_l15b0>;
> +		vdd-rxtx-supply = <&vreg_l15b0>;
> +		vdd-io-supply = <&vreg_l18b0>;
> +		vdd-mic-bias-supply = <&vreg_bob1_e0>;
> +
> +		#sound-dai-cells = <1>;
> +	};
> +};
> +
>  &remoteproc_soccp {
>  	firmware-name = "qcom/glymur/soccp.mbn",
>  			"qcom/glymur/soccp_dtb.mbn";
> @@ -961,6 +1034,14 @@ wcn_wlan_bt_en: wcn-wlan-bt-en-state {
>  		bias-disable;
>  	};
>  
> +	wcd_default: wcd-reset-n-active-state {
> +		pins = "gpio191";
> +		function = "gpio";
> +		drive-strength = <16>;
> +		bias-disable;
> +		output-low;

Drop output-low, the driver will do this for you

Konrad

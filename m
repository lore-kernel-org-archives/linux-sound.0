Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796643956;
	b=Ebzf7Y/U23Bfc3a1L/5MW3yeYAsbwPxyo+Bde7zz3saSqgkmWT1L5OMXW/NLLQj1RIaS
	 3LJYE+Hr49a29Gzi3JaE9shwjDZBavg/rz59DKxAOypr1QxlRcj5UGpYxJMzVL+u9Pjyy
	 RfDlV8ShhLviQIrE21yFVCCf7bO5ye0xiUVMsWJjh7cu6d+zRA5S2Gp8FOFJk/fn5VRuH
	 SXcA4n7vLNCYNfDIqyj/VBfm9yWfQwmaybhr8IKGYkQLKhWzAyF0N+wi99uI0ky8OeLSr
	 0BfTgtL3Ui2O58dDpJdOJNe4KPQxfEhPslSWLJ9hqGvLGDJgig8icywYEkNzznEssOw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796643956;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=ma/Lu/oSAlHHEi1IDG61bflZP8Gyatf9b1HwLdWKi1c=;
	b=cfJQ2AeDEG6O3Pfj+YkboEinkZC6CAX4at99QOPHk99QYhIXx9TgkOHCnrThEcR/5WVo
	 C4hPIqpzYhdn1c3tZPh1PUZ65lpp8hJdCbu7psp8bmKL1I64xyaI714s0I7CN6EqzqONw
	 cZInjPs0pfpGh+yyRBE2Mq2dwlMZ1Shr8Jip7xzJ6LoXJm72K+4a3nZz5uE5weJYoQ+iN
	 FkLeqvS37KVaxzFkDjzBoSdEmsD/tB+f6WQsg460C0yG7RSoahFOTs994qfcA8CREf8DE
	 avYFX+7RjCk0QFlTH/4jyfuYnKpytO6XvYkjIuUiNkfHn8jvaa3q42lGuIIR6prI5qQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=agunZ8AP;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=PZ5uXIfQ;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8DF93606A321
	for <linux-sound@vger.kernel.org>; Mon,  7 Dec 2026 11:45:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8DF93606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=agunZ8AP;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=PZ5uXIfQ
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7AQARO2876659
	for <linux-sound@vger.kernel.org>; Mon, 7 Dec 2026 11:45:54 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	ma/Lu/oSAlHHEi1IDG61bflZP8Gyatf9b1HwLdWKi1c=; b=agunZ8APlWQEEKAE
	CXxO6ub/tzNlfHbih8+QnUlKxNgOMZFWPq185VuA69vW4EDMr2IWiQ2Spx2Tl3f/
	20NLQfe3DzUk+ywR26ab/MWaNTZtnJdI7XQcnPUKqiJs/9i/Rvc8U3rRbAE8ZzAq
	N2ID/0RxsoD+c1CADfvDaBDv7QobIgeAgXXwPltG27g/cKbMPqJ4K/Gt+9ZlPiZ3
	DagBKBdGkw3O+xYp1syDj+yfpxdCFZ6aQ07SwFu2meLwmccdiqyBDpiIqbPyRMJ4
	7as2yJQuBlxj7mJTMZiGYl9Z0COuRCtfJdFjEQLPiBbExcpix0Rb4hwpgv98UImK
	TUCGzA==
Received: from mail-qt1-f197.google.com (mail-qt1-f197.google.com [209.85.160.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jdtau8f0h-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-sound@vger.kernel.org>; Mon, 07 Dec 2026 11:45:54 +0000 (GMT)
Received: by mail-qt1-f197.google.com with SMTP id d75a77b69052e-530cd3dff25so5217771cf.0
        for <linux-sound@vger.kernel.org>; Mon, 07 Dec 2026 03:45:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796643954; x=1797248754; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ma/Lu/oSAlHHEi1IDG61bflZP8Gyatf9b1HwLdWKi1c=;
        b=PZ5uXIfQRVZpFT6vew+9tQe7k6xkY8TFttA8Bx6tjzDwg3/rVt57EPioPzmTidEbb0
         INmnW3pk5U1gkFHD9EN+0ZLz94vGm54Chymxc/uDrXuRNSpDvuRykcg+wKyxMxcS59rk
         RVln8AYftHMThl4mPyVwn3q9izM7ceGpCQJKhlmN8wbz6wq5lLOhbZ50M+Elaj7G1Pqq
         vfVvoWkzxDMx/ZyECd6TNELdbjsANUZrPDivocFPYf/k0WznBNz96HkubFacELpuTwKy
         Dvy5Eq8u8vwL+mkkFOhrgMD569IZ3olxSWBo8Wmb189JhHCbZPj2E5RbKLVTzCQwIRrS
         gKsw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796643954; x=1797248754;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ma/Lu/oSAlHHEi1IDG61bflZP8Gyatf9b1HwLdWKi1c=;
        b=sO80zOIIECrOtsHrq7vTCx4x6/f46uN/Fhyf9MPINb9IgpynNvhZnvN+FA1Zu+n2sM
         JLwz3S3C73PV3xZu+J1pyI1Ot+L42s6tB6Gfj5U1FY8YZM+zc1E4Pn4fK3XL0AoMH6VE
         3CvIDPQZahwEfzWcMkNfubOpQPqcrcEOdCnOpjv3w99Ssvbubb/+3p11W8TzhVyrNaLQ
         mkHBUpf1o7UTr8lHrrlbvJPHhb2gjOZy5v4/NXrNIMdlS4e+mT3N785qLy7s0XkBNipj
         /MOU6uX1yoOLkDLOZx3YPlc01agRFFUPM4x7GAzvVlJunLwIyUnbgpouaCNDkiX0Lh32
         i4gA==
X-Forwarded-Encrypted: i=1; AL+hErFXU3iKIjOiVZvpbTrRbIFcmjyeLaRv0WRp2NQSkH1I8RyfrmD6As/ynK2b4gdjjQIT11fpWA5Q1Bu91A==@vger.kernel.org
X-Gm-Message-State: APuU4Z/xaXubEsy+9LBz3gcy+84VBXl1U+2K8VXMD91pYjvQz08nFcTG
	ENEREl4lyZayaLmUGQaSuHLl3vCZzE4bES5fAQWnASlQ24DBcrNEWFFog3FTL1cHiT1gKnIMOkc
	LO0mADs6fT6qNA8UOK9Y50l1/XuiXy2NEwFJ4jgybffssqOZbYRB7AzRJbvI8aMocFq515JKWEQ
	==
X-Gm-Gg: AZFdTZcgehNnHEn8rXJEYNc+2K3dQzc5ATrEYI8bAUdWHnODUFznM7zd2S6EvYDSv3y
	KNiqX10RbVPWkViO5B39M9btrzpWexhf0BM8gOrxpJ54menni8VFcc/S3IZrkGMRnECSC86hJwf
	LJCvSDuby7STlpeOn/D/9mxajJcciSKqo2Q4Zu39+x9F/qNlmU8LwUXeExB895AITwZEHUR4b7D
	W3tI/E5oRZUY94TyFe8BKjvc/Qm8HOkonEMycq5U73MvUgtZqwmM07ruwFr8G2mPn9FU7827LjC
	ZK2l5aQck8FNhlIhzIs+C+9MgrWR7CSU1U83PsFThlyZDLnhjttqDFL6ZJ20wKktxtZfqLBVO0F
	UMQ95iRL758BnB9KSlv/989osGpV20wk5U5LNz1KwXmG8wVE3weoRHIOjwZL6/DTrAYBVoQ==
X-Received: by 2002:ac8:6891:0:b0:54d:2f0d:a83f with SMTP id d75a77b69052e-55e460abd90mr115266451cf.3.1796643953876;
        Mon, 07 Dec 2026 03:45:53 -0800 (PST)
X-Received: by 2002:ac8:6891:0:b0:54d:2f0d:a83f with SMTP id d75a77b69052e-55e460abd90mr115266091cf.3.1796643953372;
        Mon, 07 Dec 2026 03:45:53 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c525b3ffe0dsm415297366b.51.2026.12.07.03.45.51
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 07 Dec 2026 03:45:52 -0800 (PST)
Message-ID: <5c732d8e-04a1-4127-9e34-1ed2a48e4ac7@oss.qualcomm.com>
Date: Mon, 7 Dec 2026 12:45:50 +0100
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
Subject: Re: [PATCH 1/2] arm64: dts: qcom: sc8180x: add SLIMbus controller and
 BAM DMA nodes
To: robertijtsma@gmail.com, Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-sound@vger.kernel.org, Srinivas Kandagatla <srini@kernel.org>
References: <20261207-sc8180x-audio-dts-v1-0-cfdf058c6e54@gmail.com>
 <20261207-sc8180x-audio-dts-v1-1-cfdf058c6e54@gmail.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261207-sc8180x-audio-dts-v1-1-cfdf058c6e54@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDAzNiBTYWx0ZWRfX4NG6pqnhDHIu
 dun0QBE3QmqQV5Liwd348tCz/2p8wSLTgs6VG64DZtUoh6n+a2ACEvZrUXIe7PSjjmaVSgbU4Jo
 NhddKJldmLXN/kyYCMVtN/JNAwC32c4=
X-Proofpoint-ORIG-GUID: XxnkvgYjx3ezXNPi_7O0M9pzjcHkkwtT
X-Proofpoint-GUID: XxnkvgYjx3ezXNPi_7O0M9pzjcHkkwtT
X-Authority-Analysis: v=2.4 cv=HtbjiETS c=1 sm=1 tr=0 ts=6b169c72 cx=c_pps
 a=EVbN6Ke/fEF3bsl7X48z0g==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=pGLkceISAAAA:8 a=MCS1H97H-hn3gISNR_sA:9 a=QEXdDO2ut3YA:10
 a=a_PwQJl-kcHnX1M80qC6:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDAzNiBTYWx0ZWRfXzb+AdBaPKAzP
 hAu/azp5avfwIwprekR9oJaTXz57Gqmqr1hoF6hl1FuJHD0s5qMa6gUhgj8wYXGCz+IMmS4KgKc
 TNbmu5JXjMy2TzCSJ7URDX4arDnZd54jO9yEHFATOrg1wX1ycfSBRDTWyS62N6hOorxD76JPk1v
 /QTEiIIhKombcY33SOEcZmcw1gwvxrBWXICCfeWZJPiQ86yYfRDPxdbF/WArQFz6T0521SYxtyz
 4mOVOTuxfdzF3vwE/LGhvHMgXrOf9hQfKHxwaSzF0WZBh2R09VLkRZNFIPmtljtrDkuPlR2DtWB
 X4c/a40UPzRaYQwetoX3eEFINM6FghvH2f3M/3egFmS5n0OBzH0DRV3amYkdTZ954dHW4sM3CDA
 fZcs2Pw9Xkq54RgDOTqao/3UcYeGCXocViuWBvFHh3FUOz6o+xZ2vcIryL6zKNnj0t7UlII7VJO
 BWfiOIC5LVpCt3j5vZw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_03,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 clxscore=1015 impostorscore=0 suspectscore=0 lowpriorityscore=0
 priorityscore=1501 bulkscore=0 spamscore=0 phishscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612070036

On 12/7/26 9:27 AM, Robert Ijtsma via B4 Relay wrote:
> From: Robert Ijtsma <robertijtsma@gmail.com>
> 
> Add the LPASS SLIMbus NGD v2.1.0 controller (slim at 0x171c0000) and its
> companion remotely controlled BAM DMA controller (slimbam at 0x17184000)
> to sc8180x.dtsi, disabled by default for board-level opt-in.
> 
> On SC8180X boards such as the Microsoft Surface Pro X, SLIMbus connects
> the WCD934x audio codec (and downstream SoundWire WSA881x speaker
> amplifiers) to the ADSP.
> 
> Signed-off-by: Robert Ijtsma <robertijtsma@gmail.com>
> ---
>  arch/arm64/boot/dts/qcom/sc8180x.dtsi | 25 +++++++++++++++++++++++++
>  1 file changed, 25 insertions(+)
> 
> diff --git a/arch/arm64/boot/dts/qcom/sc8180x.dtsi b/arch/arm64/boot/dts/qcom/sc8180x.dtsi
> index a85e3211958d..aa991b026f08 100644
> --- a/arch/arm64/boot/dts/qcom/sc8180x.dtsi
> +++ b/arch/arm64/boot/dts/qcom/sc8180x.dtsi
> @@ -3730,6 +3730,31 @@ apps_smmu: iommu@15000000 {
>  			dma-coherent;
>  		};
>  
> +		slimbam: dma-controller@17184000 {
> +			compatible = "qcom,bam-v1.7.4", "qcom,bam-v1.7.0";
> +			reg = <0x0 0x17184000 0x0 0x2c000>;
> +			interrupts = <GIC_SPI 164 IRQ_TYPE_LEVEL_HIGH>;
> +			#dma-cells = <1>;
> +			qcom,controlled-remotely;
> +			num-channels = <31>;

Please read back base+0x1008 at runtime (BAM_NUM_PIPES)

If it reads back as nonzero, we can drop this property I think

Konrad

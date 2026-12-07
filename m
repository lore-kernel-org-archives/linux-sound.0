Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796643841;
	b=nVCkWBVonuVtvYh4JEs3r/cIF84ewS9iAb7OC+615/OP48z+R/ewjLN7I1sUjjXezSiY
	 /sbBtLNHr8wbCxCWJfyLH5aFoRcMdrscXZAk4uMW6IiVyRtT7AwtR67lXElbKcdNqkvrn
	 qJwoSX5K554sVfeUgoN5yQlZZxYW/q+sYHw2/WO0ZSRUdQWJHt7Xc0g8kO6Kt7GIXsuKJ
	 bCAtlzOYb21XFWZ0HqFoYzEbtl8hAjSiAH0D/4Yvsu7C8QaAles8AZ/U6LG/748EMIeNN
	 xgrYwT+WbJ/o34ig/YGENpLWmGFRCdG+qqIVRk3gttmS1+MCtnPaEMB9W6XL3ay1u8w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796643841;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=BVXk+x8LZjvky2a6s98GmDyf1hknk8RhRiw5bi5g6ls=;
	b=vTrKiUkXI3RnMexzcLSzvHCFdgZ6NgCl6fexOcYhumxTDfeWNha4suLrAf+ylJc8qLyR
	 /5ucmwJHX6S0GPeHSvCnyHBM8300wzxIdwmoxGlxE+v8ZJ2Fmmiu/BeN59TD8VffEEtc3
	 OerUU9uGUD2Cfr26w6+LzyE8xDTFMRYrufgK9YijzG2QmgaEcXpdE25bnT+CQBC/YP+lG
	 emHpcNoWsdZNL/MGDLV50rPl6tHd0Vrw3FS+ZRha6Ne7HoQYVhOgIfHZhtWqpljZW7E29
	 lcDihMIQbCx3MyRqJZmbDFoomrhIqWx1tWIqxj8pCboROjJag/8RTm53yVhcByyS7QA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=X328Go+5;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=gCZNZPmx;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B2D6B606A31D
	for <linux-sound@vger.kernel.org>; Mon,  7 Dec 2026 11:44:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B2D6B606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=X328Go+5;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=gCZNZPmx
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7APpsw069097
	for <linux-sound@vger.kernel.org>; Mon, 7 Dec 2026 11:44:00 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	BVXk+x8LZjvky2a6s98GmDyf1hknk8RhRiw5bi5g6ls=; b=X328Go+5KpTxBDGO
	NKKL5ORY6SW907dJeQKCMFAt9LtmPOo9W0m1WR7pO8Ed9+j9T/3yDRTbwX/57uaP
	nx7ObPs2/TF9/kd5+KQSo215hGncxHUKKD554kd4b1QjVby1wwHj3dba9p+6Apbj
	5Th1eylXYFIrkDq1oeSygudvSni1oCdGhu4YSth94TUOUZQ/KTDPZLq8ZplSHq4W
	XbO8gGOllV5C7yAC9uzMcRrf5UIwfGfLXei7hsnJKSFCvhcCWRqsHKkny1K3vlUB
	gblrStU6hOwMovqykiVzGfCifE96QoOxFcAQxZbzJGNvhLiDvQFUh7wsvGxsUcQ4
	pAB2bA==
Received: from mail-qv1-f69.google.com (mail-qv1-f69.google.com [209.85.219.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jdst8gkjk-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-sound@vger.kernel.org>; Mon, 07 Dec 2026 11:43:59 +0000 (GMT)
Received: by mail-qv1-f69.google.com with SMTP id 6a1803df08f44-920fc1d3ee1so5361986d6.1
        for <linux-sound@vger.kernel.org>; Mon, 07 Dec 2026 03:43:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796643839; x=1797248639; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=BVXk+x8LZjvky2a6s98GmDyf1hknk8RhRiw5bi5g6ls=;
        b=gCZNZPmxc/PCZIEJ7tN74ssUC7xBaZxD5YS521LjehZzJxopJl4FXu4rhh4IDwuSO8
         6+tNNMqxY6/z4Car1m+IXJVPsfSN0FBgahSeSuZNaFnTDHlul6Q8nXKmrnRAjHuVJDyV
         1YcO8nhR8y5+ypTsdJmrih+bpQktxiEt4wKZ04gyddcQC7WvKcp0JKZ15XiwKo7eCwHt
         BxxG34Y8/4ptgiFyLSq6955TgaG5ygD4/3W1CyQWAXlyMPZG1GlGkce8qy6/LQKBU44v
         AMGyj8PeIh+hWfc71+/tWFDk2FmjrdVO6VoVHX2bOAVCwfX3oRcS93gX7gBG8NNfHjHj
         WSUg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796643839; x=1797248639;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=BVXk+x8LZjvky2a6s98GmDyf1hknk8RhRiw5bi5g6ls=;
        b=NQiCvhZnP65+x39tz9tmsYcYZN1aRU7aL95KjD6XLpnY8VBv0Ofnqj8dk5TIyT+KWo
         hAHPPK4DGdvJqmTla/iYgNgLfIUFCmNHJzvvIMLrDJFrctbGShSnacvEbdlb/qUCGx/Q
         8WQa44x9sOuj1JNPhpYcFThbNhjLFNe6TG7PwVdByFELYqPghlqt4o/fermUid5ZOqo4
         5XVqQo7aBsTnv1mL5JRRB8VaYHocg1MpTHCIdBg0/d/91ItHIDqacMj0BdlOKW4tspYo
         PomdMgFzrOhbp+mRcn9LBzlB5MiG/m8Ly1kX8Wqj1pBoQdfT0pbcui+bEB7+fG5CquJy
         +zSQ==
X-Forwarded-Encrypted: i=1; AL+hErEGqeB0wz5nPjDKyDUQk9DCwXkXJUkcnbJ/CBvpXDVyZjLWpy+Cqh1kT9y+gy41ZFllmT/KBHvpo8P2Vw==@vger.kernel.org
X-Gm-Message-State: AB4q+uG7lFfG8HUd8LCRyBHuPiGPYFVTW0KFzDX8jWz7NP/ALKrYP1XS
	KUjqiKSAdv299VDhYfSGjP36kTKD1zCXAzmCTKNJqH/gsRj+eI5+KPf4B+CUb4tgsW5bOw3fKQP
	IS/yMmazNmhHNzo+FHmWXWlEf0C7KfqxxC2844G7EA4jtl6c8Rz1SUYOmnyvp7CfKHw==
X-Gm-Gg: AZFdTZeLqZbo7bto2JN1NPnhOW2kRL4lix5qWpRcFQediKSYrt22fs5WIUPTIv/E6W6
	nn9vsupvDxVjQHTzZDHFvchfzZ2bPsrCDXYsaPCTYV7GmTFQ3PUabN9DQu6xOM68/VKJNw5HxTd
	SGzu5yyrdhqL+mJJtz1KMcNDwI1C+0SrBFXeN5iqtZHF92dj5SeHcERjqoMn8BlB/BHP6eARvB9
	tI0pQc9uTJhdbIpWfPry5O9cYk/tHREAglBur46rX34udDRfovRgCnUq1mDYCdb66z3fE0G1Bck
	n3vzrnoMqdhEl+n4ipg1yG2reZ/7aJniEme8GiaP4K+petg0YX6HK88V1bnzKLqx7sOgywPsNkD
	Ujy0QuP89lNILEBZzqNVBwx7ihPZ3SpxXem4vTyi1drJG9ugrjJYUkjb+QNk9TQwJrCorpw==
X-Received: by 2002:a05:6214:5682:b0:921:e1b1:77cb with SMTP id 6a1803df08f44-921efb9b07fmr157118476d6.0.1796643838926;
        Mon, 07 Dec 2026 03:43:58 -0800 (PST)
X-Received: by 2002:a05:6214:5682:b0:921:e1b1:77cb with SMTP id 6a1803df08f44-921efb9b07fmr157117876d6.0.1796643838252;
        Mon, 07 Dec 2026 03:43:58 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c525b2b75fdsm426669766b.3.2026.12.07.03.43.56
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 07 Dec 2026 03:43:57 -0800 (PST)
Message-ID: <eb5768c6-592e-4876-b938-782d0a38d518@oss.qualcomm.com>
Date: Mon, 7 Dec 2026 12:43:55 +0100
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
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDAzNiBTYWx0ZWRfX9nXWi0coZRt7
 BeiXIQW9Pb3L8pxb2nzA8n8msadjIEO2bosjsv+VpaDl1SFtqKcZYWvHd1wcfibQMAxDwFweeJt
 IuxpZHwVPcjE9Y88DkUs9fI0zJV6ScY=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDAzNiBTYWx0ZWRfX5gz1Wp0b8QZH
 dyjwzMlAx1tD4/GJPLUNX96UEVluH2R1ap5UQ+iOgMHNbIx3oTKkV63bC+nLDPxN6I0Lxt9G9XB
 Taz1/LRRjWvvBmq/rb03AFLIOZkwWlQzuxugUqopQSZZna+gXgf74PhO/0FZwI7XECa0X0TNnKU
 cZnAN7hHiqkT1n9GSbnjuAvXL1fD7nRo0ln5Wdm/uRdkRB5P/jbSH04PyIBgIaT4URGBzLQAXDE
 Bso+PN6KA7FzG6t+t/WoM1rdGNW97YWy8iydcjBTb1CpCUN/1zWsh+56pQBirPlvPhKDlv8DinQ
 3qmDheeWtLWE9ZLNcwq/1DH/qFRBANHqCuWlSrU67t0EMOPu3wbGC6QLkwwoakoghVfZafzHDWa
 Kft4OPud1y0rAuWumreWWTDoyJ+VUgTqAlwDL4iNR4WAl8uxfvYsrap4MBraMEJyTpK1BGCIaRy
 dQmz0cg9ND/Jhe9Xm6Q==
X-Proofpoint-GUID: 89ZkSZlAr_oom57cW-ANWZDmCV5yfvLY
X-Authority-Analysis: v=2.4 cv=Mt/HeGae c=1 sm=1 tr=0 ts=6b169bff cx=c_pps
 a=wEM5vcRIz55oU/E2lInRtA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=pGLkceISAAAA:8 a=MCS1H97H-hn3gISNR_sA:9 a=QEXdDO2ut3YA:10
 a=OIgjcC2v60KrkQgK7BGD:22
X-Proofpoint-ORIG-GUID: 89ZkSZlAr_oom57cW-ANWZDmCV5yfvLY
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_03,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 malwarescore=0 impostorscore=0 adultscore=0 suspectscore=0
 bulkscore=0 lowpriorityscore=0 clxscore=1015 priorityscore=1501 phishscore=0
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
> +			qcom,ee = <1>;
> +			qcom,num-ees = <2>;
> +			iommus = <&apps_smmu 0x1b46 0x0>;
> +			status = "disabled";
> +		};
> +
> +		slim: slim-ngd@171c0000 {
> +			compatible = "qcom,slim-ngd-v2.1.0";
> +			reg = <0x0 0x171c0000 0x0 0x2c000>;
> +			interrupts = <GIC_SPI 163 IRQ_TYPE_LEVEL_HIGH>;
> +			dmas = <&slimbam 3>, <&slimbam 4>;
> +			dma-names = "rx", "tx";
> +			iommus = <&apps_smmu 0x1b46 0x0>;

The sid mask / 2nd cell should be 0x8 (for both)

Konrad

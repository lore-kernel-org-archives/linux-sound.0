Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796203904;
	b=lPUMfGGjnYZaX5An33TLucnLbQ0dqjmyjTCTTeV4NBJyssfMqRqEbqZFKk8Zlbp83ab4
	 goLoOi0ZEId7EdllN4ovODbq1Y/ujVrFWFrUTlSJLpM7i+Y5n81MsY9VT3Dion4iD4zk7
	 gsc9j41EIgx1KV5lqqdU4kWXtxo2seY31X098iyIOxUY91B9QEjqszj7V34LDvXPofb4x
	 JAq5Q0fMO+nQSHpoYvT/XtOQNCwFGHt8k4nJh99nPvaeGH1TWkVKqJrf/bmUKZrqLwX8l
	 4V9olvG5VLjBbW5WFhUCW2OhOr4NOOQic8FOKbokjZBqfWec4OlGiaemEbhqk9mMavQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796203904;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=H7Z1sHQXruMpsH8+2lYlyAhkxqIp8O6t8JlX1H2PMMg=;
	b=snfgJjHJuxRVWi17gJanj3NyG/PsMkUkF/vemeAMTlLO/HzOe2ovnTLbh2QqT4k1g3Tr
	 LtrsFFsYTM/bwjS1uG9u+y5wF34DzR5rFLeu9FTlDxL86tdFgVT1x+9S1BRvVuYy7WOs9
	 IvDU0r4tVUA8flqHx47fTR8sCa/LydWxk2AbRxAvfY923c7zqbEck40K1P5QL/remPPeu
	 +yZQmScV8ZfIbvZ0frFRyaut/Lxfu9k/32IgteSOOmmA/PEuB0+tJ5N1NHZMmErMCk8A8
	 Ju+HPtXDBv/JWhOkcgrU/IpmBsHmB1/RCUqbcxHg5dOGrNRLoXUh9aJcl5gIpf9jz6A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="QQAe0/Tg";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="C/88HpUr";
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3220D606A32A
	for <linux-sound@vger.kernel.org>; Wed,  2 Dec 2026 09:31:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3220D606A32A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=QQAe0/Tg;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=C/88HpUr
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B26pLbV3193155
	for <linux-sound@vger.kernel.org>; Wed, 2 Dec 2026 09:31:42 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	H7Z1sHQXruMpsH8+2lYlyAhkxqIp8O6t8JlX1H2PMMg=; b=QQAe0/TgvNbZNRH7
	MStMkO0BBY1dHgMV7vAFHQC4jIiJDUW9o3OewKFKP0xHgsIOHVyHc2pZgIG/8HDK
	YfZLZ437iB3JznR6U7Nah2l06esY6GPwi/la8CwyT7frURBw/b3jiDZn8+fc1FXw
	SDfdo/ewuvQ6Aa8fCFSeyCECKWKcb5D49KcgDyb5vOzNTYZN2NC/OGszs41BXCph
	fhBfiicLY/Ivqp4z1oxL1f5QoV1iapNQH2RonSG10wklhmJpDhZAYsK6BhFMtbtW
	ffHREb3MbhMpgevYyQxI7LpIrO5Q8gsXpXmkJvVHvYLoTOWrqMcIjOxiBplfeqNk
	OeHI5Q==
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com [209.85.222.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4ja4m92v5s-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-sound@vger.kernel.org>; Wed, 02 Dec 2026 09:31:42 +0000 (GMT)
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-943fffbc5dbso108058885a.0
        for <linux-sound@vger.kernel.org>; Wed, 02 Dec 2026 01:31:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796203901; x=1796808701; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=H7Z1sHQXruMpsH8+2lYlyAhkxqIp8O6t8JlX1H2PMMg=;
        b=C/88HpUryykhNI8fvugtiDIfdCSUvH9TVdoTOwouoi0MqzYdA2AbXunkoYcyk9iHIq
         xCckcX0ktNBRawCuYVCYSMzaUIkAEeGQkxuSMKdQi4DWAANXzncgwMukS7p9rUgHXKXs
         Eyvrf2CcqkeiWImsmkqfWHE0ci4dZWIoCLfhB4GRxMr18pCU4vn9blrpLZkL2pS6fZZu
         AZxRCdlyVV/s5LP+DZSGCMkQLWdJ6dH6YldW/tK4MFjQtVR2mZYNviiO75mShuRXU4ax
         irYKZxIq/ZOGlAzSIoP8LbeJEliEL/+dKVVM6mQ7atv+Hal+MHv7ym2tHdLg0VgLTziP
         7YoA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796203901; x=1796808701;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=H7Z1sHQXruMpsH8+2lYlyAhkxqIp8O6t8JlX1H2PMMg=;
        b=h8lcNeEor937GuBoLif82W6yjfmk163hsNUoWfWSy0D6Ry3a03A54rtMo6teozU7U8
         J7huOcYj8kNj7LUoQSA4bwIG2bJBbeZj6Va9VRTXk1LJSRBGrbs+JtRrQtZiyxVvTWfn
         8cQ3C01xGGLl+o3hBxZgtT6aiD5yKu78cDEfYRjwlfBruPXT6eq08+ZYx6AkG6fLumcD
         QgXVLzs8BkruGAuiQL9WLbl5Dki7ilBXG+7UYAJMbI6Mvjy8/1gSRnRf6iKKtDIAFNfD
         asg0nLYvo+eBoI3k147ru4NWJvBCIlcmcOaikdfINptr+x0lrxPTZTH7vCnx9S9wSeTt
         MgHA==
X-Forwarded-Encrypted: i=1; AL+hErEuICzPQBpv9+68qkxsSEWojl6mIdYy8tshcaiYh5HoqRROGx+7QTrcVLTxpsHiQNnpQ6U1364XFu8h2Q==@vger.kernel.org
X-Gm-Message-State: APuU4Z+JhvzHVnDCi6gEubBmFcToG4zQ3O5B6pfqVj17nR6EjtL/Pne4
	hta3kfAhemVKUOqZpINWyzZbwZkl0nMrXqVp9Mfd98ks1a4aWf8zvwtTKeDav7dnPsc05deLqtR
	LV36+Lri30BMS1NXDJdwuoUShpqY/j40rzG7HTbxOIqyDLBmqosVl4/VhyhuTQjYqww==
X-Gm-Gg: AZFdTZdtXeLO5Z98rCuS6SrRK765p+iL6/nhHyFC2frscYDyuABqMJltbZDEoijbvqy
	ZZ1LWOMnAqTfQoQ6JE0JgjKTy6AzsbthHasdf7LrUzoC2K9fgnQmovimqpIEgIF1t/7ub1wv01j
	RypOPSxd2d/ehhip/pEtbcszZrKfsiPcK4E7Q2IxhJE0+7nCdMAdums5XoZLNeaPjsCQ/RtMvw+
	IzblAh/qnIRjwwE3uhuB1UkExh5Aq4mMBuubT3VpxMC0NOEOer3d4B1wilJ48ExZ3ZVq7Fn0dcO
	LhQG6N3Mu0v12LJ5MioKiZhmveuPwtruyH40i/GJA6o3J0/aD9denoDZWna9FnlfV21QGIxyOgd
	Xez5a16rplBBxdt2lXg32lwdrySKqxrWlSYSq7UE7XYfOdRHn2glCl9rHuubZSQaajLCYPg==
X-Received: by 2002:a05:620a:8f0e:b0:949:95d6:4038 with SMTP id af79cd13be357-949bab34d21mr6234449685a.5.1796203901393;
        Wed, 02 Dec 2026 01:31:41 -0800 (PST)
X-Received: by 2002:a05:620a:8f0e:b0:949:95d6:4038 with SMTP id af79cd13be357-949bab34d21mr6234444585a.5.1796203900968;
        Wed, 02 Dec 2026 01:31:40 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c51fcffdcf0sm349959166b.26.2026.12.02.01.31.36
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 02 Dec 2026 01:31:40 -0800 (PST)
Message-ID: <4d876f7c-7e66-48e6-ad72-8ad858070560@oss.qualcomm.com>
Date: Wed, 2 Dec 2026 10:31:36 +0100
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
Subject: Re: [PATCH v4 24/24] arm64: dts: qcom: x1e78100-t14s: add WSA speaker
 protection VI feedback
To: Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>,
        Mark Brown <broonie@kernel.org>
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
        Shuah Khan
 <skhan@linuxfoundation.org>, linux-sound@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        alsa-devel@alsa-project.org, linux-doc@vger.kernel.org,
        linux-kernel@vger.kernel.org, Abel Vesa <abel.vesa@oss.qualcomm.com>
References: <20261201124753.196748-1-srinivas.kandagatla@oss.qualcomm.com>
 <20261201124753.196748-25-srinivas.kandagatla@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261201124753.196748-25-srinivas.kandagatla@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDAzNyBTYWx0ZWRfX3P/FXkzFLQC1
 vtOAfCmk4nnNOej4Y2nTu1EF/Ra7gEkrgox33jcvsBmSFt5Zged7WlAj2GeoXWFzoDMqFf2J3j2
 S0aj8VL2BtWkmJ6uTFPIhS2xrKDD34x1RjfQDdicA46BEAIYpHwjnz/9t+FrbAJb/gWS6anGZN3
 M+KFX7LgGOa1LYsemqKKBzXSTcN6t70cRlREQsRgm6nYTUIB9WsZxwSfpVmMKYBT2GP73FjmQfO
 pOMTKIn11tim+1gPdGNnq+yI2hOA2cUSa7e/FDMnoWoVVwyNyPYgVHnXBScETpEM2UUGKpn4Zs0
 xlCEvffEkPoG8SeMlZXnhQ+5G9LR7U+wYu7P2VG0RXceBb9efLMNvORWKIT1FVWlcpQVRqE7T9g
 63/Juqt+DNbolX2OKfXf4P4mauT6mA61/OdfDtQtR8EUzKf5vBEfk71MK8ru73mtXAhCGwy8x71
 W5zC2tj+wQ4SX33KKzA==
X-Authority-Analysis: v=2.4 cv=S/ZMU4sP c=1 sm=1 tr=0 ts=6b0fe57e cx=c_pps
 a=hnmNkyzTK/kJ09Xio7VxxA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=EUspDBNiAAAA:8 a=7ERdoP64vwSu8KGZOMAA:9 a=QEXdDO2ut3YA:10
 a=PEH46H7Ffwr30OY-TuGO:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDAzNyBTYWx0ZWRfX62QX/se7zM9v
 LRiTPfnSmCNz3oBOz0CqKMVLQBlrvKAoACi54hgdfNI9Yq3oF7YNkh2HI+CiXotF6DVMbo36Qvp
 yxOrZcu48GbrLan6YQu02+nLcSGsyVo=
X-Proofpoint-ORIG-GUID: mB64Kcs9HVICoS4NDmkchQfsPl7wdqy9
X-Proofpoint-GUID: mB64Kcs9HVICoS4NDmkchQfsPl7wdqy9
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_02,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 impostorscore=0 suspectscore=0 lowpriorityscore=0
 bulkscore=0 spamscore=0 malwarescore=0 phishscore=0 clxscore=1015
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612020037

On 12/1/26 1:47 PM, Srinivas Kandagatla wrote:
> Add the V/I sense DAIs of the two WSA8845 speakers, the SoundWire VI
> ports and the WSA macro VI capture DAI to the WSA Playback link, for
> speaker protection. The speakers now expose two DAIs, so give them a
> '#sound-dai-cells' of 1 and address the playback DAI explicitly.
> 
> The VI sense master ports (10 and 11) are picked up from the VISENSE
> slot of the per-speaker qcom,port-mapping, which differs from the
> mahua-t14s Gen 7 layout (12/13).
> 
> Signed-off-by: Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>
> Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
> ---
>  .../qcom/x1e78100-lenovo-thinkpad-t14s.dtsi    | 18 +++++++++++++++---
>  1 file changed, 15 insertions(+), 3 deletions(-)
> 
> diff --git a/arch/arm64/boot/dts/qcom/x1e78100-lenovo-thinkpad-t14s.dtsi b/arch/arm64/boot/dts/qcom/x1e78100-lenovo-thinkpad-t14s.dtsi
> index 93c7e3a02041..c5fb20ef9f1c 100644
> --- a/arch/arm64/boot/dts/qcom/x1e78100-lenovo-thinkpad-t14s.dtsi
> +++ b/arch/arm64/boot/dts/qcom/x1e78100-lenovo-thinkpad-t14s.dtsi
> @@ -477,8 +477,20 @@ cpu {
>  				sound-dai = <&q6apmbedai WSA_CODEC_DMA_RX_0>;
>  			};
>  
> +			/*
> +			 * WSA SPKR playback-side codec DAIs plus the WSA
> +			 * speaker-protection VI capture-side DAIs. One MM1
> +			 * playback open brings up both chains via the
> +			 * machine driver's multi_direction_codecs flag;
> +			 * the SP<->SP_VI control link in the tplg handles
> +			 * the DSP-side pairing.
> +			 */

Other DTs didn't get this comment, so I think we could shed
it from here as well

Konrad

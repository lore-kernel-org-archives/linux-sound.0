Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796108054;
	b=jujhNstxdD580wVKojRc4DwBAhlNfiI8p30E7S55u8o2SzdML/lE+H9oU0gEorhpQUQW
	 xYoBEfTHs0UjfMpTf7ze4swLaKHGekxLv20u/wPCMoo0mwxAFZErm+ryFBnBqT2tFAoyE
	 cwydT0CNjM1Goo4nyzbyQtAKHHeKP9daio87RRpfOBMCO2MnD9x2WiVqIegUjBjFf5WTw
	 fQpgq8nUd9UMaze/DRoq8IOrmuduyCyRJG/ZudIpJQAHwILq3ELD3TwWpVnTyoeRtSIBU
	 WG2VgoiA52HC+NzxkvJ/IK2AlJDhTYfL7CdMpypH8o1W53sBLzAzRNXyJ0cXJ8caosw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796108054;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=XoJl7C0e+awMhVFSM/5EhT+78+oLOmE1KYE22dM8xrg=;
	b=4YF4qVkVtBkHtHv3sz5HWJfS7GWAvNEemquB3dQ0j8zDuYkIH8AAC5lFHVG8E9oZeKt2
	 TG3OGZTLc244SY4rrpRspTUXD6mV4X8n4bWBBsDeKz6mwQ8id5JX0izDTtmXcGsGnEDbY
	 9u8FukcG1qtXOyYHqUnSzVDGS5wDO/E0QcoOtlN3wB3EJV5SJsLeYultLjCrrFiJbsd2m
	 jURQ+mLZ/OrCSiwyY9CUB0fQ0u0rjs3u4fQIXIhyi2TkGUHNmC2zdBXb6pcRDxYpUWTza
	 vH7BDjDNKyr9vfSh71Mwb0QyvzJcFK462Zc7inOVTlyCcCIvN+OrolcgSS8j28o3mQg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=cXjaf5bQ;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=CzNTw74A;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8FD76606A33F
	for <linux-sound@vger.kernel.org>; Tue,  1 Dec 2026 06:54:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8FD76606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=cXjaf5bQ;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=CzNTw74A
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B12LURv1946705
	for <linux-sound@vger.kernel.org>; Tue, 1 Dec 2026 06:54:12 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	XoJl7C0e+awMhVFSM/5EhT+78+oLOmE1KYE22dM8xrg=; b=cXjaf5bQ6VpG5Xay
	klqZ1Yri489NAMl30ynKanUX6evUlfjztSgEFH9/iSVqeKqWsY4x/CA5c7wvHguX
	O4YgK5tHm1uJSg90HfbHs3jjFnGm0jwVGMDuwQoXZzR7YkA61jX5kzwPLu/VQewC
	3eFCRpudMWKQMkQZ69yLo2tfb98KFmDHvEhM850v9nfwJUWInpKdiRJb9fPGLfGw
	dk9rtJEgmcEFT3iCE1dkbfFGEQ3FQ8HwIXh8lEi0fQmGPmeAPhCpARc/NQ5F3A3l
	QkM91PiLAe9PN9WMarycMIIIP5zgApls2UU1XEucev5IwwaKAuzfuh+pvPQz99ml
	1HRPAQ==
Received: from mail-pg1-f199.google.com (mail-pg1-f199.google.com [209.85.215.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9cphtyen-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-sound@vger.kernel.org>; Tue, 01 Dec 2026 06:54:12 +0000 (GMT)
Received: by mail-pg1-f199.google.com with SMTP id 41be03b00d2f7-cd0cf3b1c70so6910282a12.3
        for <linux-sound@vger.kernel.org>; Mon, 30 Nov 2026 22:54:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796108051; x=1796712851; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=XoJl7C0e+awMhVFSM/5EhT+78+oLOmE1KYE22dM8xrg=;
        b=CzNTw74A7MEfdjCK1MhQ0hyVGSDRFmi4Zy+/YinsD7k5eH/AkvWodJIxMPp7O42w6N
         R8cP7zhO9Gqv+E3yGDjBQ/b/iIJXT1B56igiaEAXPDx+GiC/F1DcSr0r2lFFgb9Meztg
         B7n6hY6I+NlP5AsP1qmVtdVtuIg6W5Qf//6SUo/bC6cMlv08zLnksdK2vORVofFbuO9s
         26u6sdcOieuzIwFKM4BG86JnJ8pxmmBw58cqdcbm4WAcm8BO0/rrjszveCEyOe+WxLWr
         ujLcrVatCzphWAZAxxkddv1rF2BNE2X8/cW7VEPdJcH8PL4K9kW0pLVVTOc8g+Wj4m4I
         ZegA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796108051; x=1796712851;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=XoJl7C0e+awMhVFSM/5EhT+78+oLOmE1KYE22dM8xrg=;
        b=inGDK/F6U3Fgq4qZgo7BzAltcR0SI0Es9F3V5RvINLNEq+Gu42Gqfp19U8tfreCtBj
         3VpF5Z2lBLv3LBxEt8rTVujJYKK0AaiIXEa6AjDvtw5oh5uiF/i+ICRaENBBspbXPd9C
         LCXoa6Aks9pCv9MPVIj916mNxEJ2KmaU6GWBxBG8BOyH72JVLCXtxTuDBe/4OG0mchu/
         F4oFMmWnvqxMR9fdkXBCQTLlFxfZ7gnAaBaFdyC+N1ZmBtJd3hfU6OWk9wMInh1DXTwM
         Oi82JWZ6MDZKBiN9E3OQfZS3RJb2BODLuUuoR4bXwKAbFnnGL8HoeYZhkIfe1HYET94H
         Ng+A==
X-Gm-Message-State: APuU4Z/vKau5vxU6LpuKEqFylON6YZQPIqMt7a3KAEwRfpdSkMZcELR1
	0dUmvbVHgvhqCPD/Ffw10uSptfnab2qlbs7nrKbX+gn1mfwPTxtYPG+HvUNBVs9E3mh7sjRxTyk
	XpuyLj0kUTof2CBonGZPQ79WV7klQ/vhsqonlCZ9YgwZHo3qZkYvB3eEkNXdElu2DtuaGx8E4Yw
	==
X-Gm-Gg: AZFdTZdyfM+1zkC58zR/EGpAFbuNxgCWkW17cR3NLRIrCvqGca8memh1jCT3Sz5LJUD
	SpBtiIm59xYIojO/bh81YmTeMiE34YqmifRLft8TYLPxczuKDZb6QUzM62dZpPLoG13ozMhZgt5
	H/7KTVeD82oDqzzacBAYUln7ZdJvjr1lrN7Y2zQwvuTKWIEPTqr4gHvRB+SOuao661b/xhPM99R
	w/ZkzgjOFvhwl/P5R3KNO0piyooTDj1lF+gQyjjEa4O5JjhI2UH8X6EJmO4jkp4+scLSg8h4AYt
	FtU+wjOsVgNQJIz29PN82VmmekyxAh9aS5Zfnq1m9k0vzKOmA/keEfG7IWupEc5UdQW9mC6LuTk
	v42TD0T8SuqpvVGCh6XbJjXHSF5ay93k7+vIdnzIhWEznFHI4xM/h0d0ZeYxqYIg/UF7M+0i/bQ
	==
X-Received: by 2002:a05:6a21:a0c9:b0:3e2:a0a4:8ab2 with SMTP id adf61e73a8af0-40148fc2c09mr32479394637.2.1796108051202;
        Mon, 30 Nov 2026 22:54:11 -0800 (PST)
X-Received: by 2002:a05:6a21:a0c9:b0:3e2:a0a4:8ab2 with SMTP id adf61e73a8af0-40148fc2c09mr32479367637.2.1796108050729;
        Mon, 30 Nov 2026 22:54:10 -0800 (PST)
Received: from [10.218.32.149] ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-cde6d05782asm18496326a12.24.2026.11.30.22.54.05
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 30 Nov 2026 22:54:10 -0800 (PST)
Message-ID: <3baccc3d-5e52-43e1-b249-e5cca3abb7b7@oss.qualcomm.com>
Date: Tue, 1 Dec 2026 12:24:04 +0530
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
Subject: Re: [PATCH v4 0/5] ASoC: qcom: Shikra machine driver and DT binding
 support
To: Mohammad Rafi Shaik <mohammad.rafi.shaik@oss.qualcomm.com>,
        Srinivas Kandagatla <srini@kernel.org>,
        Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley
 <conor+dt@kernel.org>, Jaroslav Kysela <perex@perex.cz>,
        Takashi Iwai <tiwai@suse.com>
Cc: linux-sound@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        Ajay Kumar Nandam <ajay.nandam@oss.qualcomm.com>,
        Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>,
        Prasad Kumpatla <prasad.kumpatla@oss.qualcomm.com>
References: <20261201-shikra-machine-v4-0-5c7261806dae@oss.qualcomm.com>
Content-Language: en-US
From: Ravi Hothi <ravi.hothi@oss.qualcomm.com>
In-Reply-To: <20261201-shikra-machine-v4-0-5c7261806dae@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=Op/aWC/t c=1 sm=1 tr=0 ts=6b0e6f14 cx=c_pps
 a=Oh5Dbbf/trHjhBongsHeRQ==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=bC-a23v3AAAA:8 a=EUspDBNiAAAA:8 a=VwQbUJbxAAAA:8 a=pGLkceISAAAA:8
 a=iox4zFpeAAAA:8 a=DlPa_M-zDYLJx1rv4vkA:9 a=QEXdDO2ut3YA:10
 a=_Vgx9l1VpLgwpw_dHYaR:22 a=FO4_E8m0qiDe52t0p3_H:22 a=WzC6qhA0u3u7Ye7llzcV:22
X-Proofpoint-GUID: qPADhbac7l5qWBAiqJZ5dS2a7iNOAEkP
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDAyNyBTYWx0ZWRfXyDlFkedIB23+
 oQYfhnOsuLxdqQVhQ3nQv/55hZQb25Wurba59FC0trjwVEEYMLzCj9ScDEgO0rcSEcHW1E7ubFm
 O5oHtHD8OjyferzXO6eX6RsPGpRZ6Ng=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDAyNyBTYWx0ZWRfX+8fDXUa4NAJb
 /eYyTuE6htXTgfG4JbY0ir/ex5HasvDgMjv2EVZxIGw6jPc9/VCIusYycEoMudlVCvKQdKvSIuT
 dtaumUjV6gPMPTfL0dk3azMAMXXwvKKkBWG2zCM9JYnhepG8WlGgQ8IaK/C6f9IoeY8vEPTDdZQ
 Fv0rvf5SWONdmYb0Hd3KY4uQJJoc4t+5BOetBr5pRPSfM3FScCEbnvTWzVv+1Hz7j1sxTf1uEAV
 J5BiiLBSVomEwoAzC+6B4coOmizTo0qmJFoLCdi91eM+1HIXtGestCmNl6hx43sbXla/0aExpzh
 GieVyiBIQBfKFRrTCfwMZNQPl1ZnEZFfSSFI3gXRq2KevExeqQUrrLqXxYshdn9c6EpRX3yoxx3
 9/sPozqJ1UhvCS+PPmAxz8xmudBd84lk/Kp+aDKo1q+mZ8NG+BqT+9SIFSWk2NXEGTD3rtIU5T6
 OKGhIY41x9oLVwgyx2g==
X-Proofpoint-ORIG-GUID: qPADhbac7l5qWBAiqJZ5dS2a7iNOAEkP
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_01,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 suspectscore=0 lowpriorityscore=0 adultscore=0
 priorityscore=1501 impostorscore=0 spamscore=0 clxscore=1015 malwarescore=0
 bulkscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612010027



On 12/1/2026 3:00 AM, Mohammad Rafi Shaik wrote:
> This series adds Qualcomm Shikra sound-card variant support in DT
> bindings and in the sc8280xp machine driver.
> 
> Shikra EVK variants use different audio components and processing
> architectures:
> - CQM/CQS use an I2S-based path with WSA885x amplifiers and
>    PM4125 + Rouleur codec components.
> - CQS uses modem-DSP based audio processing.
> - IQS uses a third-party MAX98091 codec with modem-DSP support.
> 
> Signed-off-by: Mohammad Rafi Shaik <mohammad.rafi.shaik@oss.qualcomm.com>

Thanks for the Patch.
Tested on shikra-cqm-evk board, Working as expected.

LGTM,
Reviewed-by: Ravi Hothi <ravi.hothi@oss.qualcomm.com>
Tested-by: Ravi Hothi <ravi.hothi@oss.qualcomm.com>

> ---
> Changes in v4:
> - Fixed the issues reported on Sashiko.
> - Dropped the codec_link_be_ops flag.
> - Link to v3: https://patch.msgid.link/20261123-shikra-machine-v3-0-e5d074264428@oss.qualcomm.com
> 
> Changes in v3:
> - Fixed the dummy codec backend ops issue reported by Prasad.
> - Fixed the issues reported on Sashiko.
> - Reused the existing DAPM widgets.
> - Link to v2: https://lore.kernel.org/all/20260910-shikra-machine-v2-v2-0-9bf6bad589d8@oss.qualcomm.com/
> 
> Changes in v2:
> - Split the single machine-driver patch into four separate patches
>    as requested by Srinivas and Dmitry:
>    - Patch 2/5: extend hw_params for QAIF MI2S/TDM DAI ranges,
>      add cpu_dai_fmt, VA_CODEC_DMA_TX_1 and be_ops filter changes
>    - Patch 3/5: CQM variant support
>    - Patch 4/5: CQS variant support
>    - Patch 5/5: IQS variant support
> - Carry forward Reviewed-by from Krzysztof on the DT binding patch
> - Use correct struct type (qcom_snd_soc_common) for all priv_data
> - Link to v1: https://lore.kernel.org/all/20260611112946.954172-1-ajay.nandam@oss.qualcomm.com/
> 
> To: Srinivas Kandagatla <srini@kernel.org>
> To: Liam Girdwood <lgirdwood@gmail.com>
> To: Mark Brown <broonie@kernel.org>
> To: Rob Herring <robh@kernel.org>
> To: Krzysztof Kozlowski <krzk+dt@kernel.org>
> To: Conor Dooley <conor+dt@kernel.org>
> To: Jaroslav Kysela <perex@perex.cz>
> To: Takashi Iwai <tiwai@suse.com>
> Cc: linux-sound@vger.kernel.org
> Cc: linux-arm-msm@vger.kernel.org
> Cc: devicetree@vger.kernel.org
> Cc: linux-kernel@vger.kernel.org
> 
> ---
> Ajay Kumar Nandam (5):
>        ASoC: dt-bindings: qcom,sm8250: add Shikra sound card compatibles
>        ASoC: qcom: sc8280xp: add backend handling for Shikra sound cards
>        ASoC: qcom: sc8280xp: Add shikra-cqm-evk compatible support
>        ASoC: qcom: sc8280xp: Add shikra-cqs-evk compatible support
>        ASoC: qcom: sc8280xp: Add shikra-iqs-evk compatible support
> 
>   .../devicetree/bindings/sound/qcom,sm8250.yaml     |  3 +
>   sound/soc/qcom/common.c                            |  1 +
>   sound/soc/qcom/sc8280xp.c                          | 76 +++++++++++++++++++++-
>   sound/soc/qcom/sdw.c                               |  1 +
>   4 files changed, 78 insertions(+), 3 deletions(-)
> ---
> base-commit: 8cb402ec2c746f32b17e1aab14e900e7e45cb025
> change-id: 20261123-shikra-machine-dc95e3c86af3
> 
> Best regards,
> --
> Mohammad Rafi Shaik <mohammad.rafi.shaik@oss.qualcomm.com>
> 
> 


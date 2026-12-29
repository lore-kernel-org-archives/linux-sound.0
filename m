Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798543132;
	b=KdNilDd0YZ7XQFH1uxX6UTNvsCKNJEJoPuSrlub2ptsP1IfPzCZ5jGw9BC3/epwkbKrA
	 dF3HFc9+pTI161BKev5hWvlPqd7HFbjusrC9Bg1oaYRJ7z5dEGP+C6c/GNoXa7nvmwO+9
	 Ay4YXSbY3idimiRgs37Ds8Zdp5BzhYx73lUbQlbL6PUTXFcJkOwh5NZ57yey2FP/y1qpF
	 lgv7yARAbSoCfwh9+8ZGiO8ZksLv4ocmF2VZEgAT92GwQ7KvRwxSvSFGEYg1ZdRanyfLI
	 MV+UUmvDN6Mlo5HMGsnt2fKZ5AoMCz9X75t0qHUv65dMf+pjodnKI4nteSYHEGQhikw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798543132;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=LoqMVEEnnPntL9RA+FxLGVT8YWyyZC3oQirFUxzsGTA=;
	b=FTLZys9rBQuzBZgxmUDMi//hfbb+Tp3sqy8ig9YHCGJHA8ArGkwaB4fwArIpVBskT7mX
	 93L9IQg+cYYaqVnoNFCxn+88nxJaA5983aSpTyzuHufXnudAnv7xaE0Fxxw0ISZfx92pl
	 AJEqbPp7m66lAur7CpnFxCOuPnV9f39fqCaypQexHG3tN1AT08gzkZOp3XLdtkPi3d2jt
	 eB4TqZJf/7do6EPMiGheEfdj+63DQrmqBKx6N7ugGNDFFvfP3rgwfuvfUwnlUK3EZdkAv
	 R5fBR3ub7Q4/GxZfpJL324Mf6Txrw7ue2rI9H1LHp3G8OTy+wvyVBaj5YYa/u6hs7Wg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=It4nUOx6;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=kndCjDcX;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8CBC7606A335
	for <linux-sound@vger.kernel.org>; Tue, 29 Dec 2026 11:18:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8CBC7606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=It4nUOx6;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=kndCjDcX
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BT7kJXQ3740961
	for <linux-sound@vger.kernel.org>; Tue, 29 Dec 2026 11:18:50 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	LoqMVEEnnPntL9RA+FxLGVT8YWyyZC3oQirFUxzsGTA=; b=It4nUOx6hondvsjs
	KXFTOhjorH/eSiqp+3X5AkXhSf/rrW334Ft9tVUKUCzXXjVJR0Cpmb0WlxLsN4du
	m1Vuz76a6YZvx3GMwc25Dtl/6LKwKV5o5wovdJtkvgJPMkSjSzPwF1O1kgcy/fVs
	4WlEJDf/arVq+TJqYgLhrt/tmv9ecaMl2jJRQHdO9SzvINmvS5iB3zbmNIgBtEJG
	ULOKm78+iGMhGSSqj1BI2Ympq396IJA+mLvuSmF5BNw56Lt0Su5+e6Lh6SI+4snN
	f6Xnquhc/xo/0Z1gSKcQyqcNF+uD1fp2ZXCBd6r+HbaOMlYBl4rbTnGpJTvGuSs7
	E9SQYw==
Received: from mail-pl1-f200.google.com (mail-pl1-f200.google.com [209.85.214.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jupgn3q9v-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-sound@vger.kernel.org>; Tue, 29 Dec 2026 11:18:50 +0000 (GMT)
Received: by mail-pl1-f200.google.com with SMTP id d9443c01a7336-2f72c98ec39so61167435ad.1
        for <linux-sound@vger.kernel.org>; Tue, 29 Dec 2026 03:18:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798543129; x=1799147929; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=LoqMVEEnnPntL9RA+FxLGVT8YWyyZC3oQirFUxzsGTA=;
        b=kndCjDcXTjVV2LsD5L2UzvJ0O/UyPcVRsYvTrgZfg+3cnq4BM55DsdcT5lBw4ApwFT
         FsfjqOVhxedacY2CIj8Ty9IGcgEdavKDAKG3Rc4f3stc7GA4EZblrYrBQRGHYRHJRYvd
         per5a6HDtXuIp6okTOzkbgcB7zNnC30XiZjv9Ie/kzMl9hSLg+AuPt9P1J9zvedvyzOF
         /YSIBh4aqFwL0Tqo/o9efHEIR088hf6mPBEf3knhr4y2oU/3r6u8388BQorZpw6DEzEv
         eJiZDaKgKxDnNhwslod5p9KMz/0pOJUqYQvXSjv/PGzx8NXyv2UuOtlJh9oYGlhKnFah
         c8Vw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798543129; x=1799147929;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=LoqMVEEnnPntL9RA+FxLGVT8YWyyZC3oQirFUxzsGTA=;
        b=zVmFFRqhYlVrUwkGQIUi8IiYk/XX6WU9eADIy8Kywtqs0mbk6VlLYtrkF9sFksrPd0
         QReq1MLUaL1ZEaW0FU+Q2eqc+NyeoO3/x0tAzMFilY8PTcp9Rn8+aQxBbVqVSoULvpzu
         rPTrWnYEnU0rHbsiwH5YHoUmbt5WqUb2UYAJGM5NFpbMSurLeW1Nr44ABNaiEQLVARXl
         eMLJvQhbTOp1YvRkGS92sL18UlJQ9Zczxc/g7rJnHkHoHEyEHaO33+QrMIH0vbNDfrCP
         NyLs70v4tMl+s0RAZrEzFrNeDGR5i2v5BRfBu+X9DDfrPv6LH7Lumsk49N9d1t4QuH87
         Kqew==
X-Forwarded-Encrypted: i=1; AL+hErHx5jTfU0uwhVacAF9tmnpr8hzliuvWJmW7TPsDyV3SnPk3OJnggdTHpb8rR8dMGtEQBgHGzq+IgTrbJA==@vger.kernel.org
X-Gm-Message-State: AB4q+uGP7dQpRXwjpBePBGpj53vBbB7qffXedlNqtYWSj0qbjLa6ho2V
	SSQfTg8WVlxdstJduzdnfpAXjAa/rnUiPR0i8JOwcU5PfNXipRHtfOwydXd39NMUbCaZmzMc5Tm
	KU0MzuSHnIN2fmSEGR6BOOiOrpNw9B3r4sKuE8NrB0iBs8ZB3WB6Jq3F8+/TdfXsAuUsEgVxWEg
	==
X-Gm-Gg: AZFdTZe7c87AiwUdC1RDTR25v5C4aXvisGtGaf7ICeCP8WaPC7U7mrmsTuZe8V0wkmL
	SAng8s+GSsZvHmjZUzQnVo5PjOexdSTvNGbyOqdN0//sVXzUOPQpRnl+aozMLnpdzmn9eFCWFay
	3S+xPS0K8CtIlVlUxGfQHCqJTj5DpgYOlr5EHzUhPFrDlD3SzmKSq5bM1wvsMKB/HZFdj/osEQz
	8zXHDl71RZ6nyB0eFdeM1cX3o3aSWcJnUrL3xqo4h0mhuFCwI8UQO+2/BWayJYbzEZoju3xfsX4
	kM105QxWS/oJe95XkTxcaTdNPchQg+SYL2sqFbSJKXh87yVZB2eFSOP/F8HVNbP+HrNMbNXTFEl
	+8vZf+ibgriBzEdgwjsx1w4Lu+R3KPfQqxy1sdJiyHhz4y1LDNJLhG7CQADU/wiz1rFGvfC2gbe
	IjwSO5riW7QMlDqaaEaqDkahFaBw==
X-Received: by 2002:a17:903:230f:b0:2f5:5920:f69a with SMTP id d9443c01a7336-2f772326206mr185285255ad.34.1798543129388;
        Tue, 29 Dec 2026 03:18:49 -0800 (PST)
X-Received: by 2002:a17:903:230f:b0:2f5:5920:f69a with SMTP id d9443c01a7336-2f772326206mr185285005ad.34.1798543128904;
        Tue, 29 Dec 2026 03:18:48 -0800 (PST)
Received: from [10.118.235.36] ([223.228.106.143])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f59abee659sm200593755ad.46.2026.12.29.03.18.42
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 29 Dec 2026 03:18:48 -0800 (PST)
Message-ID: <81aceb1e-2327-42a8-9451-1f64161453da@oss.qualcomm.com>
Date: Tue, 29 Dec 2026 16:48:40 +0530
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
Subject: Re: [PATCH v2 0/5] ASoC: qcom: Add Shikra IQS LT9611UXD EVK audio
 support
To: Karthik S <karthik.s@oss.qualcomm.com>,
        Srinivas Kandagatla <srini@kernel.org>,
        Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley
 <conor+dt@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>
Cc: Abel Vesa <abelvesa@kernel.org>, linux-sound@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org
References: <20261222122256.2708126-1-karthik.s@oss.qualcomm.com>
Content-Language: en-US
From: Mohammad Rafi Shaik <mohammad.rafi.shaik@oss.qualcomm.com>
In-Reply-To: <20261222122256.2708126-1-karthik.s@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI5MDA0NCBTYWx0ZWRfX0Ub9vvJbG749
 RJn8TzNHrjpY/7AvYvgNm+EA7FKxkEpRhjAczxb8Zeqjt4dTw3i13yHthQlZHxu9fIKo9iOxsed
 q/qW/AYaQQKxT1mwmE4DeP3o03OcHnZrPRATDuyHElmd4qTchodFmgZX8AKqF8wdYt0eOzg2SgS
 CWYtC7EwY6tzJBwzGkXRwIGoJl0o0wifu0APHEzm9ySN9FpfmDa9tNWUjn/C3GG17uvl2T/WrCR
 iea9vgBmXpLerp3l9di1LGdiVhg9Z1UX4YggPpjW9ttjiMyEATAR9dzQiv5Y5Ft/GtsH/+xSiHZ
 896uYSVdgxI3ZGyGVQK2lvyaXCMzi+r0YiagtfvUM9Pqyja88lsS1TQPsf/BtoJwJ6JIh/b5O5h
 sjPutP9lwoqpUiITKeBjFcpsnBXC+BSUTURmiXwPfi/j9BSZre4gblAahsgD+sRKcTgc66rtZay
 X9sa5uiEtOfaJOrVHMw==
X-Proofpoint-GUID: HvUHSYJDwWiNOcecgnVKqkrl4zTXJbAA
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI5MDA0NCBTYWx0ZWRfX7v3ti6tSD/SC
 OkSXvycay0kXTr2fdcy2fOCx8ZKVXj8ODnQop4wUzz2bc0BsOtCUoGQKXRqFVQyfS5iiQrO2xMX
 xnTl5TjlzcJbIw9N2FRALmet5RSVVjs=
X-Proofpoint-ORIG-GUID: HvUHSYJDwWiNOcecgnVKqkrl4zTXJbAA
X-Authority-Analysis: v=2.4 cv=W96txhWk c=1 sm=1 tr=0 ts=6b33971a cx=c_pps
 a=IZJwPbhc+fLeJZngyXXI0A==:117 a=kYfRgSH/P5CaX43v1mT7cg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=W6Ls1-ZkBdldvQA-jRMA:9 a=QEXdDO2ut3YA:10
 a=uG9DUKGECoFWVXl0Dc02:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-29_02,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 lowpriorityscore=0 bulkscore=0 spamscore=0 suspectscore=0
 clxscore=1015 priorityscore=1501 phishscore=0 malwarescore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612290044



On 12/22/2026 5:52 PM, Karthik S wrote:
> This series adds audio support for the Shikra IQS EVK board variant
> that uses the LT9611UXD HDMI bridge as an I2S audio codec instead of
> the MAX98091 codec used on the base Shikra IQS EVK.
> 
> The Shikra IQS platform uses modem-DSP based audio processing. The
> base IQS variant uses a third-party MAX98091 codec. This series adds
> support for a board subtype where the LT9611UXD HDMI bridge takes the
> place of the MAX98091 on the primary I2S bus, allowing HDMI audio
> output without the on-board codec.
> 
> Changes included in this series:
> - Patch 1/5: Add the shikra-iqs-lt9611uxd-sndcard compatible to the
>    DT binding
> - Patch 2/5: Add the DT overlay for the LT9611UXD EVK variant, with a
>    label fix to shikra-iqs-evk.dts and Makefile entry
> - Patch 3/5: Extend q6apm frontend DAI to support 32-bit sample format
> - Patch 4/5: Conditionally skip S16_LE fixup for MI2S, AIF, and
>    DisplayPort DAIs so they can negotiate format freely
> - Patch 5/5: Add shikra-iqs-lt9611uxd-evk compatible to the sc8280xp
>    machine driver
> 
> Dependencies:
> - https://lore.kernel.org/all/20260910-shikra-machine-v2-v2-0-9bf6bad589d8@oss.qualcomm.com/
>    Shikra IQS base machine driver support (precon)

Drop the ASoC dependencies that have already been applied.

Best Regards,
Rafi.

> - https://lore.kernel.org/all/20260910231642.1794948-9-mohammad.rafi.shaik@oss.qualcomm.com/
>    LT9611UXD DAI/codec driver support
> 
> Changes since v1 (https://lore.kernel.org/all/20261022094313.1074873-1-karthik.s@oss.qualcomm.com/):
> - Drop redundant example from dt-binding (patch 1)
> - Move &lt9611uxd #sound-dai-cells to base DT; sort nodes in overlay
>    (patch 2)
> - Extend S16_LE format fixup exemption to AIF MI2S interfaces (patch 4)
> - Sort compatible entry alphabetically; drop codec_dai_fmt from
>    shikra_iqs_lt9611uxd_priv_data (patch 5)
> 
> Karthik S (5):
>    ASoC: dt-bindings: qcom,sm8250: Add shikra-iqs-lt9611uxd-evk sound
>      card
>    arm64: dts: qcom: shikra-iqs: Add LT9611UXD HDMI audio overlay
>    ASoC: qcom: q6apm-dai: Add 32-bit sample format support
>    ASoC: qcom: sc8280xp: Conditionally set S16_LE format in hw_params
>      fixup
>    ASoC: qcom: sc8280xp: Add shikra-iqs-lt9611uxd-evk compatible support
> 
>   .../bindings/sound/qcom,sm8250.yaml           |  1 +
>   arch/arm64/boot/dts/qcom/Makefile             |  4 +++
>   arch/arm64/boot/dts/qcom/shikra-iqs-evk.dts   |  6 +++-
>   .../dts/qcom/shikra-iqs-lt9611uxd-evk.dtso    | 30 +++++++++++++++++++
>   sound/soc/qcom/qdsp6/q6apm-dai.c              |  9 ++++--
>   sound/soc/qcom/sc8280xp.c                     | 19 +++++++++++-
>   6 files changed, 65 insertions(+), 4 deletions(-)
>   create mode 100644 arch/arm64/boot/dts/qcom/shikra-iqs-lt9611uxd-evk.dtso
> 


Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796203861;
	b=vl7XvNDewjkvI5b8eZfEJp9FCCvlrKEo7BjVgtWCNDdms1WjaFfBtM4/qOYv55as+/mA
	 q71HEg9yWiVHH8KKGy9D0+B36QXmLoT0E4xqZh+hS7YWrfGWeQN+/bn+MHWA24Mn1omgv
	 l8i9JOEMmUVtwcGqKBb0TdqT6T/g9kvByUbJCg19fZ0LZ187vm1B8khgX56GRelT2U4jj
	 nyoZ6w+Lbyx5RDnaLPvNEbyb5bjUTPSu+C/Rk+Lc93SbLU1LyPw6D8l1gtegf8p4CAt7X
	 QGRwtVB8s5/vfhcElgWBbBvRY2iPFEtkfSKoIVvmhoqFyqGe+4/owxzp90sBXeR/kZg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796203861;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=828qCG1QZzyTy882M6RKTo4nunDd5/AsCkqgvlwK3F8=;
	b=BhbqBE50ZS2XdtjP4org65eqyC6hiNFj1xwhUtUVi7y7EuSFgw6kfuKP5rpg380i9H6v
	 I1yQ4MQuJdMQkvi4WcgM3g5bdpFIt/9l9MXkbrGqXB08qcdkhf11oAFgGpZVujWv1AAtE
	 zsdLGbbG9smk2Rw+2uV1Ngdu0XlgVHMnxsVL9fAjKbIOCTS3Tdl93B98U+o4XCt5KkdgC
	 x36Vz7X3F7cvyR1tt+kCtNuKw6d8CMxGSOOkkm8NGv2UpxWpsj06pPqJpmDnPbEzAkytR
	 85BbX/+A0i0VRgP0DVH7AhgwU9XMnsPlJGv+YDZzm8toFOfg7qT3SDRA1dRy/Bhk+yA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=K68jRlAS;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=H9oxvkKK;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5F5E5606A32E
	for <linux-sound@vger.kernel.org>; Wed,  2 Dec 2026 09:31:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5F5E5606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=K68jRlAS;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=H9oxvkKK
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B26p4uY2201508
	for <linux-sound@vger.kernel.org>; Wed, 2 Dec 2026 09:31:00 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	828qCG1QZzyTy882M6RKTo4nunDd5/AsCkqgvlwK3F8=; b=K68jRlASPpMijqyJ
	rhA6RgB7UGyFCIGm15zhSaeCjnFGmLdJO3ed8phXWl7sQUuGMsXLu3T9N/xUt/SR
	5xm5bDNdiddQntOh8D0pmm07Kfd5TxeCuKksMP1oKKDtIA43KMMw9RpB66APrc/l
	77BVVo9xMQTIZou/l+mTKhx3+PEHKR8CL4Rba/bONPgjYB/Hkh4b++8UmVL7ZheI
	i7kW9rJMqBiHugyMUqo/3ouNI5kBwnFVl6yJ5M0N9dlPi8noBX2KOtOzG5+eIz4l
	0/H89hdbCdynarsOhm13nUuACGmcTKg9JUkHDrcZMn4RMUtLjcuIMXDMoPVrDb84
	LS5BPg==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com [209.85.222.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4ja7v3j3ht-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-sound@vger.kernel.org>; Wed, 02 Dec 2026 09:30:59 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-93f1f1f2ecfso124676085a.3
        for <linux-sound@vger.kernel.org>; Wed, 02 Dec 2026 01:30:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796203859; x=1796808659; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=828qCG1QZzyTy882M6RKTo4nunDd5/AsCkqgvlwK3F8=;
        b=H9oxvkKKeSGHy2TJ4X0ZsbCgCZLpB6vXndPWoXrejH58kKXg+GF1bJSFgbNXQdZ1cW
         ozxaftFdaPUm/yT8ciZpl+LSybED1U0/CO55H94B1+QPKBGB8ylF6tMTQ7nwLiYjxuyJ
         Y6QRtFDT2Vdphtkmg8DJfqRwPNQ5KtI8qmlwDCnkhg4eR+H6ho6wzs9v80111ZTv3Xxa
         f3VcNAuDsG8SV7SpWhfJF9OO3o73SYMXrwrIHpe+MjZYsfJJ54w9MlVfQzYCZ6bJdCEA
         HYoIV/ZFqlbyS9Ep8rrk9/CXN7I4OEzzZNLuTXKywflLi5tDLXn3FMuxsEs0sGE8hN03
         4+7Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796203859; x=1796808659;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=828qCG1QZzyTy882M6RKTo4nunDd5/AsCkqgvlwK3F8=;
        b=IbwbiXiy1an9qj9Xfb4Khmg39PVX5t5yDY5cLtsNBvPy7F2Lxqg7XnGYPGpqDW9cp3
         AuAvj+oYfzMHRlMuxUqrMEJK+mLXrAwy9rq7TvBDcl1IR60hsKvjJNOFkcFpA/QXgo9h
         NlaYPCw+k76T9oqp8TUpUXMvHWhCbLZGUUYIIa+NWa16DuN3/1Eev1oQMRN3fb1Yv3Yz
         SZ9zf6BNdBrz1zMmPt+/7tKrNAdSsLdDw/ebsacQiJZkgolDAL3987KUVlHXEjHT2m34
         4FzPnircZ+fVnZPucmn2WguPzxi/r41aFX+Ctw5P5b3reoHB9E0SUoA0GStwGEQlqKwQ
         ANcQ==
X-Forwarded-Encrypted: i=1; AL+hErGINftIk+6Q17SfJlqyd2LbnJhnDi/6IGLlIBrSQRoGSjru5CnP1ombEwYLHLSXAeGTXsTtUGedxQ+6PQ==@vger.kernel.org
X-Gm-Message-State: APuU4Z/pq1/Y2ht3kXyRGsWFeF3td0HBYfymOR9PrgJQ6TOeUV9+jWAx
	pVr+FPf0Oxihmp2pCCj8RIAhLYYOiitvdNHpNy0w7IpSVXmEVG+EsUUzjv3kb+AwzRQanC3Zch1
	hDNVTtumAMrjOXHqIq5Y9xFN/EoK+Ep1u3maS3sbtjqpA2TEhqRDYbbTiYyCyTe+HBQ==
X-Gm-Gg: AZFdTZcpfbIYoawXiFrHGUh64zs83ADH5GuJ0QJVxdFzBXUUuAxYVpXERQb0mNXCoYz
	xvdWylpGTU7ZXZ23Rg6NQNsEocmJvYeUTnBWjV5jb2kZFHIomurAU3U5TlgLWTHZrXw9bxE3Zj8
	fqjYS1MzcY/lifhkS583ZGQN68b8UC0pHlzsn8NWS/tH4dA6OzJ6FCHMzJneHdVnaNNUWfLfRKt
	TYgNqIAQQoDJbrGMT3p9Sf4VXSSLCu40SXC9K4uXzSSMcfGnHhex3kuZ+qGIfx+pFshlnLtHQ03
	4gI+u1QR4V8woC80trMUkCVx4unb5kPSgmJM+7rXYZJZtdfiKnJTttekZtUj4LFk2ZQSB75vzPI
	hyo2Jv9XI34BeVKb/YwqLmv2qYY5eHn3RB8atf6qV3XtviVIy5Q5SGMeOWUXcfmna6Pas4Q==
X-Received: by 2002:a05:620a:a786:20b0:949:6e6a:e85c with SMTP id af79cd13be357-949ba997457mr7485696285a.4.1796203858686;
        Wed, 02 Dec 2026 01:30:58 -0800 (PST)
X-Received: by 2002:a05:620a:a786:20b0:949:6e6a:e85c with SMTP id af79cd13be357-949ba997457mr7485689585a.4.1796203857985;
        Wed, 02 Dec 2026 01:30:57 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513ae8d0dbsm1336742566b.31.2026.12.02.01.30.54
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 02 Dec 2026 01:30:57 -0800 (PST)
Message-ID: <6771c9ca-a0fa-4a90-94a2-5ddf7983f382@oss.qualcomm.com>
Date: Wed, 2 Dec 2026 10:30:54 +0100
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
Subject: Re: [PATCH v4 22/24] arm64: dts: qcom: glymur-crd: add WSA speaker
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
        linux-kernel@vger.kernel.org, Ravi Hothi <ravi.hothi@oss.qualcomm.com>,
        Abel Vesa <abel.vesa@oss.qualcomm.com>
References: <20261201124753.196748-1-srinivas.kandagatla@oss.qualcomm.com>
 <20261201124753.196748-23-srinivas.kandagatla@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261201124753.196748-23-srinivas.kandagatla@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=WJ7qzXsR c=1 sm=1 tr=0 ts=6b0fe554 cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=EUspDBNiAAAA:8 a=S_RkyD8Rk7zy_3mzJ0gA:9 a=QEXdDO2ut3YA:10
 a=bTQJ7kPSJx9SKPbeHEYW:22
X-Proofpoint-GUID: 0D_cSexDxmhvFW2yrx7KM-tzem3ZdvMZ
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDAzNyBTYWx0ZWRfXxnuCbHzUVlDQ
 1JVvQhGOp3fLticeBPIbUnOiV6IuVLjl5O4IFaPNtAnwEk6qhYz2XTmkN/F6nnDJ3fhZe0WLuVN
 KNbI8Kyz0is4JhYxCiCQW5EN/VyY/rc=
X-Proofpoint-ORIG-GUID: 0D_cSexDxmhvFW2yrx7KM-tzem3ZdvMZ
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDAzNyBTYWx0ZWRfXzRNBiZDX8DgA
 vq6zo1CgvVwS1Vl2WTOyEpgIA1I8kBPk8fAPvqgaxsP3pNXvVFJpQPx0uBooBEr4PjE6BtBKIV9
 r7PmJJeG+1HEEviVggqE5M17mhBnpciNEZMWG7QoXKf0NWkEZIeMRzMb7ill5gznBDOTvpQsrYR
 EXiuLgz7GODDK1PMHGsBr34uvpok/Nm5jWtEnTaFC59uxeqtZsJztyzCs5dDAGoNKN/40DE581K
 SDUUFyR4yu7dn1nRVZbd2AqQecp2UpDOVBnS2SuTO6g57ZoiqoGyP8yPsk672QCibWyTmHdOffw
 kvaEZcyAytSybkUJUKdSPsJbu9VSVeFYZD/MBkVr/qnOZZrR4b7zaC5j5TcKEHlSXPov9dT58Rb
 UrbTOqcWvZYh+bwk+aZZgiftvOJRk7pdSDwCiSTPMBaqgQ5NRHBp9re30+RLeeaCKfSzk94A1eE
 jawN9GpV9MV52QWIIbw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_02,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 priorityscore=1501 bulkscore=0 malwarescore=0 adultscore=0
 spamscore=0 phishscore=0 impostorscore=0 suspectscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612020037

On 12/1/26 1:47 PM, Srinivas Kandagatla wrote:
> From: Ravi Hothi <ravi.hothi@oss.qualcomm.com>
> 
> Add the V/I sense DAIs of the four WSA8845 speakers, the SoundWire VI
> ports and the WSA macro VI capture DAIs to the WSA Playback link, for
> speaker protection. The speakers now expose two DAIs, so give them a
> '#sound-dai-cells' of 1 and address the playback DAI explicitly.
> 
> The playback-side WSA SPKR codec DAIs sit next to the speaker-
> protection VI capture-side DAIs on both WSA (left) and WSA2 (right)
> buses on the same WSA Playback link. One MM1 playback open brings up
> both chains via the machine driver's multi_direction_codecs flag; the
> SP<->SP_VI control link in the topology handles the DSP-side pairing.
> 
> Signed-off-by: Ravi Hothi <ravi.hothi@oss.qualcomm.com>
> Signed-off-by: Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>
> Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
> ---
>  arch/arm64/boot/dts/qcom/glymur-crd.dtsi | 20 +++++++++++++-------
>  1 file changed, 13 insertions(+), 7 deletions(-)
> 
> diff --git a/arch/arm64/boot/dts/qcom/glymur-crd.dtsi b/arch/arm64/boot/dts/qcom/glymur-crd.dtsi
> index 58158b51fe29..93bee2a97e54 100644
> --- a/arch/arm64/boot/dts/qcom/glymur-crd.dtsi
> +++ b/arch/arm64/boot/dts/qcom/glymur-crd.dtsi
> @@ -257,10 +257,16 @@ cpu {
>  			};
>  
>  			codec {
> -				sound-dai = <&left_woofer>, <&left_tweeter>,
> +				sound-dai = <&left_woofer 0>, <&left_tweeter 0>,

I think we could use some bindings for this, perhaps 0=AUDIO_DATA
and 1=VI_FEEDBACK? (the names are very tentative)

Konrad

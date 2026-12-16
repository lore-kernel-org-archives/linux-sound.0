Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797415887;
	b=1ZZLHiZYlk/iGLzH+fOKtAIUV+hY87YaYn2HrABiW6Oz7WvRB10GksTmaZnw3EK4QoUP
	 C6J1D4L6u6GbksJybpPXEBTa4BnTya/TO3utjF8drSRt7GWm9mb7uk4S9RKS8vPVRtWIh
	 pFuNj98uy6Ccw166yKF6SgLEkzePf4AD6m4UjAz8cDxA0SdA1geGgFFhTNhfOeMT0WzYv
	 u6uuL8+l8oLkDI6Myp3Scex3oYoDRMVKQYIMHEyyIPcpPI7BRPETZLjHtbTiYM90Wv35J
	 KNLwuBtqzDMZvHvHAYeJ2lPkej0sUEW5I/2rG4V5JzK6ir0m6bK0QTUFz+Ee4uvZ75g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797415887;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=2/5bdymiMnpkjA8wqqkcp5blC0SF8ONiEUL4885NFA4=;
	b=uLvGCPK35VQSXYH6AjuAGaXhlootghH6oqCA0epRijQKdXfzKYUylqYiiq4l5S3FOnb8
	 ztj1xlEAFLZ5/9Q6NCM6NF2+Jgp8crpeUF4k1ZIsBPbM067VkPAZdT5ifUGOnAiK1Hw7y
	 p4OvfOwwjRYi48aTHraYgI6ggiBBYyWpX34r4QV3NkfML8LnQYDQqYPS6dqRidiTUU1ja
	 KzKs2wb5Y3HbYWR8+1L4IvRJDdlpG+wQ2wzTL9WdxVvjyN/k9ik6ubFpPs7pfq84MV4YK
	 yRd1Cww4AivTLt3p+KJY+U4usggBOV5dIhsJw32i5ZjadLj9+HDNbiy3BO6iVGggYzQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=k8oQ6UVw;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="f/KY/MVE";
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 35C1D606A31F
	for <linux-sound@vger.kernel.org>; Wed, 16 Dec 2026 10:11:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 35C1D606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=k8oQ6UVw;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=f/KY/MVE
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BG8BI0d1559537
	for <linux-sound@vger.kernel.org>; Wed, 16 Dec 2026 10:11:26 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	2/5bdymiMnpkjA8wqqkcp5blC0SF8ONiEUL4885NFA4=; b=k8oQ6UVw9S+eCZSs
	zXANI/WkDUItDJY968Vy99Zi2OOojC840pAnRHYMawCKAlJUvXPoLlTUC4s8zZcL
	YtdDipnO7CaQvntK83K0zZh6CS45La68aOs+IB5N0fXxnjANZfOiq2T9CxNUM+Ho
	TspyhEJAkVsrUOmdP5cFtf779QXfafhkbSGlnbDYok/M1jr4pi9bWKvg25XQCA/A
	rB7BirbcKvy6HaMd46hdGMSaYIgSDrYxaykwhN2tKQ5yRL1rqaI9oxKSZPUOlv4I
	QiqfAhPugEmgoaDKQeVLvFlqJ6CxwAmnlWxKw/q/Eq2Y/FWNM0mMUk3Q++1WYwZW
	qcDoBg==
Received: from mail-qt1-f200.google.com (mail-qt1-f200.google.com [209.85.160.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkhhjhurj-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-sound@vger.kernel.org>; Wed, 16 Dec 2026 10:11:26 +0000 (GMT)
Received: by mail-qt1-f200.google.com with SMTP id d75a77b69052e-55ece5baa1eso2381031cf.1
        for <linux-sound@vger.kernel.org>; Wed, 16 Dec 2026 02:11:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797415885; x=1798020685; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=2/5bdymiMnpkjA8wqqkcp5blC0SF8ONiEUL4885NFA4=;
        b=f/KY/MVEEQfMVgVYZh/5wTOOqvEUWYRRee4NQtWANvaYOtxsEBzcY/FDktZMN87aPS
         +1zK8CTjysT/dFOWYtmo/FMx9il8FTLrp/hnAQqrgT0PnaTu4n7JVSXgR5sj6NX0R7xj
         nS42KnvZ5g2RPmdAS5Fiyw++kNPwlWOIcjhgp4yx9wc1CNG8i1s8rFdzJdUXs78KYdJE
         UFkU01EVAqZ6ptpSU9gTg5mYI9/IhjImd30Igy/IafYrYATjp6kzBkkU+YL6VQMpzoKk
         4xXvWlb42O/h50ePWQGng1leEY3pPogJn0Ij/N5DFGZ8w6ucVStlh+ogwAlKW/uxSuDK
         HMMQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797415885; x=1798020685;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=2/5bdymiMnpkjA8wqqkcp5blC0SF8ONiEUL4885NFA4=;
        b=E5zZTnerpWbHA4O7mx9uZz7FRF014tM9ApRybRhMBfxlS9tPJLzX74z739CuJwd+zp
         4he4CSfmKSrUM41BYxQEIEvZUESEcvQYZtlVoWxUwzmMe2MSHnGSol/9Yn9I2yZCB6RD
         9Z9LnQnHQAw44psXXPPylAAGY+tFU0s+SMqJpJIW253kXnRJgSS6041rUJMmeAR625ZW
         55ArF4v/o/sBFsgn6ViesdmHkaUHJ8p1KEvmPZtVpKuuC9J+TuQyrF7xWyhXKeMs4hY8
         bZX1p1HxETj+vGAoZfJgfoi3iJ+YQU32Us64Tb9Db6xZmrW+StOu/A58273LXvEMBzPI
         jjoQ==
X-Forwarded-Encrypted: i=1; AL+hErFsRXyWP5RkYon9n1z2OdogHSZBWtBTtUEdMyd+jZhTvrIogNBXTLR5r8dgysXCT9qVh2xM4VpJzI2Z2A==@vger.kernel.org
X-Gm-Message-State: AB4q+uH34YELR5Oo9MPXn43BElY3ir/q+ehkfj/H9pHD7z0z4rfavmVC
	k7zy7gpDX8I7EQi8T/hO+g0rzBF52e4dDBabgWeCQlX88UZ3isC0q5OUMhBXqEgyrCXzrZPchmy
	SSLj2msrxqNyzvqS1wP1TFQ8uhyW0r/ABZTbfNdWC61G9dNxOwL0q6LWQdW6DaqSWtw==
X-Gm-Gg: AZFdTZePkjozzkqaYlejLpi7Lf+IZNFBohoytiH3jieYqmhcAY6zsl9haXVLcq4UCXl
	VIp3THhM2foQAORh0Vf6ymtkIv7iINLRyr5gCrEba/OQp3Ld6LKEMEQBx92RIV0ZHM061Sdg+jd
	eGxgqwiEhphFWVyyyQCxiIbThm1clLOtMqd6g6MGLm5qGYHEB3Y0uHrT5arQulKmTAaLYK3HxE5
	CMuE85fP0wtB9OhYWI/BvSuoAfXLuyjRJ9C1JsMraZVf6gGfKjc4qo7edRyoHqLtpHKvlVRIhsi
	+EKtvvk9oAe0jMBHoj9235H918+xrwYj3pia8psvt2ILhARZA3UXQznkzOQ4T68mk0z96xljeG4
	/Cn+D73Qf1gNfkc1HozUxQ6jrghVOgRw9DLIqA0lEiuani9Klj+Xh23Mjl8AiPvLMP7lwhJgNbr
	8+EXkHRw==
X-Received: by 2002:a05:622a:8b17:b0:55c:c4:1f20 with SMTP id d75a77b69052e-5603ddde5f6mr38769661cf.4.1797415885067;
        Wed, 16 Dec 2026 02:11:25 -0800 (PST)
X-Received: by 2002:a05:622a:8b17:b0:55c:c4:1f20 with SMTP id d75a77b69052e-5603ddde5f6mr38769231cf.4.1797415884529;
        Wed, 16 Dec 2026 02:11:24 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5670ef6cbfsm63867166b.80.2026.12.16.02.11.20
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 16 Dec 2026 02:11:23 -0800 (PST)
Message-ID: <2ce79e46-62e0-473a-bc04-726d6c2a59a4@oss.qualcomm.com>
Date: Wed, 16 Dec 2026 11:11:19 +0100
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
Subject: Re: [PATCH v6 23/25] arm64: dts: qcom: glymur-crd: add WSA speaker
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
 <skhan@linuxfoundation.org>, William <william@mantly.vip>,
        linux-sound@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org, alsa-devel@alsa-project.org,
        linux-doc@vger.kernel.org, linux-kernel@vger.kernel.org,
        Ravi Hothi <ravi.hothi@oss.qualcomm.com>,
        Abel Vesa <abel.vesa@oss.qualcomm.com>
References: <20261216080323.19893-1-srinivas.kandagatla@oss.qualcomm.com>
 <20261216080323.19893-24-srinivas.kandagatla@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261216080323.19893-24-srinivas.kandagatla@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: nqh1uYwTJkHr_3uRTddcVAeYTCMQu7ao
X-Proofpoint-ORIG-GUID: nqh1uYwTJkHr_3uRTddcVAeYTCMQu7ao
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA0MCBTYWx0ZWRfX1g04XSpX/of6
 Mum+PkSJ3MHkkgcTmZx02Rf6NrHTXCGBtwg5cAwdS5xyMalbRcuCy3bulVNgYv1t6ZuaJSx/tQh
 lpZmK4S++lsJ77DnZOH+dg4lUhtKz7k=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA0MCBTYWx0ZWRfX4w58pUJI+inV
 4M/OljdecW0ByBhHqqkXddlkU+uLDuTIIWmDYs+mE6e/T3g43U4tAhAE9fiM47cVNRz4J4GOtXE
 JxYXEWzciTkZap1UznWdkllYiH+S8O9FmCQ/RBFFBM+6KUhkoLm6/k0yR4SALVI4v5Zyc6dpZ30
 qXPShxVirB0Wur+M36WgjUvoMMQ84Mqa6/aeYcKfs8GRSryCYv7OGgtoiBqXRQ6clIsXIAXeKR7
 aWwA4pzQPQDXvmlCuCDmfJXbWBKVN4sQr2TGoCeeQp/uNuL50wOt5cMTVUHYwL4G4fnpzRxFPmX
 0hVaU/AJtkAkRZcOSvaffvkdKtH9Lv0KK56lzWkHrD1q4/MAyc/YmnCs+117UONCa7dFsho2XcW
 vlaO8x1rxRnk0J0QlcL9aifB9EFHjuNjS7XdlYBvF9LmAuSsQx4S+ygBh+g8gUEqFVr457AzHv5
 Hx/mU3Rjpkt9439N8DA==
X-Authority-Analysis: v=2.4 cv=M/bYuCws c=1 sm=1 tr=0 ts=6b2263ce cx=c_pps
 a=JbAStetqSzwMeJznSMzCyw==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=c92rfblmAAAA:8 a=EUspDBNiAAAA:8 a=S_RkyD8Rk7zy_3mzJ0gA:9 a=QEXdDO2ut3YA:10
 a=uxP6HrT_eTzRwkO_Te1X:22 a=GvGzcOZaWPEFPQC_NcjD:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 priorityscore=1501 adultscore=0 malwarescore=0 spamscore=0
 suspectscore=0 impostorscore=0 bulkscore=0 phishscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160040

On 12/16/26 9:03 AM, Srinivas Kandagatla wrote:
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

Sashiko has 2 concerns for each DT patch

https://sashiko.dev/#/message/20261216080323.19893-24-srinivas.kandagatla%40oss.qualcomm.com

Konrad

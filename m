Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796805779;
	b=UiWrMg9+RxTNl+qkhBCTT/gOItJ+WwZW1yYuHtUxFrjuDRdhVF+Jez1BnKyB77ldAoYs
	 Yn1U4hqky+1em95LMDTjgZBjDe+xMgu58kjVB9qXudEd2J27BQAITxBD+wgwU9NbNQaG7
	 CJcCHGSfHi3yCfJaL7jT4zEg2uJ3oFWioozXfhwL/pi2waA7wEU4vw4JaGeIM8F5Nc1TG
	 Ya6C2WQ5Y8nmJ5tOV9spfIESxAKqzCPCrP8BAEEUwxdBs6AgyPCcrwQCb53RRM9W3cg6e
	 TWFwiwUyFBfu+16x2mSB0DPSiDGxg5q6LdZGcP9XcdfqRAiY8ILncIvOd+/wpVjyXTw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796805779;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=dm395+bLjiYT3CdWZ4bMGWOdo2wR2Vza8ZSaFAgC+DU=;
	b=GtiRUDoG5mcqOFWZMsJAY6HNxlUSr94F63b+anBmQk63FafCJ/VHXJzbypM14ioG52Aw
	 FbWUARHQafmf4RfSrbVWaAu+LHQBHw9H6eBkCCYB3amS401e9gY0JMOBHwGFgKrn12ZOq
	 MlrrDYa7dI0WodbU0pTEtDo4N/7B+v2LSB4noZcktzVKJgLO8TH/L85wI06yRL8paH1Hv
	 hGefT1U5W09sHE89AhPfvr04p12BgMifX+VdQhpZ8ltcUqfHsmho2Ps3slZqXUSwM9Ier
	 CNUBp53YvDgjXWlbW8ThJMOH2tjRz0HWhuV/kpmh68JIBKfR9HBcx/fVOC9Xlt/vbgg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=JIHzMlQk;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=HO8RI9wg;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BFE50606A32F
	for <linux-sound@vger.kernel.org>; Wed,  9 Dec 2026 08:42:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BFE50606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=JIHzMlQk;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=HO8RI9wg
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B97a6GY3273197
	for <linux-sound@vger.kernel.org>; Wed, 9 Dec 2026 08:42:57 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	dm395+bLjiYT3CdWZ4bMGWOdo2wR2Vza8ZSaFAgC+DU=; b=JIHzMlQkC35/9SkZ
	Q9eMBNQnNvo/sPOgJSt3+YPTe3hojuUCJbSaTvQhhRBYBErIh7q2se+HIBqzK+5l
	x++31oSJBbZTWrypG3FPEM+KsP3hesTt+XWqqcLwEbzyVgPEc33X5BhH3dfq2m+7
	1zMx1GHVYMRE9vjSU7FrS7Q320JctMygxGw3II+TP5aOWLJGJXajQTBgLludLSLI
	j7DrwsNsoPz0lIKkGphGfIv+jZASY43Ij2icJchhSRA7oaOKCQWcx3gMJpQEoZ4B
	gfxY9GKyqHp/4i/L0ARSZ6wt082s0LWsFZ7LZNQXIdDB2XGXqZIyfnnZbk6x1PyQ
	xtuCXQ==
Received: from mail-qt1-f198.google.com (mail-qt1-f198.google.com [209.85.160.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jev9a9m3f-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-sound@vger.kernel.org>; Wed, 09 Dec 2026 08:42:57 +0000 (GMT)
Received: by mail-qt1-f198.google.com with SMTP id d75a77b69052e-53657d237ddso1359611cf.2
        for <linux-sound@vger.kernel.org>; Wed, 09 Dec 2026 00:42:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796805777; x=1797410577; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=dm395+bLjiYT3CdWZ4bMGWOdo2wR2Vza8ZSaFAgC+DU=;
        b=HO8RI9wgra3P1SrAPMwoMz3BZCHbybETAwL992TmJl6r5I4zkaDW+9iFkQAKuMV5PQ
         2h2OCBNb9IJqZEbwB8GcglCJj8EJr4mxsl17aH+jBwI7D6MbouH7iD+pmYFCEdhNpFXN
         7+KC8dyTzUmE/j4FR8c3awAeVfEQfhXYTGP0FCqQEUgI0btzR3+0IssfC/PFuMKTGC1c
         U08GzvpVIvKIsacLkuziUvw4THFyt2zhjDRLkO5+rZV2GDhkv/OXngJzZrk+5PVLhqjK
         jAVXrUi3YW8UsKxGEgH+PigBxQwcqw8vVNmZXVXfqwwuuNWyo4LxyzcKBP1pOF+x4Kg7
         ECmg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796805777; x=1797410577;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=dm395+bLjiYT3CdWZ4bMGWOdo2wR2Vza8ZSaFAgC+DU=;
        b=qztJVB90sJx7sx2w1k4/bdpdwRMNVUuAS7E2ca2RmmZfr4V847FvPsAl45i2xlSr7u
         E++EatGayN6K7u5X+iMk34ap+9uLyx25Ws8rOphgPLpgsJkVqvJ+ZtZD3mMktsEAtbR+
         QeBrslXxNwH/dtZf/3/yE801xQLzS3JolgItbFkS4gGvsXKr9r26KkWcBlEQgHr6g0i1
         ilL1+vp4SbYRVA4lV/yl/8YxuFL91fy5H3OTjd2yPtbKKzotzCkXqaOVEjbnjFeBQZDU
         ZfLjaY53wTJynYeXNc0Cf1J2ANfSMMNac7KkGZAmjvODVMHLFpcfT3K2DVeTaj7xrLG5
         Wu2A==
X-Gm-Message-State: APuU4Z9OUPKF7NjQptcEsKEhUfJUjuxXQ6qpwiXdDKTyfxyAHPlA0Vkr
	9Mdl721M3a4eQrqc0As7AN9NEG4wP0Y+6y7xxHpUgBaFVFZB4yHHsBWQAsK1v61x60wTS/kgI7B
	GyEH5/IEOXGmsXoIucjnzaRFJFZo/D8HMVCvzYjVZr2aSxNHHvClzQNMsCfIE29a4Wg==
X-Gm-Gg: AZFdTZe802IYo6X7S7Q8G4WCsU0B/sA2UpfMjxYCi5nJVGKf0ODCCQkGVdbB72+1fWW
	ufLNnNIytYMOnWTTsb7XaLTLzo1Yehm0Gp0vhi5h//t1o5l3H0LT3cC7G6ErV26oVnw4yKkNnbl
	4xO+ZJZF0k73CvuMklUnEVYvhGWxwLf6ZbxNitDitakwk3w50nLvyeJ1i0gR02GtaKH2d3bavUN
	JVIdKbL8i+l8JdgAaWMvmSAH/aqq0U/71HxhoGrk+Ey5X4wFReiO4lvSnZsh/72dxH89UL7zyUn
	zkV5d1Py+vtD7VNNHgKDXwXDIH6J0wRj4V4dISE8QkyVUpxqOepyNdy/s0OtLaithmNRdI+WU0H
	DPU02xfMLuyOIYV59qjiMLUx+z7UJ/6kRP0wT+ID8MYvsj9h8sijLZIR0wp0/ZGmsMRUxdg==
X-Received: by 2002:a05:622a:a8c6:10b0:55c:b745:bcc5 with SMTP id d75a77b69052e-55e84f9b1f2mr6721301cf.1.1796805776910;
        Wed, 09 Dec 2026 00:42:56 -0800 (PST)
X-Received: by 2002:a05:622a:a8c6:10b0:55c:b745:bcc5 with SMTP id d75a77b69052e-55e84f9b1f2mr6721051cf.1.1796805776416;
        Wed, 09 Dec 2026 00:42:56 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5597bf8e33sm61040566b.44.2026.12.09.00.42.54
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 09 Dec 2026 00:42:55 -0800 (PST)
Message-ID: <a1ed19c1-66a4-4183-9a71-6e97f1a26833@oss.qualcomm.com>
Date: Wed, 9 Dec 2026 09:42:53 +0100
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
Subject: Re: [PATCH] ASoC: qcom: apq8016_sbc: decrement mi2s_clk_count on
 startup failure
To: devopenm@proton.me, Srinivas Kandagatla <srini@kernel.org>,
        Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>,
        Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>
Cc: linux-sound@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        Stephan Gerhold <stephan@gerhold.net>
References: <20261209-apq8016-sbc-clk-count-fix-v1-1-4c1449d6f90a@proton.me>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261209-apq8016-sbc-clk-count-fix-v1-1-4c1449d6f90a@proton.me>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=aLVlOr9m c=1 sm=1 tr=0 ts=6b191491 cx=c_pps
 a=mPf7EqFMSY9/WdsSgAYMbA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=S7NRiSUfzvY0_T3qg_YA:9 a=QEXdDO2ut3YA:10 a=dawVfQjAaf238kedN5IG:22
X-Proofpoint-ORIG-GUID: XUbazWybjAVcY4f0gOQ6H0l_IUCFAsbQ
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDAzMSBTYWx0ZWRfX9XwJBqP8T5m1
 c4pxSUM7DdVpZdrEWAQBi9hJENw3GY101zCprUB78hqs7IN0HQTPOFjAMfyO5bji0PCeX2SjlYC
 9/MySX1komvSZ26/K73ZEHNQJSrkbbRjmHHXjIznLu0UbKXxuqMCbVoY4lENNSSgrD13X8TMde5
 bAudnZ4Xj8NvISUUa6/xSB0KCV+DIYqqR1Bhf1swNqZVzhrF5h6lz8AKIsskoAXHvjr4u2ikDsy
 9Q3rZoaJnIY/4qyV6CZT+5hHwNLe7HyDwFIlt0ayRljvpxVc8DrTuw2WlLAwWPTC0WybjT0trjK
 5leL8o397u3iFFZyyWacvSm51V21zeBE5GJWKxJUXkIG8pRJp5TlB/4XjQFjj0eJ2nEi9l3EULB
 FyIEHi5DsO7kJYSKFNDMn3iJCmk64gfOZ4ef4E29876CZaxmPJIDIVWjYGku66VWX4VuaUb8gyp
 ybhZOGqNz4uCR5IIaFw==
X-Proofpoint-GUID: XUbazWybjAVcY4f0gOQ6H0l_IUCFAsbQ
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDAzMSBTYWx0ZWRfX5Tl9ndLkDIQx
 krgMwVkpil8VVbJDnR7OpNK60ChXesMQKEXo1N5ghf+Akl+01YT/IUIWRj502sgjuivqsCvYEue
 28vSHunZ2nAKGSrNbK1+RwzteyAUYsk=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-08_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 priorityscore=1501 clxscore=1015 impostorscore=0 phishscore=0
 bulkscore=0 spamscore=0 lowpriorityscore=0 adultscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612090031

On 12/9/26 9:03 AM, Devon Openheim via B4 Relay wrote:
> From: Devon Openheim <devopenm@proton.me>
> 
> msm8916_qdsp6_startup() increments mi2s_clk_count[mi2s] before calling
> snd_soc_dai_set_sysclk() to enable LPAIF_BIT_CLK. However, ASoC does not
> call ops->shutdown() when ops->startup() returns an error:
> snd_soc_link_startup() only marks the substream as started on success,
> and the rollback path in snd_soc_link_shutdown() returns early when
> that mark is absent.
> 
> As a result, a failed first enable leaves mi2s_clk_count[mi2s] leaked
> at 1. Subsequent startup() calls then increment it to 2, hit the
> "> 1" early return, and incorrectly skip enabling LPAIF_BIT_CLK.
> 
> Decrement mi2s_clk_count[mi2s] when enabling the clock fails, so a
> later startup() can retry enabling it.
> 
> Fixes: a78a42fb48b8 ("ASoC: qcom: apq8016_sbc: Allow routing audio through QDSP6")
> Signed-off-by: Devon Openheim <devopenm@proton.me>
> ---
>  sound/soc/qcom/apq8016_sbc.c | 4 +++-
>  1 file changed, 3 insertions(+), 1 deletion(-)
> 
> diff --git a/sound/soc/qcom/apq8016_sbc.c b/sound/soc/qcom/apq8016_sbc.c
> index c12b699f9..9677bf4c0 100644
> --- a/sound/soc/qcom/apq8016_sbc.c
> +++ b/sound/soc/qcom/apq8016_sbc.c
> @@ -206,8 +206,10 @@ static int msm8916_qdsp6_startup(struct snd_pcm_substream *substream)
>  		return 0;
>  
>  	ret = snd_soc_dai_set_sysclk(cpu_dai, LPAIF_BIT_CLK, MI2S_BCLK_RATE, 0);
> -	if (ret)
> +	if (ret) {
>  		dev_err(card->dev, "Failed to enable LPAIF bit clk: %d\n", ret);
> +		data->mi2s_clk_count[mi2s]--;
> +	}

Perhaps a cleaner solution would be to move the increment after the
set_sysclk() succeeds

Konrad

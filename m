Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796905338;
	b=PUhKdaTs0ZZKv4AtZLnC+Gb/iZASz/S8QO+TgpGGXJpaImoVlgx4QI35pS8ZIdQaulz2
	 rLVC3hsPRMsPUoVnbfJOLcOylIJP8P2ObOXswzAyQila61CU3Kc5KlZALvej6Rk2wKS8x
	 aVuv9EzjRvRnZ9ZsToSkCSTBg7MrWgLewn3PG5EwgWi9vVs0i4Frswg+Db+QQQJkKMoTM
	 Ek9f6VqrbDHhTvABwRb9gXdd24d6bsIGJ2OJHxXnnhbrKD+FijpiVnSd1sGmlQ7yozKMC
	 Hz2vH9fzx6MIkSszoyLcZeC+bEEqLzO+RfCNpSmtjC6zunnYBH2nE+I/MmvOxyf/u8g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796905338;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=Tva+5f+9FwaUVPtqXRZou9rQzQtYznHAWikxgO4S4yM=;
	b=u12p60AgcyHzA2izhVW5Y0nUskgA1L+w/iqeEKo3gNpJKX0mNutKiy6NGU88HCxwJeZN
	 vwT7RWEliPa0Eer4PMiW3jmvM1JPjYbHwnPAToQjsim3YnPzFD/0vioAXKzfP94RCVbK3
	 r6jtgydjKHfZyUdR6rWCl6HlEZyppDEM0vV9Fs/pPiCdr/RffIZ2R+UGsT3izejtltjML
	 cb8IEya4EZ3KlG9tHT7galst9lYDkbJdNFxKk+n/dAAIzQk/zZEh/BFp5qONFO7jcjY9Y
	 QYoQyEvu9n7gR8nX8+LdsGMorzrfhr3XkH6juC4MPlBo8QB2awxx/E6UHiXv55ZAxow==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Q1wmKnBU;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ItiIWlCJ;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4307E606A327
	for <linux-sound@vger.kernel.org>; Thu, 10 Dec 2026 12:22:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4307E606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Q1wmKnBU;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ItiIWlCJ
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BA6XZeD2749078
	for <linux-sound@vger.kernel.org>; Thu, 10 Dec 2026 12:22:16 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	Tva+5f+9FwaUVPtqXRZou9rQzQtYznHAWikxgO4S4yM=; b=Q1wmKnBUGg8lkSiL
	MSmDC/mgNhkIJbN6KnGSKrEnzU0bEl45gLgjJa/sZKcUb1HqniIB8lQaggrz37JX
	6u0MCpTCJ4sdxksiL8JQlcgK57SIkMFMtaGPU08K/XAq1E3w2NVAig/hVxK02VCR
	ZVDLAPNF9D3jLZRKj1hh9giKTyjONs8kPYAaAq8T72hYZR9oXq1M6c8kRenMT0uT
	CwRhocTTg1fF0BtPG0o5IWjm386owHQZwpqDn+mNNfKMbBNr0FOwi4kyTMN5VD3z
	DGwaVtGeX4zQUqjLhNCawJZtDnqedDcXiCbsLj7xxL2Su3vj2xoovAlKcHHtiSj8
	tNSECQ==
Received: from mail-qt1-f200.google.com (mail-qt1-f200.google.com [209.85.160.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jfb3bc4xp-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-sound@vger.kernel.org>; Thu, 10 Dec 2026 12:22:06 +0000 (GMT)
Received: by mail-qt1-f200.google.com with SMTP id d75a77b69052e-55e7c8ba388so4459441cf.0
        for <linux-sound@vger.kernel.org>; Thu, 10 Dec 2026 04:22:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796905326; x=1797510126; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Tva+5f+9FwaUVPtqXRZou9rQzQtYznHAWikxgO4S4yM=;
        b=ItiIWlCJul6HLDPVnbuyjdpqlm5EJSLnVST3h51TGQYOUCbTmTKiHSMyLSajbOFat6
         zK1F1Hrjfj2i5+J3wUMNsv+bskh903OP/m4LkzkXf8BH0agkXPbedktPmxIOvqs7WJXT
         x+koj/gZcI2xB5ahYwR1F/Z1jHx7LlcVdAy5/C0RefsxzpbO8QeEJinW+9yeVN+D6Sv6
         qwzhMf1SrELr73aVeyiEX+e8kKSqnGlwk7O2nfOkwmurG2B8u8fQE5SKj7JbpVZ1yAqY
         l7Zp2KxcT0JiNV1kvE4xSL6VXpK/uNHl04XOczQXn0wiYXy5zmc5sFK+GlkZfVmFy52T
         1JBg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796905326; x=1797510126;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Tva+5f+9FwaUVPtqXRZou9rQzQtYznHAWikxgO4S4yM=;
        b=F4mmvWj4zRZGJCY4hlBLo5ZtKL//5WgoNVUZjwVQmxPBnBcq3vJ3uNn68kzP4oENXZ
         TZ10eFirwjyCVl5UNUzXAzP0RY3abuBXLaxv8OP17POybjKI6/j7C5UoS48n/5CtRttz
         ICK90GZuRAfvSL64wrnAgGTjSB6ABVURv1lkS4TyuzqOMbsPwPPxiGbcfF6oaHbbjDaQ
         tlJUna9SD00TAVzNRHiEuedDruTpTTNtZxQ/2LiGQpHcjJxB5DJW0KyCyrB/SUz9JCuu
         PR6bRd/ZRowz40dwc8PqqjCmSHBM+kOKZtt1ElJoMUSuKxTYsh68akRJGcq7YJfD5VJ8
         RAUA==
X-Gm-Message-State: APuU4Z+CRrhhurTQQ1a73YPWh2j/0Qo/E2jOD97OpzRzkmbswsKpsAue
	cBaRdONUnhUEBJ0ko1bTJbfNXas9IyanBRLOtvMC4r9+kHy1ufK3+AjTg1tlJMNlmnuBcX1qD8Q
	jsciFb3WdVfVvhfrJenGvpnpy6IA1zOVXUCrixGqgDggDnQEk0F+/jh5vprNN82hpdroMWFkzkQ
	==
X-Gm-Gg: AZFdTZc1f2gB8X7SV1EEbW9CR0a9iJXLDLbY8g/QbzcfRuTbSDrHHjnNt4UOogxoa5L
	+z0YXwPFwKjNy2yyApsdomZvgUeb11J+rcR2EjSoYdNkp/zdvWLbn417NUH0dJQJ/PHM56pjq6J
	t6P7U0k1DhIHX6N542ipt0/wbmSWKodc5NAKtO7ljNdSe3GUIGgqLAKTQ49aztnKjXmjP6a2YtX
	V9WNU5RfX23TpKwEJcItsNwtSEKhzoW5nWOx1zp8l8VVSktxG3eAFpF6N0AHUDjIUXk2qGzc/X6
	bSSc9zLXf6qqdm0YDgJ2jkKyV7YuC0TRCgHq3662rotyrYJpHnSNUVhdwCugm5sSUtK9nT8udky
	oz1xtED8/BCiZ1C4t/KV3Umcma+wuBxqeBo9N8bfUQ6kCqHF6eXW/opXPM0bOQD19++4hTMA=
X-Received: by 2002:ac8:5d8b:0:b0:54a:a0ae:795b with SMTP id d75a77b69052e-55e7da49c41mr110432301cf.3.1796905325469;
        Thu, 10 Dec 2026 04:22:05 -0800 (PST)
X-Received: by 2002:ac8:5d8b:0:b0:54a:a0ae:795b with SMTP id d75a77b69052e-55e7da49c41mr110431621cf.3.1796905324883;
        Thu, 10 Dec 2026 04:22:04 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5597bf8e33sm188754466b.44.2026.12.10.04.22.02
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 10 Dec 2026 04:22:04 -0800 (PST)
Message-ID: <faffd6a7-e05a-49df-bad4-1eae087f69c7@oss.qualcomm.com>
Date: Thu, 10 Dec 2026 13:22:02 +0100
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
Subject: Re: [PATCH 1/2] ASoC: qcom: apq8016_sbc: only set default MCLK on
 internal codec
To: devopenm@proton.me, Srinivas Kandagatla <srini@kernel.org>,
        Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>,
        Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>
Cc: linux-sound@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        Stephan Gerhold <stephan@gerhold.net>
References: <20261210-apq8016-sbc-ext-codec-v1-0-99401bdd1121@proton.me>
 <20261210-apq8016-sbc-ext-codec-v1-1-99401bdd1121@proton.me>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261210-apq8016-sbc-ext-codec-v1-1-99401bdd1121@proton.me>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDA0OSBTYWx0ZWRfXxpCO7KoQcny8
 nyPQ0ZSkV3vrqqBG+BPvjQUBgxkJ6BNhscILQT7lAKwgpwL2xoDUZ6P6b4LIClWyW6amphbau8g
 uDGJ0jBUMbBQr6Jz2op4/4qBrHerbEu2pEcO3qwJmo+XNdq1YJNTlQOpgB7QDeF9REO98Uz07ZH
 I9+lU1jTbIhxELqoQgSj8dKd6h2hjVJmrpvakdRFbzcjyBLEgciRgT8osRQxIjCnRNg0Gkt9bFh
 QTPVI9Kq/56gLZvdpvRBTb/Kvcm2QGEc1YGeckOrrtGXn9D/aewg4hMYWoWegOxtRDAgU4rFLF5
 Ia2bjIuKNVnHRQ+l1ZMGTayHRnRuDor2gIHwB3OfhfG8A4bJEsA3gobBON9riBge6j+4q7lGWo+
 UfxqDJq/occ/jbTFF77EL/LGBtHUPA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDA0OSBTYWx0ZWRfXzf4a8JFWJ5uJ
 CnR4JYovNOtd/My6JOwfqEF4OUtwFDmCpFc1Tsxww/+f4jVSiVq2ydEu3caW5/Zoam93Db+WRyk
 oah1RbhwhMoYJkS131X5zaV02sLnhBU=
X-Authority-Analysis: v=2.4 cv=WYSZ+EhX c=1 sm=1 tr=0 ts=6b1a996e cx=c_pps
 a=JbAStetqSzwMeJznSMzCyw==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=4UA5glcI0jZMdOEpajsA:9 a=QEXdDO2ut3YA:10 a=zgiPjhLxNE0A:10
 a=uxP6HrT_eTzRwkO_Te1X:22
X-Proofpoint-ORIG-GUID: SdCMyWcdhPvgeYP-KtI_uqBe_MLDhq7y
X-Proofpoint-GUID: SdCMyWcdhPvgeYP-KtI_uqBe_MLDhq7y
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 adultscore=0 suspectscore=0 malwarescore=0 bulkscore=0
 lowpriorityscore=0 spamscore=0 classifier=typeunknown authscore=0 authtc=
 authcc= route=outbound adjust=0 reason=mlx scancount=1
 engine=8.22.0-2612040000 definitions=main-2612100049

On 12/10/26 8:54 AM, Devon Openheim via B4 Relay wrote:
> From: Devon Openheim <devopenm@proton.me>
> 
> apq8016_dai_init() currently calls snd_soc_component_set_sysclk()
> with DEFAULT_MCLK_RATE (9.6 MHz) on every codec DAI in the card,
> which only succeeds on the internal WCD digital codec and fails
> with -EINVAL when an external codec implementing .set_sysclk
> (such as cirrus,cs35l35) is attached. Scope the default 9.6 MHz
> MCLK configuration to "qcom,msm8916-wcd-digital-codec".
> 
> Keeping snd_soc_component_set_jack() unconditional for all codec
> DAIs in the loop preserves the existing jack setup behaviour for
> both internal and external codecs.
> 
> Signed-off-by: Devon Openheim <devopenm@proton.me>
> ---

I don't know the audio stuff very much, but that sounds like this
set_sysclk() perhaps shouldn't have been here in the first place

Konrad

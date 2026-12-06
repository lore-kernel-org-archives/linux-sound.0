Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796592526;
	b=C+4/yDmoVTTp+Bt1mt9jlq+55DE//ffTH11zdu7LONco8WqasOWKv7/zCguA+/waXn1W
	 vTn6L5JqyDImn/DBKz53hutTfMNguCc1hSoA9x9/X4InD7zYsvw4yQOlCboVqAGkq9yPh
	 o8wC7EVy61Z1b7PW54BjQER8th2uRGEDn+N22bzvzEVt6g8ha9WSs7bkG2hC7roQwg5+1
	 6IssjS3x30xN6PTEoG67LkO7qQxW3TjfnGYTIgYcR79HcOXrWEqpk+R4r/uVYgmsrEuEi
	 Nja+7VypBU0omI/bJs3qW3efdzBMsIlgQgtl4e0wikTeEsUcTRwQ3Bm7BGIFeSPrA7w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796592526;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:From:Content-Language:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=TuDdl7vRhUpksRbRjxAJUckY+oLlP78NqR0r6U2XEBo=;
	b=cJL9Oek30jjXrfBeF7jfaPfTMKtYek2XSu1JlOVwNUMaoLoWyA3v9m68mpLx8MbEFNrV
	 7iPjJAkJyQHnOXJeoV6ii7gr5dTW/EOZUVgOdZwzGs6F7RqwvJgOTxQ2B+4+JufrgF1/J
	 ZzlV73xPq+BYn3YFFYz4gyO8OIiJ5L5dqFKkthAOt9BpxYq/qUzpEbKtwcQrAwByHXiu9
	 7aSedjVW7b4zULI01apoN8BCB4CuG6V5Lz0YcB7nKXgPAKFJKF49JOerlggjneIAUurp+
	 IgO38qVgp3bsMVMFdZMKSUAXAEDEx6XQDcnLhGzlgJf/nJmDIaWMvf81ASeFN6YBLWw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="ogVMXa7/";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=auE1UTo6;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A923C606A322
	for <linux-sound@vger.kernel.org>; Sun,  6 Dec 2026 21:28:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A923C606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ogVMXa7/;
	dkim=pass (2048-bit key, unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=auE1UTo6
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B6KbhaW3788009
	for <linux-sound@vger.kernel.org>; Sun, 6 Dec 2026 21:28:44 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	TuDdl7vRhUpksRbRjxAJUckY+oLlP78NqR0r6U2XEBo=; b=ogVMXa7/nGleLXNp
	mfiQcl4ywfzBleTxHJ/TY54LGj/vffqd3bKy2MnFEQmQhFQg7Y8Nmlxa3z2wgDfF
	IhhtenhqUCFlFd2gdoRRwOUKGX/qM7w2ZufxNOheLHxOEZvAvW+f95MjZNFiLdK9
	GPFy8x9h+xN2CJO0E/12CqVoihT8dhYAvOHxhCjKO32KRSCFendA8J9bihg6hhkb
	raCXpO1U40WkktjgFyvjczwBzMNx37bOyhJjIgvRhjxnQFhZOv2+Jgsi9wP8RogO
	m0aEt0XtGg2dVkeedOrh2NZTXHkHbqgVZOpDVPGk1B5D6CVUc0ZL6FEcj2lIg+vl
	wf27IA==
Received: from mail-vs1-f71.google.com (mail-vs1-f71.google.com [209.85.217.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jcbnvvhqp-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-sound@vger.kernel.org>; Sun, 06 Dec 2026 21:28:44 +0000 (GMT)
Received: by mail-vs1-f71.google.com with SMTP id ada2fe7eead31-7cc4149b885so2121676137.2
        for <linux-sound@vger.kernel.org>; Sun, 06 Dec 2026 13:28:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796592524; x=1797197324; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=TuDdl7vRhUpksRbRjxAJUckY+oLlP78NqR0r6U2XEBo=;
        b=auE1UTo6Zre4nVSNDn3Xq58VhwLxzPIoRqepfD68w8EzZo2a9Q2BhrEaExd0UFiCKf
         QOV0ZihjaibdY7hljJ8ibXU25eRo3I4FnzbURjbfCINyYBsGzw1y1QTo2nAAJrbH1BEN
         BmlB8D0k/pOSvAtS39pDEh58W2V+aRa5yvCYhMDXjvrl5ZfYYerc5xtr94Nc/BsyUrjl
         xrV6aDqpWL7MP715C71nn47MT7Kh5Ge4ZE1lYGYoektROMWWLwFTxAqYaXG5qILfiP1v
         9j54arXNjRG3Xbac3ii48ytoJjP2GPgYVbMlQ3YvC4GzPUNOnJ9NGe72O23g3Vic+GC+
         Z56Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796592524; x=1797197324;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=TuDdl7vRhUpksRbRjxAJUckY+oLlP78NqR0r6U2XEBo=;
        b=aBEuowlldBPiMIR0wwNG3BQFqdyg+2hHM1Fq1XMxvjuSy4+MhjVrKunDihrG0y0Uzz
         i0KUjgD759TB7lpH0VchWdtUs724PPlr5YJLpsrRyrmCtR3hC2AYqO0+MgpZ9D7QEKdq
         63rVV/bdTBWxlOMH9FLCuZUk8ZQgWn1hxzFO0ssaE3k2atCANLUZnvFCCx1OE2PnuPzl
         tlwKt18fVMUSK9HALP9yJcKRzHHa+wYvMIsA7LesqACA73nwnsB/+EPArX5mEWpkW+z4
         Dc3JlzFU5iveFN1swDVR1pBILtngMb9hrG4sL+QK5F9nFjV6H3eLyebB+8GzUoWvu47G
         oi4g==
X-Gm-Message-State: AB4q+uEswoubE4hSSfwPXjMw6PYMHnlOK2Pp3DzxQPQ6Cp80BFrttAAW
	yAg3wmChpb4OoTMnTscOrG/k6QmqH/4Apb8k5ikbGwW6uVlaj8oPqsmFEabLYurZt7ZPC7UHrMy
	TKDyB7+Diii8mxwXVokcYQkOtfXL5/MBsCZ7u6AyafcuwmVna/MF7pg+t9YU0Y+Paqg==
X-Gm-Gg: AZFdTZcLzjJLLEz/rtPUhUNHxXEPR7bJSiIMev1FARAXJ+pO6qmypW8o7v0UkfBXQ/a
	MDvRtFcR34ysgibxOEpiLyvrPJBT1JWRp0QprkKP2Zr91D2AmcHsbzahbSNm7kMl7EVL3SKepEB
	fBmyYqAu2z9mHiwEcvfWnGdqkdBfsZokvu3NUs3dgCyHXhJjki8FQhJopCfsi0Ltca0marHYdka
	7IqTswizqoBN+Leno/+zcXl5A6M3VTu0KOqOofci6ZInVRi2moONkjphNI2FlR6NUbg8BRk9bqq
	Fm00hQ5EsqcZfC/8pV2l1ZaONgMh7x0CgYdrbKGZmieIj7yXmippsF6lORdQmZrPCB8iUCgx/97
	w3nuYBWUvJXYrJbCB5f0mo9tKbGEMX+Sop+oFe4oFhTbr08pEz4ytzXBN9WRZVvvhbIoYKO5TUo
	r+
X-Received: by 2002:a05:6102:5241:b0:7d0:6cf3:d8f0 with SMTP id ada2fe7eead31-7daec7a7a89mr7349952137.18.1796592523671;
        Sun, 06 Dec 2026 13:28:43 -0800 (PST)
X-Received: by 2002:a05:6102:5241:b0:7d0:6cf3:d8f0 with SMTP id ada2fe7eead31-7daec7a7a89mr7349942137.18.1796592523174;
        Sun, 06 Dec 2026 13:28:43 -0800 (PST)
Received: from [192.168.68.120] ([5.133.47.210])
        by smtp.googlemail.com with ESMTPSA id ffacd0b85a97d-4d174fe6fbcsm20087032f8f.58.2026.12.06.13.28.41
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 06 Dec 2026 13:28:42 -0800 (PST)
Message-ID: <86cbca62-4465-45a8-b99b-f443abca45dc@oss.qualcomm.com>
Date: Sun, 6 Dec 2026 21:28:40 +0000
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
Subject: Re: [PATCH] ASoC: qcom: audioreach: Fix payload_size in
 audioreach_shmem_set_media_format()
To: gollusciolorenzo@gmail.com, Srinivas Kandagatla <srini@kernel.org>,
        Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>,
        Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>
Cc: linux-sound@vger.kernel.org, linux-arm-msm@vger.kernel.org
References: <20261206-audioreach-shmem-payload-size-v1-1-9a61f46e9bb2@gmail.com>
From: Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>
Content-Language: en-US
In-Reply-To: <20261206-audioreach-shmem-payload-size-v1-1-9a61f46e9bb2@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: hZ7vky2-jtE-RCUPUSdzeaUWjE3LI0iB
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA2MDA2MCBTYWx0ZWRfX2xbfMjxozVjG
 GPHK35fbdl4LJdMunHtgHRRv4hgcID6rnqWCIdOa7bHzMIuMe2O3iLe1a7Qkygoou8rySjHPhj8
 HuN/3rsxt7qho5btx/hT7PqA6HsicnvfExwLVXamoRWAHxWvMnBtWGSEiIUDRxGHS05Z61Pvtty
 Zog7ZgZInmUwjkqiRZWUDOdBFLHRtSBsDZS25k9hMxrmVG2GmhFDcKOJBCxEb/gzfSQm3IXSjfF
 d5yGwOIpw/DkL0a2VvbZJTyrqNNIPoiL9XN0FeZSavViBmnu8w7cZMddrUaFkoHNs7uQrC3Qq0o
 T5cYcgC3vKzl6FDBRULA/HnCoB1AvOxdY4rJqG3TCxL7ui1jgxch2mnAmuFNqwbUz1UVBGJead5
 PM/OTGi3MZGUXK1ewOkcEngWH6MvJ/zZzQzNOYldr1l7TqRXUU175pCkAKo5v+tcqpe4I437Qtk
 2F3GqcQ003gk0HmyG9A==
X-Authority-Analysis: v=2.4 cv=N5e8hG9B c=1 sm=1 tr=0 ts=6b15d38c cx=c_pps
 a=P2rfLEam3zuxRRdjJWA2cw==:117 a=ZsC4DHZuhs/kKio7QBcDoQ==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=pGLkceISAAAA:8 a=cKvQlzixOVNTAqNa8CkA:9 a=QEXdDO2ut3YA:10
 a=ODZdjJIeia2B_SHc_B0f:22
X-Proofpoint-ORIG-GUID: hZ7vky2-jtE-RCUPUSdzeaUWjE3LI0iB
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA2MDA2MCBTYWx0ZWRfXxleCaKXn39aN
 SVjz5k8YWIv1OHd4VvZ1F/MfJCnUpVEQWx4SfA6H9pxjOR6GkVlJbE99otoC1O5BnnTgfJKBTrZ
 GHPPv0UerWgCwZvkmHKarTf8Pu1nLyQ=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-06_06,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 lowpriorityscore=0 suspectscore=0 adultscore=0
 priorityscore=1501 spamscore=0 malwarescore=0 bulkscore=0 clxscore=1015
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612060060

On 12/6/26 6:52 PM, Lorenzo Golluscio via B4 Relay wrote:
> From: Lorenzo Golluscio <gollusciolorenzo@gmail.com>
> 
> In audioreach_shmem_set_media_format(), payload_size includes
> APM_MODULE_PARAM_DATA_SIZE and 8-byte alignment padding from
> APM_SHMEM_FMT_CFG_PSIZE(num_channels). While param_data->param_size
> subtracts APM_MODULE_PARAM_DATA_SIZE, header->payload_size sets
> payload_size - sizeof(*header), leaving APM_MODULE_PARAM_DATA_SIZE and
> alignment padding in the inner media format length so it exceeds
> param_data->param_size.
> 
> Compute header->payload_size with struct_size(cfg, channel_mapping,
> num_channels) so it matches the exact PCM media format payload size.
> 
> Fixes: 25ab80db6b13 ("ASoC: qdsp6: audioreach: add module configuration command helpers")

can you please help me understand the failure usecase here, how exactly
this is triggering any failures.

> Signed-off-by: Lorenzo Golluscio <gollusciolorenzo@gmail.com>
> ---
> Verified on Qualcomm SM8750 (OnePlus Pad 3) against C.28 ADSP AudioReach
> PCM playback.
> 
> Tooling note: patch formatting, upstream linux-next verification, and
> changelog drafting were assisted by Antigravity (Gemini 4 Neon).
> ---
>  sound/soc/qcom/qdsp6/audioreach.c | 8 ++++----
>  1 file changed, 4 insertions(+), 4 deletions(-)
> 
> diff --git a/sound/soc/qcom/qdsp6/audioreach.c b/sound/soc/qcom/qdsp6/audioreach.c
> index 5b5289bf6..d439e2ba3 100644
> --- a/sound/soc/qcom/qdsp6/audioreach.c
> +++ b/sound/soc/qcom/qdsp6/audioreach.c
> @@ -1278,12 +1278,12 @@ static int audioreach_shmem_set_media_format(struct q6apm_graph *graph,
>  
>  	header = p;
>  	if (mcfg->fmt == SND_AUDIOCODEC_PCM) {
> -		header->data_format = DATA_FORMAT_FIXED_POINT;
> -		header->fmt_id =  MEDIA_FMT_ID_PCM;
> -		header->payload_size = payload_size - sizeof(*header);

How about
header->payload_size = payload_size - APM_MODULE_PARAM_DATA_SIZE -
sizeof(*header);

?
--srini
> -
>  		p = p + sizeof(*header);
>  		cfg = p;
> +
> +		header->data_format = DATA_FORMAT_FIXED_POINT;
> +		header->fmt_id = MEDIA_FMT_ID_PCM;
> +		header->payload_size = struct_size(cfg, channel_mapping, num_channels);
>  		cfg->sample_rate = mcfg->sample_rate;
>  		cfg->bit_width = mcfg->bit_width;
>  		cfg->alignment = PCM_LSB_ALIGNED;
> 
> ---
> base-commit: 29beb21c21ada7207692b2d69fc58dcd15dab6e9
> change-id: 20261206-audioreach-shmem-payload-size-ed18481679af
> 
> Best regards,
> --  
> Lorenzo Golluscio <gollusciolorenzo@gmail.com>
> 
> 
> 


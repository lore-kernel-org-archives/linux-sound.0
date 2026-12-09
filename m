Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796813168;
	b=bPCmtXPn7vMO5WL/QNR7t+2NpsDRgrc5Xe/wu/RoEtBKlFaQp4XWqwzZOJ5zcF7c8R3h
	 4jQYYfXovsPfHYM5ZFvolApkC+HO3JQDKgF2dt4fuFYJuD9N4qYNphZHGsP7bDj9NtjBU
	 cBGGZpuXu5P143RH6verD6glRi8uz6HYNCPSgP8pMqYwYot7emrVgA5mdY3/iZ/Jvfnpw
	 ngmhMsfjybi+Uxp0YKuF7jU8QJBVlUKti30YdQIQ8HVCFrAYPmVhahhewV0V4/gf4s4RH
	 dqvruqpppGE/nfqyOajAb4zkCMBtCBPySKJuo93X0j2AkKVPRPhlU9JQXx5MYsclDaw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796813168;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=ry7mDaltdAD3lJt/HG5AtM/yk35Y24TOkpsOpbzNdPg=;
	b=2UlzTY1mtkSso+vMS3//fMhkG3wQSyr2OGWGn/uBzIn0mVTg5p2J2llsnQp02eQ/W80A
	 V5qF3q66YOXe1h5aZbRDq/3o4gVMWhN1le2RVit29yKT66+jmu7xdYWd57PjobTlAd4bm
	 4bK+HPa5lJnBYjzayrYM2n+W6FYXg8U/lFxRnGcsdWvjKQPv9GZ2oxuCysOAOp3NEBgUS
	 UveoqYHgKSj+zI9/iW72uJWm7oz2A4Z6g3ZgNQtWXXA1EJaVT8XUbc5rZ4125YhDoq788
	 fJaJ3/cr8xTo2CohwqrtZtgiMq36aS/YYD/zhsfG8sv6YXx93fxc6oCvqu2gc/0A4yw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=l2OjotR7;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=RRqaaDwV;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EC01B606A31D
	for <linux-sound@vger.kernel.org>; Wed,  9 Dec 2026 10:46:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EC01B606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=l2OjotR7;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=RRqaaDwV
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9ASi4t960329
	for <linux-sound@vger.kernel.org>; Wed, 9 Dec 2026 10:46:06 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	ry7mDaltdAD3lJt/HG5AtM/yk35Y24TOkpsOpbzNdPg=; b=l2OjotR7wA5bVvcd
	KCRlHjsI9BX3tXlln7uEiHoCdkx7VixZSrzekB1QXVNbLoANMrRjHAGcwFjLgeas
	k8DsrWb1gzVrrJM8n0PC3FyS7BVF9OX9ThnHMYl6thzX4yNxJvlLypDeT0U8f4Ae
	OwpChXQVA+Pjrsokaqhbjla1rEFSoZqR6EJgAN0cLmpeSTjRFrBQoQd6Y74/uk16
	2rhKpjsw5plygMjdB4wuaY7VwR2DG2cPD/Wtj8CEZXC/bErALvtNhywJJSjErwRH
	XdqqCSg71a9GS0e9AbqPojvnd7sUDJ5NnnEZhYc8WzJGWlEses8zcNw+e+upWgfJ
	rJGNVQ==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com [209.85.222.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jerfh2ydm-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-sound@vger.kernel.org>; Wed, 09 Dec 2026 10:46:05 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-9460411fce4so12406685a.2
        for <linux-sound@vger.kernel.org>; Wed, 09 Dec 2026 02:46:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796813165; x=1797417965; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ry7mDaltdAD3lJt/HG5AtM/yk35Y24TOkpsOpbzNdPg=;
        b=RRqaaDwV9FRRpLS3BVNna4Z0BtMLKo3PcxqRin+iQQ2iv0B76S0pXnYZFonnO3mhTY
         DrLHO/OdsnNInC2p8k7YgDRUIQjqUEKGmVoxkw+U8rThoY92DXDhzJ9zBZedfXQZwCqE
         3D8x9Bv/qLrSPXs1cVptx4dTK5QRevtlXF6eXYh7Enno5a2cFR26Rv6f0ZnMYCl7iSQA
         wDTuPeU2UR6CeBl+cORz3hgD1ggCOLFLbrF93TFHyAiasmpc90Ts9/VJuG9m8RNwJLZp
         cLovtyQBzVAgtLdNKv3yIEXRLksgL65mg4AnB2Skid8qYdkKZWMPxyyyM+PAC3qHoyuv
         wZtA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796813165; x=1797417965;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ry7mDaltdAD3lJt/HG5AtM/yk35Y24TOkpsOpbzNdPg=;
        b=vUB380pfEHAsgAqzlAfPqyh75QGZFc4N92dX96DeBZAifZ3wuzoKPm4p7p5Ns7xPS4
         wwyJE6aFSwkAc/ARd+oFe2q1lMYUbxulSnGw2t3C4YOf8TSuoxX6W4ebmof7fOFix9t8
         IEvY1vycN/3s40C9drHdLgVOmB8XnMwxcdIMXw89w72m1+tgCCyIJ3rXpnXF61kXf/FF
         ziUI/pk6F6bDJN2fHIff+VApSAW8UoA8vzcStyDpTcw9QH8MRyi5XvU7oGMYhnNiiPJU
         /n2WWzbjd1d6SiS+5BclMOzB+9kWX4k+If86ahfBf8VMRjqic7J+r5ivCaZ9d+msDSSA
         FxeA==
X-Gm-Message-State: APuU4Z+JINQBaRR669kxOnoq3d2f14INOWRHECe1jsttHFGua/9MTZ62
	cVzi4x3O/ng8WNi215ga0KSRm9hlYY06JDHuQ0IqWD9/w8+jd4Z6kaTXEu1GE4/ZD1wTBpiEurr
	DL9tKZh853WnqdKRW1MrJfYoNMoB+qziF3zFa3mnJswasy9KdDgIWZasG7d4o4r9CaA==
X-Gm-Gg: AZFdTZddbP70NTRmzUiLjEBDAM0968ssmShFVGbzGPi3YXqWyqdcG62rdiLjjW5B5BE
	NRb153SNRDCzs0MDCN0Dg7KQUUxMrqS01migA0Sl3J8biZMp5NcapooCbE7yJ25ybsPF8X8cArs
	lAx4stjmSO6I6ltJWiLTzaZnyXfGTBQwF4MKOA7dywjAwPAi06GoFGgbmpciYwuKm7CXtVgMRAB
	5ljvG0hMmdBkCvcuUN3Fm2eO2iceCIpHCfB5h2/CRPYOpQqaDJhK4snaYH2n2ShkvX4ZZdxGz7k
	LD+49l/qhaOUX90vmrb6rdJszSR5QNeoiDTW7tZACUILk9TKA/MREg3bZte+iZN14gEqjmLS5ID
	eDU69qrHDtrBB6H8zC2yKPuVqg1w9RAagcgSR4He7EAiQk4bNZ6CU5C07KK5PS8TsIrDN8A==
X-Received: by 2002:a05:620a:a409:20b0:949:6fa5:1edf with SMTP id af79cd13be357-94ac93181cdmr124544085a.1.1796813164999;
        Wed, 09 Dec 2026 02:46:04 -0800 (PST)
X-Received: by 2002:a05:620a:a409:20b0:949:6fa5:1edf with SMTP id af79cd13be357-94ac93181cdmr124539685a.1.1796813164301;
        Wed, 09 Dec 2026 02:46:04 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6be6caf4125sm594549a12.20.2026.12.09.02.46.00
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 09 Dec 2026 02:46:02 -0800 (PST)
Message-ID: <9a2a964f-cd6c-4608-908b-e050f57d9c0d@oss.qualcomm.com>
Date: Wed, 9 Dec 2026 11:46:00 +0100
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
Subject: Re: [PATCH v2] ASoC: qcom: apq8016_sbc: fix mi2s_clk_count leak on
 startup failure
To: devopenm@proton.me, Srinivas Kandagatla <srini@kernel.org>,
        Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>,
        Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>
Cc: linux-sound@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        Stephan Gerhold <stephan@gerhold.net>
References: <20261209-apq8016-sbc-clk-count-fix-v2-1-4e0a3c387e3b@proton.me>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261209-apq8016-sbc-clk-count-fix-v2-1-4e0a3c387e3b@proton.me>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDAzOSBTYWx0ZWRfX5LPFfVEhIOo6
 m6JZjVs1TEe+m0qvJYGZ5EGOvoiIRVGyTmJRDNLE/w6WrlYqnZIL6RIlgwgoa5gFS2mVYPvLwS2
 tAmapJqjrDP/hc7ChRKBt3VkwSxd3TX8ocn3yAq0rZLsf6yrvCuv/GZXCkd7PMxeYtsDGZuz+3J
 ExAY9pUj/pL51I4mCGhg8SCXtJ2d4S9h550gTvpQkhOluKgKQUPsBcVFjOEUzF+8wt1ZLZNToP3
 NvGdYjO9hZ5mUc3S59w2+NQZAhgu3O98Ad2NhQ1WRRUyublZYJ5sT+usBIm34X7H43YF2kgmLjb
 CV/eDL1idZ92bBIz2q61UzeWs9PAzslcFztS7CSEqIDvXEKtYRPC64cNcwAVXgtuZC5/o3DMphH
 qFTGkKsLhhGs8xcylTyVXUYYBtOpOpR2qkZfRDEn55wsaLYQP11a0ctQBm70AC11f+lWJT6XAyl
 OnlhmAAyhbpZL5mHCQw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDAzOSBTYWx0ZWRfX+0J09gUWYhwH
 Bpko+DHgyJWOI+5LabONQ7HpoIkixbfKst7Qmh4hoDdWq+ziNsqw7cPVRwrXJshaNiAF0beUJYZ
 P2FVkY1OtWbE2xgUrSCUZ7WvUmbC9ps=
X-Proofpoint-GUID: 9hQkO92z-ko_GMW7LMZ4BKYmJy2eQaG2
X-Proofpoint-ORIG-GUID: 9hQkO92z-ko_GMW7LMZ4BKYmJy2eQaG2
X-Authority-Analysis: v=2.4 cv=Wv++otfv c=1 sm=1 tr=0 ts=6b19316d cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=gSoJXvJPVkI3RoA95J4A:9 a=QEXdDO2ut3YA:10
 a=bTQJ7kPSJx9SKPbeHEYW:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 bulkscore=0 spamscore=0 clxscore=1015 impostorscore=0
 adultscore=0 malwarescore=0 lowpriorityscore=0 priorityscore=1501
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612090039

On 12/9/26 11:24 AM, Devon Openheim via B4 Relay wrote:
> From: Devon Openheim <devopenm@proton.me>
> 
> msm8916_qdsp6_startup() incremented mi2s_clk_count[mi2s] before
> calling snd_soc_dai_set_sysclk() to enable LPAIF_BIT_CLK. However,
> ASoC does not call ops->shutdown() when ops->startup() returns an
> error: snd_soc_link_startup() only marks the substream as started on
> success, and the rollback path in snd_soc_link_shutdown() returns
> early when that mark is absent.
> 
> As a result, a failed first enable leaves mi2s_clk_count[mi2s] leaked
> at 1. Subsequent startup() calls then increment it to 2, hit the
> "> 1" early return, and incorrectly skip enabling LPAIF_BIT_CLK.
> 
> Only call snd_soc_dai_set_sysclk() when mi2s_clk_count[mi2s] == 0 and
> increment the counter only after it succeeds, so a failed enable does
> not leak the count and a later startup() can retry enabling the clock.
> 
> Fixes: a78a42fb48b8 ("ASoC: qcom: apq8016_sbc: Allow routing audio through QDSP6")
> Suggested-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Suggested-by reads "I didn't intend to make this patch, but Konrad
told me there's an issue and following his suggestion I fixed it"
whereas what happened is "I found the issue and Konrad pointed out
a different way to solve it, as it tends to happen throughout the
review process", so the tag doesn't apply


> Signed-off-by: Devon Openheim <devopenm@proton.me>
> ---
> Changes in v2:
> - Move the mi2s_clk_count increment after snd_soc_dai_set_sysclk() succeeds instead of decrementing on failure (Konrad Dybcio)
> - Link to v1: https://lore.kernel.org/r/20261209-apq8016-sbc-clk-count-fix-v1-1-a5331fbe8dbb@proton.me
> ---
>  sound/soc/qcom/apq8016_sbc.c | 17 +++++++++++------
>  1 file changed, 11 insertions(+), 6 deletions(-)
> 
> diff --git a/sound/soc/qcom/apq8016_sbc.c b/sound/soc/qcom/apq8016_sbc.c
> index c12b699f9..c9e01e821 100644
> --- a/sound/soc/qcom/apq8016_sbc.c
> +++ b/sound/soc/qcom/apq8016_sbc.c
> @@ -202,13 +202,18 @@ static int msm8916_qdsp6_startup(struct snd_pcm_substream *substream)
>  	if (mi2s < 0)
>  		return mi2s;
>  
> -	if (++data->mi2s_clk_count[mi2s] > 1)
> -		return 0;
> +	if (data->mi2s_clk_count[mi2s] == 0) {

Another way to write it, keeping the early bailout:

if (data->mi2s_clk_count[mi2s]) {
	count++

	return 0;
}

snd_soc_dai_set_sysclk()
if (ret)
	...

count++

return 0;

> +		ret = snd_soc_dai_set_sysclk(cpu_dai, LPAIF_BIT_CLK,
> +					     MI2S_BCLK_RATE, 0);
> +		if (ret) {
> +			dev_err(card->dev,
> +				"Failed to enable LPAIF bit clk: %d\n", ret);
> +			return ret;
> +		}
> +	}
>  
> -	ret = snd_soc_dai_set_sysclk(cpu_dai, LPAIF_BIT_CLK, MI2S_BCLK_RATE, 0);
> -	if (ret)
> -		dev_err(card->dev, "Failed to enable LPAIF bit clk: %d\n", ret);
> -	return ret;
> +	data->mi2s_clk_count[mi2s]++;
> +	return 0;

nit: let's keep an \n before 'return'

Konrad

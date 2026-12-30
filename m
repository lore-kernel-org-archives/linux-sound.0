Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798610235;
	b=SXyn3uggvbgpDsF6PsakrODn9t3MSzrkfnWEVo9z6qXHUANEOib0rhfiq4lLBzJTapR7
	 i2nGo78AqjR6qMew4noaX/OVgUPd2Y6MoMd7QymEIGPLzFn7oRgVeTNk9dn15E0FulCB+
	 4rtk84gJAqzzc0Iwi1usSOMmOHQvaB8w7gx8IklYeYm4VRkabTXyBA9yiixKp0OAtLCff
	 tU9AQMXHQTBzzkPF2A6HwQhEo5zsusTXAUvzGI2EQFS6O+Drghd9sv1tm+Z93L2v+UDcI
	 hRyVZroizXwiYyJBI8MZBb/N4iAMFYpbvnRlga0R/G8oFUYd8m5GKdIcrXGMcg87doA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798610235;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=I+aGtxnuD7/2xnsI7wBxazWjVHEdkaVqJuZb6jZ4cMU=;
	b=1S0b6pDF3Y9iJhj8IBk8+02SCBemDaYjoYvOQjQdJcY9rbFDpLozuPdIOojbB176khRI
	 3Md/ecLrpJY3dZauEsC2TJXeeeHLtOcW9sRjLus+ozJzxvALFD8foXkBURuP80u5E1EEU
	 mQ3V02HIi+CfzjG8tVUO0uUuyy0biebnLw798cwx7cJjz5ztlxUMADcLwUxShdvs0odF0
	 Vj8D19KXpUM/hcZA5Up/k/VdE3GpP1c30jd3y7BmCXqN978GTI5S4VDEC9xZOoHI0X+2d
	 KfR2XwYNu4quhGUriNLPPI+DurZ7dEKNSUVAR3LGTaJTVIE5QAuNvVJJgeRWEOTw5bg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=IMq9r4xP;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=HexY36kC;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C7A81606A31F
	for <linux-sound@vger.kernel.org>; Wed, 30 Dec 2026 05:57:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C7A81606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=IMq9r4xP;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=HexY36kC
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BTNcZjY1619794
	for <linux-sound@vger.kernel.org>; Wed, 30 Dec 2026 05:57:08 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=I+aGtxnuD7/2xnsI7wBxazWj
	VHEdkaVqJuZb6jZ4cMU=; b=IMq9r4xPqpm4CZj6agzpjq5Fjwqtl34sEQZT1Cvm
	oUijuQLlGZTjsWcH2JroUtsjrz2bwqDMbEP9Fw8UrZUrEeci3FJr38zRGHae07Hy
	Z5zkc6xjQbgMR1/ySIp5917+AkvgVumpAWPw89hqAca/x+h0s/sJKL+mUpSOLkUx
	D8eJjab3caj/H+sRAS7Ts6pHCo7w0TWFVMN5KlhLkqkOcc1eqCc9puT6g+9jHkkv
	AqHOxdXDZTIHAp/t6Vh5caHacvs+tkdBqL1wX48mkXKafMiWuiZGk/HSqKMrjB22
	OVModwCexLzHt5+0xU0VUXHmnvj+B6MiR/CXmmT8IiTtCg==
Received: from mail-pl1-f200.google.com (mail-pl1-f200.google.com [209.85.214.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jve9xadd3-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-sound@vger.kernel.org>; Wed, 30 Dec 2026 05:57:08 +0000 (GMT)
Received: by mail-pl1-f200.google.com with SMTP id d9443c01a7336-2f7607efe98so73172105ad.0
        for <linux-sound@vger.kernel.org>; Tue, 29 Dec 2026 21:57:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798610227; x=1799215027; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=I+aGtxnuD7/2xnsI7wBxazWjVHEdkaVqJuZb6jZ4cMU=;
        b=HexY36kC0RNEx8CooqX1dh8NEr4FT3cP9tYhfOnZaC5f9JrnVq+bl64QNTM3AMccpu
         xsqDj8Yq7wsHYnfIJFss21PVX/Z/Hyrm0bymGD/xlGU380XNLd3v/bx4ZQbCO3GudWOg
         7lN2pQvSnAFchf28nl0UZBxFXXecnW3HhJJeG34uXnZaKKMJ/00OAC3xCOz6LdACTh9R
         FMl8P5C/Rg/B0/DEDCEvRzLIvkJLTeGebfzu6/VjGiS8HxscBnbVtDkX1TC5/4ijk9TP
         daYDMQKHmDbY6XQEiX0OLZkp4xssbFXoWku0j0CRvmbpBfimdjVPhr9Bgb5PF8I81a9k
         7wXA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798610227; x=1799215027;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=I+aGtxnuD7/2xnsI7wBxazWjVHEdkaVqJuZb6jZ4cMU=;
        b=PSoepr7e3qIBeTlWH4TA301qEVcjiRAw/Od0n/cqDUiiWq2l1FmePeitQdrN9bsgxa
         T2zCsKR3Jq8NeyuffLUqNDfAa4x6DJ3rD2yalCHYch0nG0n9alCfssWq58Hvh7yl7Pcd
         qALcf461URsft20eMtnpLpcdIGJ2Jq+mE91++35Q8wWFIUBnY4jehxaFPU7H1LzkjEPl
         XKZwSoN+RAAIBsJm6BAhBge1eySoOwFtcN95iyTDNscPAvuw9+GFJ2Gb+ORsormCXjdm
         5Wwcwry86DAXfnK9WLZPbFQHQ6SxRtIhZUAGQ5G7Dk/TOancOML34lUZCmc8znfIg/bS
         B3RQ==
X-Forwarded-Encrypted: i=1; AL+hErGkXtn4zWydJG0tA9aSGZh7+XwNPWfvynjFfFMyZt/w9IGvjlGhwzyAx47j5thWTt6h8AVIRY72X31bTA==@vger.kernel.org
X-Gm-Message-State: AB4q+uGGBABbq71kHSaxitJtBByolW8fP8zN8476Mg1Yx6RsZcmaDidH
	SXVmACN1eWY2K9L9ZwTBG6BmRUKQxmZXeMY32X1ua9BzYd6G5RDnDJ91oVT/gXVebLkIZGJaeaH
	yCy0le+dWd17QuAN7QU4eHjJatLghuSQvEr1247wyx3En1JZCJXoJMqsuJS4gVOBVrg==
X-Gm-Gg: AZFdTZcaOy1iJAbd4SAqkwIwH/vzWDEvPnvQof2meYTnGOVnj5dHRvZAtRoPic9YeGv
	E1ezUEKvuP7VGfiC90GFjyvb5IN14rZ2EiXHq9gDrKKGOyVrji479zNW8fCYFzK0QuGlTUNRR9d
	1/UyUxZITV3vjMU5NB9ylJIhb9LXvJo/X4zWxUntHoswQL6fZvx2LH+5ecj6zpPYRO5CVqysaVz
	y2mqsvCkro+2pmHaKFR5Q13BRKgZnpNisMR7NZSapzRZlWEsYhbSVlGh6l7vtVW0CggeSwAJYYW
	BB1vJcuCnN2ROugmHMytC7G+uZxEtoQ0pdM+0jOATBfT3VX+SA7cMdINc+MS7AVUdVjn6+sXXZb
	o0eQPrSUOXOs1ds0Ev/OhCktebZDVXL+BEbohdzPIqUvjA9elK5LqubtUKaPGg2/ecYriFDtkzT
	BNfUomcrchil3zdCQumsDtZP0=
X-Received: by 2002:a17:902:e841:b0:2f7:56c5:ba93 with SMTP id d9443c01a7336-2f77239617cmr219984365ad.55.1798610227210;
        Tue, 29 Dec 2026 21:57:07 -0800 (PST)
X-Received: by 2002:a17:902:e841:b0:2f7:56c5:ba93 with SMTP id d9443c01a7336-2f77239617cmr219984275ad.55.1798610226721;
        Tue, 29 Dec 2026 21:57:06 -0800 (PST)
Received: from QCOM-aGQu4IUr3Y.na.qualcomm.com ([114.94.8.21])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f7b3cb9493sm118638445ad.27.2026.12.29.21.57.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 21:57:06 -0800 (PST)
Date: Wed, 30 Dec 2026 13:57:00 +0800
From: Shawn Guo <shengchao.guo@oss.qualcomm.com>
To: Mohammad Rafi Shaik <mohammad.rafi.shaik@oss.qualcomm.com>
Cc: Shenghao Ding <shenghao-ding@ti.com>, Kevin Lu <kevin-lu@ti.com>,
        Baojun Xu <baojun.xu@ti.com>, Sen Wang <sen@ti.com>,
        Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>,
        Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>,
        linux-sound@vger.kernel.org, Ravi Hothi <ravi.hothi@oss.qualcomm.com>
Subject: Re: [PATCH v2] ASoC: codec: pcm1681: Establish contact with the DAC
 from prepare
Message-ID: <azSdLG0ykYrjE8BG@QCOM-aGQu4IUr3Y.na.qualcomm.com>
References: <20261229051135.3517643-1-mohammad.rafi.shaik@oss.qualcomm.com>
X-Mailing-List: linux-sound@vger.kernel.org
List-Id: <linux-sound.vger.kernel.org>
List-Post: <mailto:linux-sound@vger.kernel.org>
List-Help: <mailto:linux-sound+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sound+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sound+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sound+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261229051135.3517643-1-mohammad.rafi.shaik@oss.qualcomm.com>
X-Proofpoint-GUID: wyqD1AAMjfcX1jiJFljeAFhe9yUirdRg
X-Proofpoint-ORIG-GUID: wyqD1AAMjfcX1jiJFljeAFhe9yUirdRg
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjMwMDAyMyBTYWx0ZWRfX/WqaNrlkuS2A
 yhI+UB84Xb9+s2vkkAZq+RHe1h2kRgfL7tcf2/ixph1ICHK1FYlswZk3txPOYqKFAYNsv9EgqXz
 S0orRUonfz1h3GhS4PpzQeNGXZCcpPyp0wz2/WAgchjDA6NlBf3N2G813j/Syl1CTLoqGbhC4cd
 kLjRJOd10TBpTImQdBgOBzQYnQCjbV8iH+dNfOYd4m8m0OhVNXYZntyLLu2FqOQZE8ob7t2+0aO
 26X9fr+Z+guq1R9w0rUZ/fIYSXkYa1RfandBn11pcSLEZuLg/HcR1vPBvQr3Ko6KtJwdCXBg5oZ
 J4aSS87D+a5TsUEHY1preDD1ksCXK8hqsDtAFAbvKby5j+NgBcUZueMx54SPPNEXr+9vSjSH8+t
 br5t8xay0WVxFD+Ns/hrpMkGV8O/g5SxxyLLStVmwoMN3zx8zqIU2ZUm428AnQpatgVXHgCsrx+
 eUhEWavthXn222dnUGA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjMwMDAyMyBTYWx0ZWRfX8YPtyrar0xfc
 W315YgSEiUlNzT0TqhB5+cgHH3TQvbDqwxS5ClccIFngj7M/MA0FdPYkLFGV5cL1kWWt/omh5pB
 5OpQIf6t0+KgwvgW5XGYOZfV9fn5G1g=
X-Authority-Analysis: v=2.4 cv=KYxHIgYD c=1 sm=1 tr=0 ts=6b349d34 cx=c_pps
 a=IZJwPbhc+fLeJZngyXXI0A==:117 a=Uz3yg00KUFJ2y2WijEJ4bw==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=KLG5Ks-EW0KPWWFjqYQA:9 a=CjuIK1q_8ugA:10
 a=uG9DUKGECoFWVXl0Dc02:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-29_06,2026-12-29_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 spamscore=0 suspectscore=0 adultscore=0 malwarescore=0
 lowpriorityscore=0 clxscore=1015 impostorscore=0 bulkscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612300023

On Tue, Dec 29, 2026 at 10:41:35AM +0530, Mohammad Rafi Shaik wrote:
> The DAC clocks through an internal reset over the 65536 system clock
> cycles that follow sck appearing, and its I2C control port does not
> answer until that reset has completed. The driver waits out those cycles
> right after enabling sck, in probe and in runtime resume, and replays
> the register cache once the wait is over.
> 
> That assumes sck is running by the time clk_prepare_enable() returns.
> But sck is an output of the host interface the DAC is attached to, and
> there are hosts that only drive it while that interface is running, so
> the clock can be enabled as far as the clock API is concerned and the
> pin still be idle. The wait then just passes the time, the device does
> not clock through its reset, and the first stream programs a device that
> does not answer:
> 
>   pcm1681 0-004c: ASoC error (-6): at snd_soc_dai_hw_params()
>   pcm1681 0-004c: ASoC error (-6): at snd_soc_dai_digital_mute()
> 
> A later stream works, because by then the host interface has been
> brought up and the reset has long completed, which makes the DAC look
> like it needs a longer settle time than it does. The -6 is an address
> NACK, so the failure reads as a device that is not there rather than one
> that is not ready yet.
> 
> Those failed writes also cost the register cache: regmap drops the cache
> entry behind a write it could not complete, so the format and soft mute
> writes of the failed stream take their registers out of the cache.
> 
> Stop trying to pick the moment at which the device has to be reachable,
> and keep the regmap in cache only mode until the control port answers,
> which is the only indication the device gives that its reset is over.
> Poll for it from the DAI prepare callback: codec DAIs are prepared after
> the host ones, so by then a host interface that only drives sck while it
> is running has started it, and the device is at most one reset away from
> answering. Everything the driver was told while it could not reach the
> device sits in the cache and is replayed onto it once it does, so a
> stream that had to wait is programmed from the same state as one that
> did not.
> 
> Fixes: 8987e9a24f45 ("ASoC: codec: pcm1681: Add optional SCK clock and runtime PM support")
> Link: https://lore.kernel.org/all/20261204173012.3644350-1-mohammad.rafi.shaik@oss.qualcomm.com/
> Co-developed-by: Ravi Hothi <ravi.hothi@oss.qualcomm.com>
> Signed-off-by: Ravi Hothi <ravi.hothi@oss.qualcomm.com>
> Signed-off-by: Mohammad Rafi Shaik <mohammad.rafi.shaik@oss.qualcomm.com>
> ---
> Changes in v2:
> - Fixed the playback issue observed after a power-cycle reboot.

Nice! I verified it gets fixed.

Tested-by: Shawn Guo <shengchao.guo@oss.qualcomm.com>

Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797341948;
	b=IzLrh2sxzSFyCGRe6S5ENgcJ2TmOzUXxm37piD/wdopZiqaxdXfXVMbNs67wP5+rSzi0
	 e+bxn/Fzn8ah/NG9U1l5psh9iASDvo4rBpj8IPewVtqx/IEPJPvxy4+dL4+MCcnvYi6qO
	 meGQ9HgEJrJBan/wAa6IHL0cC4ad6mS7ZYB5E6VKkfpd9crt/vguB+12MeMrolBxZoGv1
	 L6bgvY2VBuX98+C3A8hRLzwy147ghTZZA3Cda2oCkbSERx8qEzSvDdNxL7o9Ja9YNe5j8
	 gpoNq4dCy01IB5ZPB7u33qcI8HguXhpCPYRKct1+hl5fvaBxvIat7XkDnIDwG0fGAHQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797341948;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=JUw3A7E5/ooWbe44qOG5kV7UW8NCUBb+lIbOEDanZFE=;
	b=Wx/S75uyQ69Yc0JsmTrc+MwZKGreEXUDevNqhETnrraVXRib+1jebY9iGs4/BHEzKTLV
	 1VJeXY6hLdli3HlSIz6kbPJ1oVVJSArfiKPbPbOkzhqj+AV02L/jGaC7SVVcy6w5qS7jw
	 dQpif2Ize1y7GFrwp0bywFg4hPoweUxA8u6hhXxfc0RVi0B1LHC9IGHHDv0bqblyGiIWt
	 Kbx2IDHc4q6NzGUMR/FVirD+ma0LQZFZwU3uD75/0imQMzNAVEBeIrii81xHck7JXgZZS
	 0gyqRuhBCrxsPQ2u1MPtaW9gJcUPnpiPDnyePchR/NgIn9Yl7IFhWL6xjmCvRZhSQXA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=VNOikNI1;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="Bniw/8is";
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5651F606A322
	for <linux-sound@vger.kernel.org>; Tue, 15 Dec 2026 13:39:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5651F606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=VNOikNI1;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Bniw/8is
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFD1DrN2602872
	for <linux-sound@vger.kernel.org>; Tue, 15 Dec 2026 13:39:07 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=JUw3A7E5/ooWbe44qOG5kV7U
	W8NCUBb+lIbOEDanZFE=; b=VNOikNI1qT0kZ4vOvHc0f/naskRggcu0tYkIA8GQ
	bFEgiFi69DrDjd6aoidChN6jq5QWrP6Gd6C8NnB14x24g4hnAD8I9QOZwH8X9I8A
	s/ePYJAQJIRrZpupdbkaxWidQRTqqq1BGACGE0Nh9b8mZgBUCTZRrP/GfHq+VACg
	MTyW2mFnMYHecPCtfXsY7Eq+rHBDrWfen+oUVDl6tP1XOh0BgPlfnRYPWMC9xj7A
	uJQdB25+wEA+HKrlS6+53au/WXvXoCudf3T2pl5ImyBsgwwK+xDJ1gjcVrmcwylq
	3OQQgeRa5JhjwwqwKIBW4Cl8MS7sUbJrMYTMzxWsyOGKyw==
Received: from mail-yw1-f199.google.com (mail-yw1-f199.google.com [209.85.128.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jk0ma1t6e-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-sound@vger.kernel.org>; Tue, 15 Dec 2026 13:39:07 +0000 (GMT)
Received: by mail-yw1-f199.google.com with SMTP id 00721157ae682-8b75ae54f09so10947787b3.1
        for <linux-sound@vger.kernel.org>; Tue, 15 Dec 2026 05:39:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797341947; x=1797946747; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=JUw3A7E5/ooWbe44qOG5kV7UW8NCUBb+lIbOEDanZFE=;
        b=Bniw/8is8dTOzGvn/kDSwxGzifyI3a8kRisjuClaaRBEE7orzoD9EFky0NaU7rG0Qa
         ZVKU8pxbJKPa4gz+qfID1pH6dLwb8lQOIZYCP1wxjE2Vn3Ssj9adFETiB7s1tcD99k4Y
         AdDNarzejxkcJKTetiOk4us6dtEukQtdcSjCxBcnC9PeA7YS7jzcErjTiUB1/Xqx5juk
         4LhNNvB2EU2vJgqZo+BJipuhuT36YDe5aD1qEuBGLSSMledmKkZ8W1JkkWw0YXMdhlM0
         f3iXBJ7+HOdOo/pdFczIkoCaGVJ7OK7QrCzTOFGXSLa44ljfE2Fwdzf6POsr8BDELiic
         Dllw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797341947; x=1797946747;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=JUw3A7E5/ooWbe44qOG5kV7UW8NCUBb+lIbOEDanZFE=;
        b=sX8wFyvHQ7eh1Zlr3h3jj4E7EnVGkdeRGA9JZk7XfeY8ym4xzkO3OIu7lJhDrdEAzw
         rQwykJkedgS6QCr+6dZ8oB7ZGS8f+9jRIFqhQCzQ6+yvr5PQ8gZpT2oT8onj+nsPvqeQ
         0D1Aips6ZcbOQPn+6MAXvkGwpncQcbRCcCBTjOgPqi+xS4II9+HT+p5P+14z79ZXq3Wa
         oENgTQryspWfkOgGzoiYSYBx5ID3gAyd/KCzacct6ufPRaZrg9tpawP6t2hSu7PWSPeR
         8mT7f+qM0oxQdzGOmZXpl1G3v+B0QOLfzU4J239Qb0ZJ/BT3WgbC07PoLHmwxgZW4+8C
         5SSg==
X-Forwarded-Encrypted: i=1; AL+hErH7lSHKCloiljTCwsYDWbF5ns84HUC24r6pqhugnuS3/ybIsj7c1hD8nGb4u8PzZQPi5mG2yF30xn34GA==@vger.kernel.org
X-Gm-Message-State: AB4q+uEy7PCQ2NLQmgILCjoQAH5249QfyGsR6F/sYLkm/yVgaNmcCoDm
	0D/u0XAK2k/Y1JLzjXdgwmNenhGLpxbJi7efO3/5ZEoDjVR3HPHGICXVXqRlNqBiFxsYr31XRMZ
	UBhKHpV5iqyuSYNgorB7prRdNwFO9IILv3vvdAaocibzigKL9F53jTPJMz4YCFQ+9Fg==
X-Gm-Gg: AZFdTZd+NG3fBeXY+qfu+hZZkMSP7zTGFoMbZsOUK1Vim9UR890wHX7Se+D7yXDsbyI
	IgwYeVNmPaIaXq+PyvA5qSzPHSshDcuSZkvGkPZJWnzo7zzWTTcV/xZ21ysgdW2n7fivaDJeLl8
	W7lBqrTou2RFIclJe7gUPGwNylXXxiqXOBWOLgcnfNYI4lgB9+pv90j/JgDDgJ1XZLjuJUhqDr0
	rqHovZa8VKnyNgqlgvtTOng33m9CybTJ+yMqP3KD8NfeGyk6PYEo0UORXV9aLZjxNQzv2/HOB8e
	cE51v+4CqYDbEP6XZ/gHcnbHKJOL79GSyMwivx9DEdsuPfcAQVw1jXMbR5yN4BFmiT12XbLbSnZ
	rw4UkJmCrBJ7GuMWh+18zFvwzb4hMANVS3KM9nxR/fg1/bgHHKOQx+hxFqqWbJKMvT0qcuYREWA
	wLsteZh0ELJGYaqIFfuKzOp4Bvzg==
X-Received: by 2002:a05:690c:60c6:b0:8b1:60a1:cd3c with SMTP id 00721157ae682-8b7a54f707cmr10890187b3.41.1797341946391;
        Tue, 15 Dec 2026 05:39:06 -0800 (PST)
X-Received: by 2002:a05:690c:60c6:b0:8b1:60a1:cd3c with SMTP id 00721157ae682-8b7a54f707cmr10890007b3.41.1797341945860;
        Tue, 15 Dec 2026 05:39:05 -0800 (PST)
Received: from QCOM-aGQu4IUr3Y (i-global052.qualcomm.com. [199.106.103.52])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b7a8433823sm8766917b3.14.2026.12.15.05.39.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 05:39:05 -0800 (PST)
Date: Tue, 15 Dec 2026 21:38:58 +0800
From: Shawn Guo <shengchao.guo@oss.qualcomm.com>
To: Bartosz Golaszewski <brgl@kernel.org>, Vinod Koul <vkoul@kernel.org>
Cc: Bjorn Andersson <andersson@kernel.org>, Linus Walleij <linusw@kernel.org>,
        Bard Liao <yung-chuan.liao@linux.intel.com>,
        Srinivas Kandagatla <srini@kernel.org>,
        Pierre-Louis Bossart <pierre-louis.bossart@linux.dev>,
        linux-arm-msm@vger.kernel.org, linux-gpio@vger.kernel.org,
        linux-sound@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH 0/2] Restore LPASS SoundWire audio after an ADSP restart
Message-ID: <ayFC8nyr4ce5oNKh@QCOM-aGQu4IUr3Y>
References: <20261214131721.52837-1-shengchao.guo@oss.qualcomm.com>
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
In-Reply-To: <20261214131721.52837-1-shengchao.guo@oss.qualcomm.com>
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA1NCBTYWx0ZWRfXy4L3o3jW7fst
 Ye76PUvLOgVlUXzCXGf/wj+gvyBOh16Sw0YBn+dDJP5ty26R0Rz5BkE9gkNHDAHJmDD4eVyCmZ6
 jMc7/jCpMqiqtY8Ps7PXksk4KTtCCT8=
X-Proofpoint-GUID: VC-UlBSis2nDKKKYhgMKjttXoPM5BLQV
X-Authority-Analysis: v=2.4 cv=Qu/LTlyd c=1 sm=1 tr=0 ts=6b2142fb cx=c_pps
 a=72HoHk1woDtn7btP4rdmlg==:117 a=b9+bayejhc3NMeqCNyeLQQ==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=pGLkceISAAAA:8 a=uDwUz4wk1uoKJumUBCYA:9
 a=CjuIK1q_8ugA:10 a=kA6IBgd4cpdPkAWqgNAz:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA1NCBTYWx0ZWRfX0iDlCbkC+KWp
 y4pwB/vTbmASCr8ZDNPHqNiuW0Juom/RIXk8Za1OZOQSnJ5d+gseW7Cw2LoR1h4vTNreB5U8pBj
 a4r6z8XOEGxhfp8/meF7YWEegJ/hp/s99yCm+pb+05Cw5mHNLDteIx4Rdru1Q3+0aOYfjdn6Ze7
 7GAkUWMuWc3fsVcfhsFkoU28MI3xkvw946xQmddXH6JYCsURJciQ3WaA8x2O4V1A9MCdT6d0fTg
 xEHH5DXwRaQwMjYyK1d6+hHEubSIPWGJeu7aQ5jGyl+j8wOIB2riOVZyqjz7/G5CqjG5Q2Sh95f
 5BVXA2iz3cz4KnDMTSRkh3isKqmREACNvGDtwz5g8AAYQa9kwg6dQigKf7PwdBpRT7+qu5EKcG3
 OuFPFh7kMButDR57t3IfLtPfIXaB4YoYX1UlhkrlF+WSD4OeBFhspCJ6mtfCaMf6DsII2AlC1gR
 AxYaB2dvqypI26YkpCw==
X-Proofpoint-ORIG-GUID: VC-UlBSis2nDKKKYhgMKjttXoPM5BLQV
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 clxscore=1015 suspectscore=0 malwarescore=0 priorityscore=1501
 adultscore=0 impostorscore=0 bulkscore=0 spamscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150054

On Mon, Dec 14, 2026 at 09:17:19PM +0800, Shawn Guo wrote:
> On the Lenovo Yoga Slim 7x (X1E80100), the speakers stay silent after
> an ADSP restart (echo stop/start > /sys/class/remoteproc/remoteproc0/state),
> even with the sound card back.
> 
> When the ADSP restarts while audio is idle, the LPASS is power
> collapsed, and two blocks that the speaker path depends on lose their
> register contents without anything programming them again:
> 
>  - The LPASS LPI pin controller. Every pin returns to its reset state,
>    which disconnects the clock and data pins of both speaker SoundWire
>    buses and drives the SD_N lines of the four WSA884x amplifiers low.
> 
>  - The SoundWire controllers. On resume they only exit clock stop,
>    which can't bring up a controller that was reset, so the link never
>    comes up and playback fails with -ENODATA.
> 
> Patch 1 makes the LPI pin controller keep a copy of the pin registers
> and write them back on runtime resume if they were lost.
> 
> Patch 2 makes the SoundWire controller detect on resume that it lost
> its state, and reset and enumerate the bus again in that case.
> 
> The two patches are independent and apply to next-20261211. For ADSP
> to stop/start fine and audio to come back at all after an ADSP restart,
> they also need:
> 
> - [PATCH v2 0/2]  misc: fastrpc: Fix dma-buf use-after-free across channel removal
>   https://lore.kernel.org/all/20261213144138.99522-1-shengchao.guo@oss.qualcomm.com/
> 
> - [PATCH 0/2] soc: qcom: apr: Fix GPR probe callback race and teardown UAF
>   https://lore.kernel.org/all/20261213-apr-gpr-callback-races-v1-0-64cd546c3a65@gmail.com/
> 
> - [PATCH v2 0/3] ASoC: qcom: qdsp6: Fix audio after an ADSP restart
>   https://lore.kernel.org/r/20261130075333.43354-1-shengchao.guo@oss.qualcomm.com
> 
> Tested on the Yoga Slim 7x by stopping and starting the ADSP while
> audio was idle: the pins and both SoundWire controllers are restored,
> all four amplifiers attach again and the speakers play.
> 
> Known limitation: if the ADSP restarts while the audio path is still
> runtime active, i.e. during playback or within a few seconds after it,
> the LPASS is not power collapsed, the registers survive and nothing is
> restored, but the link doesn't come back either. A later idle restart
> recovers it. Handling that case needs a notification of the DSP
> restart, which this series doesn't add.
> 
> Shawn Guo (2):
>   pinctrl: qcom: lpass-lpi: Restore pin configuration after LPASS power
>     collapse
>   soundwire: qcom: Reinitialize the controller after it lost its state

I hadn't seen Ajay's series [1] when I sent this one. It went to the
list a few hours earlier and fixes the same SoundWire problem as patch
2 here.

I have since tested his series on the Yoga Slim 7x together with patch 1
of this series, and the speakers come back after an ADSP restart. So
please disregard patch 2, I'll follow up on [1] instead.

Patch 1 is independent of either SoundWire fix and still needed.

Shawn

[1] https://lore.kernel.org/r/20261214-sdw-ssr-recovery-final4-v1-v1-0-79dcb5b3d7dc@oss.qualcomm.com

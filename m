Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796146487;
	b=V7pPMEW/5kr1rfsU4PDmIPsLuUC7J8fgf0yBvFIm8M/8mbYe1Xb+0Q98axERQ09bWc+O
	 +fstJYGojrwhI4PhrptwVz6jsiRsZqJFL8dirZXxHef+jpEkBFkAix2Nkel/URP2CzlmI
	 4LmCMOPnlkxLBZRj4AqfuD5O/hbh9kfdt51l6rq0WHbLACfperOgbm7fEzFmYXH8jnIdD
	 d2JYlMqez6ll9uS0rjO/MA5z2ooZBUN9/V/q2jthqxiIeXhXXiBKF+XgexUN6NSBqiY7A
	 w1A65nqdobAeC4opUvxRNqTEl8J4jUyPd7cE2BgXGWthLzrex9Lhm/Kk8FWPsqgL+wA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796146487;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=SH6CKp/eYsQsmxhs6fcVqOtDwR8RlZsN+uD3PWxM+MI=;
	b=X3hb2ufSyHOeeSeCyVADfBWhwEB7+fwkqLVSoVz1zry4ZT/2FE2O5th9kZHkm0dNKjv7
	 D8yEitioc3Q/I88ixRlOklgDeuLt0pg2CLCl8bUXErPBBVHtcdLNqjtRDFmrI82venJqi
	 Uy7pTNYFQl0bDqT5x+4P6vu9y8I2TzG71UB/HG7zAS5tdc8a52r+oDz6LxJEfsDmnr8+L
	 v0V1fNcZgMwuLfP5Ahu5TPDVBbdS9W/gbgUfm38+HtwqoP7FOz0OF3saBkOisDGYOK2wG
	 36rtWOnnjX5G4aGz+N4GoISG5/nzNe5KHYOp/JsjvfJoPD6QGAkdCTrFsk+m+kzOuZQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Fy7oMjzV;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=c7Hbm0j+;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2BC08606A31A
	for <linux-sound@vger.kernel.org>; Tue,  1 Dec 2026 17:34:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2BC08606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Fy7oMjzV;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=c7Hbm0j+
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B1F6lQn085479
	for <linux-sound@vger.kernel.org>; Tue, 1 Dec 2026 17:34:46 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	SH6CKp/eYsQsmxhs6fcVqOtDwR8RlZsN+uD3PWxM+MI=; b=Fy7oMjzV/nQbFkOc
	DJfOOtsEalEEq09mBwhhGa6gbFiy1xGEjuejUrDS6fkqjZplsosgQy3RLhNeKiun
	mRljfbtaPzq2ICjfTVI5RU0aOpZdSpxO9it9L8102M/kwFSPs2kp7Zea4AdAjURa
	5GvSNffnMs0mgmEmRanT+o4Kr5c1EMNRbrh7hKkeeF8gi3X3qyz3OQR/ME4HQs/h
	F6bLKq/D/ln3XoAK3YVfI65FYm4/7EPuqtO54yyQAGZbEvir7BbdF5eerAmn4yB3
	Z9u+Jz0B7sjjjneBEV/m0kbiOK9qeuyAOm+yaY5OeHP2XIeXU+y5VUQy3TrNVCcp
	86by5A==
Received: from mail-yx1-f72.google.com (mail-yx1-f72.google.com [74.125.224.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9vw79qbh-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-sound@vger.kernel.org>; Tue, 01 Dec 2026 17:34:46 +0000 (GMT)
Received: by mail-yx1-f72.google.com with SMTP id 956f58d0204a3-67c041acd09so16933081d50.3
        for <linux-sound@vger.kernel.org>; Tue, 01 Dec 2026 09:34:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796146486; x=1796751286; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=SH6CKp/eYsQsmxhs6fcVqOtDwR8RlZsN+uD3PWxM+MI=;
        b=c7Hbm0j+opvbSvGXOjPhyi6VWpGdxZcc3hj2iAzcrCG23E8ckrxEdyiWX4fYusSW6L
         JWqz4w3qg7A2BnAMK7MAHvoT/kKKOMp+YpmhL52NYXDoLIw768nZnY9or8S/dqi7eCY1
         C4vO0b0u0Xtsh1XoEkqgokBthIAHA1oPGPj+t9qkusnfBdi6kif6Sd6YmTbxgDpcYBvE
         E9OhmKn/zMFI/HTWZY2QhEkoIFjZ1GKM0pHDITwY0B2ybVZSZiAIgntARLiHtkjaelI2
         tY/CxMl2aBWKYXHxCEkTENr/OFatHXNyUaGntfxAu3NDP+Hf9B7S4XjuLaZU0SVccJ10
         cgHA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796146486; x=1796751286;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=SH6CKp/eYsQsmxhs6fcVqOtDwR8RlZsN+uD3PWxM+MI=;
        b=nYHtf7EdFMEjBIvgXtISW9lldIrNX8A8+xk/IlPvQPbx/aSgpmyD5GRP21Q0cSTp0z
         a5zb7uFlRlLu+z1Gofe9U4LjM20Cu4ThFcS1m1pAOstNMAtr5LjhcI6m/K0z1TuDMYBe
         dkmlvmPDtGsDNLqL6WQ4h3bG/YJ+jcLlKh9aQG1OFpA8BbDIF5upquCMcHeq8r9z6SuV
         vG6e/Uo5qJ9d9zhcrI8pgdIEDRWQMHx0BaztZulpax1/B1JGKhHQRTuFBrlzcTbglMYU
         UWdd7AeGAmyYRg8k22Q6tcZ+/uJPGcwK9nu7Wd2azMCzXci5hTSezqVU0WeFI8CzU3lE
         SLsA==
X-Forwarded-Encrypted: i=1; AL+hErEBf0qcFbTlL9PdfOiRtCrhg0uBlHUVZgu6Qgq4KkQTlwVl/Fswr/6LOjoD/d71EEZnxsqxJ3qNS5DkZA==@vger.kernel.org
X-Gm-Message-State: APuU4Z8s6TdOdkynBTz4SjXpvnq7aM7ktqYBqLOrV0shokIoZBX4IxIg
	hBLRQLvYBiXalN62P0S1pFP9Bjk2ltiThXHneJ+8tZ5g+gXwneVINEs195yH/Gfptyaeeou3P7W
	dIGLKnjZTTV9gfFvmYIJbyI/5J9CN1ZNcs+Yzp8vzFSZNDn8nbND6Fng9v7PvFGhdOg==
X-Gm-Gg: AZFdTZeJpgtvTQeDZNzQ2UXLRq5ZavAny0PuFnMBMWlU6XLOiO6t2pBRRFgoYLpZRkx
	JM7SsYmisHKGH3G4bGDoqXBRkk2aXUhr0AG3H+6Uy7bd/b+LR9rDDtd9euCBvksbEROKApOdBJr
	kr/h43ijeYFGXPw9vseV3rPRZKx6iPWmhP7iZc3P7DnbhPfBEaU1MoaDslAtjWv0fnP87SVkvop
	kSv1pIIsEUH0xTo2gYxoKFX8xxOokpgr89NcRZWCZYQxfgbR7mR9AV5jioky3AJ1UvikyH/eJe+
	sF36ZewJC6wUW9jBCdt0/JsSmW6Fzal+jIb/0nUWemOugwNF02PUBP6o8zDS5aJ2kJXk5owGlEZ
	cl2gIushtYm1d2nDFH3E6JZXAomNCIkXzd19vY1/PhhDPQo7ZBTd5mQ88OBSufYpfcvoH7agOYx
	5P
X-Received: by 2002:a05:690e:4806:b0:67d:a01b:c243 with SMTP id 956f58d0204a3-67df43f35ddmr8096576d50.23.1796146485440;
        Tue, 01 Dec 2026 09:34:45 -0800 (PST)
X-Received: by 2002:a05:690e:4806:b0:67d:a01b:c243 with SMTP id 956f58d0204a3-67df43f35ddmr8096561d50.23.1796146484789;
        Tue, 01 Dec 2026 09:34:44 -0800 (PST)
Received: from [192.168.68.120] ([5.133.47.210])
        by smtp.googlemail.com with ESMTPSA id ffacd0b85a97d-4ab6bb989eesm71720006f8f.50.2026.12.01.09.34.43
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 01 Dec 2026 09:34:44 -0800 (PST)
Message-ID: <52d7d6ab-bb67-48b3-ae13-8805f7ad7442@oss.qualcomm.com>
Date: Tue, 1 Dec 2026 17:34:43 +0000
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
Subject: Re: [PATCH v2 0/3] ASoC: qcom: qdsp6: Fix audio after an ADSP restart
To: Shawn Guo <shengchao.guo@oss.qualcomm.com>,
        Srinivas Kandagatla <srini@kernel.org>,
        Mark Brown <broonie@kernel.org>
Cc: Liam Girdwood <lgirdwood@gmail.com>, Jaroslav Kysela <perex@perex.cz>,
        Takashi Iwai <tiwai@suse.com>,
        Mohit Sharma <mohit.sharma@oss.qualcomm.com>,
        Ajay Kumar Nandam <ajay.nandam@oss.qualcomm.com>,
        Prasad Kumpatla <prasad.kumpatla@oss.qualcomm.com>,
        linux-sound@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org
References: <20261130075333.43354-1-shengchao.guo@oss.qualcomm.com>
From: Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>
Content-Language: en-US
In-Reply-To: <20261130075333.43354-1-shengchao.guo@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDA2OSBTYWx0ZWRfX0n6XVWA9Vvkf
 u54V1OcwONCkfjgb5Gln379GDF5y82udSsrtAhPm/2UZXhlMy/jWnCAhn4BRmoOfPhkjjr8RI4P
 LJ05wIWbyPP6PFXhpUIy2ACIB1O3emZzAOS5CXXaypuiWQbYlZlMBEgjTA8r5ZdjcwgyRUMUxrp
 Pmcfa463ypnV6lXQitUq2qBA4XXf2eH5j4R6hyi2wdZDHGFIR0jK9T3bIKAeO7TnbLLbHwmP8dj
 7fnw4w0ZbmaY2sPqEqo40s5m8ftLpcP+Z94LulDN87l52sPF4lkcM3raYkWehBmtiuky4ZKmuy1
 RLgIKKinBmCbcivK8ynfTWjdgyPu8BHiw+8jBv01p4hIrcRvx7hkSr0y7vW4q01mvgZ/ck3+SCa
 9r9g77chVKum9mUxFIqiDhV2tzz6JsgVT9UVTu7GXT/THYygSrs7V6wEpKVdGf+xEzuRjYqwDYJ
 80hcmlcmnWiOqrBs/Lw==
X-Proofpoint-ORIG-GUID: nKk5B9Q1Pc9aurKRruFt-WmgpqB0qLzS
X-Proofpoint-GUID: nKk5B9Q1Pc9aurKRruFt-WmgpqB0qLzS
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDA2OSBTYWx0ZWRfX/cSjsA/La2+C
 7kHVILYOUOraiMQl7NvmRRxdgK5jR5MDtYl5EpOHIYzSz88g7DZBQsqNe3o64c2VL6+zNQ+gY1Z
 6Dq0mWwvkbYHar7yIE973BQkRj/5rWM=
X-Authority-Analysis: v=2.4 cv=AItH9idw c=1 sm=1 tr=0 ts=6b0f0536 cx=c_pps
 a=VEzVgl358Dq0xwHDEbsOzA==:117 a=ZsC4DHZuhs/kKio7QBcDoQ==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=YRc3SrtEWf1V0F17POcA:9 a=QEXdDO2ut3YA:10
 a=uujmmnXaIg8lM0-o0HFK:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_03,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 adultscore=0 lowpriorityscore=0 spamscore=0 suspectscore=0
 malwarescore=0 phishscore=0 priorityscore=1501 bulkscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612010069

On 11/30/26 7:53 AM, Shawn Guo wrote:
> On Qualcomm Nord, audio does not come back after an ADSP restart
> (echo stop/start > /sys/class/remoteproc/remoteproc0/state). There are
> two separate problems:
> 
Thanks Shawn for the patchset,

I tried it on my Glymur CRD, i get errors, are you not hitting similar
errors? Are you using any other patches along with this series?

root@qemuarm64:/sys/class/remoteproc/remoteproc1# echo stop>state
[   71.732839] qcom-sm8650-lpass-lpi-pinctrl 7760000.pinctrl:
__pm_clk_enable: failed to enable clk 0000000050f780eb, error -5
[   71.732862] wcd9378 sdw:3:0:0217:0110:00:3: IRQ sync failed to
resume: -16
[   71.732872] qcom-sm8650-lpass-lpi-pinctrl 7760000.pinctrl:
__pm_clk_enable: failed to enable clk 0000000050f780eb, error -5
[   71.732881] wcd9378 sdw:3:0:0217:0110:00:3: IRQ sync failed to
resume: -16
[   71.845564] remoteproc remoteproc1: stopped remote processor adsp
root@qemuarm64:/sys/class/remoteproc/remoteproc1#
root@qemuarm64:/sys/class/remoteproc/remoteproc1#
root@qemuarm64:/sys/class/remoteproc/remoteproc1# echo start>state
[   78.314896] remoteproc remoteproc1: powering up adsp
[   78.317251] remoteproc remoteproc1: Booting fw image
qcom/glymur/adsp.mbn, size 19781592
root@qemuarm64:/sys/class/remoteproc/remoteproc1# [   78.736970]
remoteproc remoteproc1: remote processor adsp is now up
[   78.737837] failed to announce new service
[   78.737843] failed while handling packet from 5:-2
[   78.758165] qcom,fastrpc
6800000.remoteproc:glink-edge.fastrpcglink-apps-dsp.-1.-1: reserved
memory is beyond device's set DMA address range
[   78.758218] qcom,fastrpc
6800000.remoteproc:glink-edge.fastrpcglink-apps-dsp.-1.-1: assigned
reserved memory node adsp-rpc-remote-heap
[   78.758405] platform
6800000.remoteproc:glink-edge:fastrpc:compute-cb@3: Adding to iommu group 36
[   78.759481] platform
6800000.remoteproc:glink-edge:fastrpc:compute-cb@4: Adding to iommu group 37
[   78.760363] platform
6800000.remoteproc:glink-edge:fastrpc:compute-cb@5: Adding to iommu group 38
[   78.761047] platform
6800000.remoteproc:glink-edge:fastrpc:compute-cb@6: Adding to iommu group 39
[   78.761748] platform
6800000.remoteproc:glink-edge:fastrpc:compute-cb@7: Adding to iommu group 40
[   78.762390] platform
6800000.remoteproc:glink-edge:fastrpc:compute-cb@8: Adding to iommu group 41
[   78.772502] PDR: Indication received from msm/adsp/audio_pd, state:
0x1fffffff, trans-id: 1
[   78.772557] qcom,apr 6800000.remoteproc:glink-edge.adsp_apps.-1.-1:
Adding APR/GPR dev: gprsvc:service:2:1

root@qemuarm64:/sys/class/remoteproc/remoteproc1#




>  - The sound card takes 5 seconds to come back. The q6apm GPR service
>    probes about 0.5 ms after remoteproc reports the DSP up, which is
>    too early for SPF. SPF drops the command without replying, and
>    apm_probe() waits out the 5 second command timeout before the card
>    can bind. If the card binds earlier than that, its shared memory map
>    times out and the card fails to come up.
> 
>  - Once the card is back, playback fails:
> 
>      pcm1681 0-004c: Failed to enable sck: -6
> 
>    The q6prm clock controller is a child of the q6prm GPR device, so it
>    is unregistered when the DSP stops. Its consumers stay bound, and
>    their clk handles are left pointing at clk_nodrv_ops. In addition,
>    the DSP forgets every clock request and vote when it stops, so
>    clocks that consumers held prepared across the restart are no
>    longer running.
> 
> Patch 1 polls SPF with a short per-command timeout before q6apm
> registers its component.
> 
> Patch 2 makes q6dsp-lpass-clocks track prepared clocks, and adds
> q6dsp_clock_dsp_down()/q6dsp_clock_dsp_up() so the DSP service driver
> can mark them lost and request them again. On its own, it does not
> change behaviour.
> 
> Patch 3 makes q6prm keep the clock controller device across DSP
> restarts, parented to the remoteproc platform device, and calls the
> new helpers from its probe and remove functions. No DT or binding
> changes are needed.
> 
> Changes for v2:
> - Rebase on next-20261127
> - Patch 3: Explain in the commit message why correcting the fw_devlink
>   supplier of the clock consumers does not help (Srini)
> - Link to v1: https://lore.kernel.org/all/20261115032027.414953-1-shengchao.guo@oss.qualcomm.com/
> 
> Shawn Guo (3):
>   ASoC: qcom: q6apm: Wait for SPF to be ready before registering
>   ASoC: qcom: q6dsp-lpass-clocks: Restore clocks after a DSP restart
>   ASoC: qcom: q6prm: Keep the clock controller across DSP restarts
> 
>  sound/soc/qcom/Kconfig                    |   1 +
>  sound/soc/qcom/qdsp6/q6apm.c              |  50 +++++-
>  sound/soc/qcom/qdsp6/q6dsp-lpass-clocks.c | 147 ++++++++++++++---
>  sound/soc/qcom/qdsp6/q6dsp-lpass-clocks.h |   2 +
>  sound/soc/qcom/qdsp6/q6prm.c              | 190 ++++++++++++++++++++--
>  5 files changed, 350 insertions(+), 40 deletions(-)
> 


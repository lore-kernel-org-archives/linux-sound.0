Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796526200;
	b=hkvL9IUZF8s8uN1gNIdqAkSQm3EuNd0GxjEA+Hpbc6xoVDCax6FDX/5sUEdM7kobUoN6
	 deI2cpVg+2KK+cDSdZ/s8n1WKUXRI4Ci6bGYuT8dbWxKGNTTDxsz36a7OxfVVUthLUwfd
	 jJngeWmN3BqMPMLJmugPehgiuDqbg1oh8uj+CQQSh9ULBCuwFaRBPHLuoVgehtOLA4E5B
	 c/V4tWlWcwC6turVg1+rTKVLLByOgDzmHxDlTZ79DTg0alANL7aw+edOcK6zB2Vw55UWq
	 MGXIueP2lsiu011ZrJNvuHODoSjo907CHXxC9hcnwP79XYObR6G975ncR6t6i+rg5PQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796526200;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=YcKW/ryrOBL0xAlzB0yLDKAqS527P0NLm+a1ssFFC+A=;
	b=G55MqcWxE8G+sbXyB/dn/U2k5AN6tcr/MktOmZoSj3pwop25f1ux4tAd/2paSrmLGx+c
	 xJXcMWosOxArCW2d9g9dn7X8lONWc75dFXMjItKaFCJBf704xcaI7Dnq5+alcQSh/e2lj
	 v0srd+KC5wZXiITTC1l1M7WllhO4lhy0mZPHHKp7i3U0hb/TIudz/2eBKmUGFcAQrFWdL
	 x3S/zdk3Greu+6raqeHvGwoe0mRr8QRWver+CTR1dnOfGGEISk7aKTBOjuFcmeoIzzUnS
	 dMNX2Z8wxaCQQzM5WfXTeiJSjevCvsu4jU5GVdfA4wQhX1K9DKGOVJx6FyR9bLnkSKQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=To6EDbOq;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=VCmx7md7;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C2BF4606A31F
	for <linux-sound@vger.kernel.org>; Sun,  6 Dec 2026 03:03:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C2BF4606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=To6EDbOq;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=VCmx7md7
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B5Na0Z53550567
	for <linux-sound@vger.kernel.org>; Sun, 6 Dec 2026 03:03:19 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=YcKW/ryrOBL0xAlzB0yLDKAq
	S527P0NLm+a1ssFFC+A=; b=To6EDbOqOVEXB+VYPY0cvzTFyUpJQfyfJCj/sj9o
	+GljBqXLZ+aEsilbBkL9dv7/QTwJvmlOeszf/YCn6lSZz7jfs8ly8nfBDmM/XcRE
	z1A6jZYnB0CUXNf0nhdv6lGP7wKbwyAtm2WwZFGlq9F7EVJjq1zerx3pvbEW+ce9
	wErMo7XRZKRWyvVEGAX6sfyqGhpkl06OKNsmCUL+dJrKX2xxyBdq7Dq/MYhNjxm5
	uBALOkOnjwIyzv+yOrPxTi0o4G3L7Pocr3PYcGnGAEkPZ2XS1UkGF1GLroYSvqNP
	Ysk0t8sW8VRSkJ7y+NeLR0pAr6Zl1kx/fHDOVEcIXbhVYw==
Received: from mail-dy1-f199.google.com (mail-dy1-f199.google.com [74.125.82.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jcbn4tvp2-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-sound@vger.kernel.org>; Sun, 06 Dec 2026 03:03:18 +0000 (GMT)
Received: by mail-dy1-f199.google.com with SMTP id 5a478bee46e88-341eff9e381so4782908eec.1
        for <linux-sound@vger.kernel.org>; Sat, 05 Dec 2026 19:03:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796526198; x=1797130998; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=YcKW/ryrOBL0xAlzB0yLDKAqS527P0NLm+a1ssFFC+A=;
        b=VCmx7md7fHd69CFkVb8lgFlr6DN77b0Mf+N4cYk3cOlnRcmh9vUm7/da47Gv3ChUBa
         weFH4xtKKz5v3pzGSmfHXN4T2RAQT0YN0H76t8XYhdD7y65KeRIUCN+V8hfM9+Ogw6Ha
         M9PCjyGg+wQFzQ4UwKv5E81A1Qnge8mZNRoNkBQ1NkPZWn4DgK4Yt/oSRr5T5RSKCdR8
         mw0hJBPGgxYJfFTp1RF36cgdtJrpId37PS4+V6AM3mtTMrVzGXGJ5Z1gz/iqxHUJx2VD
         mkFLcyKu+9iPpV9BlN7sRXRMRgZdnyYOnV3zIN4Th+IJ18n1oros6q4G8lyZtR256OGX
         Ov6w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796526198; x=1797130998;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=YcKW/ryrOBL0xAlzB0yLDKAqS527P0NLm+a1ssFFC+A=;
        b=jvFXnYU081FiGlTff9ifFSvKP7F5VVnADdu7ySSu1fOH3/fX4bcPJi6aHrRREbD37H
         rJDMsukusC8P+jEAQORpN8+RWhONPBnj3Kq6SCfe4Vp6XM1e5Nwm+G2o4gh909OtoOiB
         HKS1Pnk6ycXwovvFJ3kDsSP8iESG/xXbdbWjaxtzJUZkkWzl+PM1jvhrdLELLHRmhlHd
         48QLCIfhgjUoKBzmzaVWh+baLK1jUD4Dx2687fGBY0Wh1mIAGhe2TvoaVm5wPnS3LBKG
         pfkp5CtsDOx0HAkcIjiasryxZUqF+joW9LwHonIzv1UuLjL1dAU/YfqdA48yvlV6qvoO
         e3EQ==
X-Forwarded-Encrypted: i=1; AL+hErHu2sLfWYKXRHFiEtirqjYYjgGgiYXdjmY3NG/TJ+ihXx/gCmFJzajI4t/i7CDB97cod8j7t1L0jI2ONQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uEeh2eZu3L0pO4i0KR4DxAOutTUr3kVuelM7d6AHxLKQa+MHKgf
	W1LsxSMAuMy1Uw5epJLgBlJR2X+jBMSiqV1/98RobyM4gLuA4jzcXmpvPWFbVCevtIDwSR0q01X
	Uij4JbNZlbfMN8ONWWTa+ob8g+n/XnsJgVQpYgSWG0ON9kzHpOLvUFIFyHeSyAorce8lA12rflw
	==
X-Gm-Gg: AZFdTZfb3P94g8aeCffgmqWXqPf73AYf2fdMljOgpBwiItVqY2OxZCXhtyNqNuji6nA
	7axS05LGKoBFeKnUMUpBjPQezYBxI/qWZ5bTy8h+FjM5jYzRdwLPTpsMJer33qjRLqOG9p2hPd4
	daYsF+BWCr+GwO4L+5mzh9sYJPqyeu+9m4+8MobLtyd4HLIRiRwQRKPe3Goo6z+xiKxBMfxmoj2
	6WZ+cDazZItPYP76ZguufSd9enLhm2twlGOJK1fBbPLD9s5bdttoIL+bnObRwtI0GftKiAQvvdp
	rJIWLi52dJ0lhzwDLX/e+al2Y5Y4QEGRu2AGgJvD6jxFb9NJFi+uqYeAUU84aEtBAMdAH/Qr0V0
	gR3NiO/yQPrNE99M7gPGDAtWaUsKrrOdYyhBXkgpq/Ifw2AHY30VYJEFRnyWztn4qhG7wPzFOUa
	e4yrhKkjE4fGX2DQk=
X-Received: by 2002:a05:7300:ce8f:b0:384:df31:6a07 with SMTP id 5a478bee46e88-387521d41a6mr6677140eec.30.1796526198007;
        Sat, 05 Dec 2026 19:03:18 -0800 (PST)
X-Received: by 2002:a05:7300:ce8f:b0:384:df31:6a07 with SMTP id 5a478bee46e88-387521d41a6mr6677117eec.30.1796526197425;
        Sat, 05 Dec 2026 19:03:17 -0800 (PST)
Received: from QCOM-aGQu4IUr3Y (i-global052.qualcomm.com. [199.106.103.52])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38751f0f658sm28877650eec.0.2026.12.05.19.03.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 19:03:17 -0800 (PST)
Date: Sun, 6 Dec 2026 11:03:11 +0800
From: Shawn Guo <shengchao.guo@oss.qualcomm.com>
To: Mohammad Rafi Shaik <mohammad.rafi.shaik@oss.qualcomm.com>
Cc: Shenghao Ding <shenghao-ding@ti.com>, Kevin Lu <kevin-lu@ti.com>,
        Baojun Xu <baojun.xu@ti.com>, Sen Wang <sen@ti.com>,
        Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>,
        Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>,
        linux-sound@vger.kernel.org
Subject: Re: [PATCH] ASoC: pcm1681: Establish contact with the DAC lazily
Message-ID: <axTQb-HgkvZcadk_@QCOM-aGQu4IUr3Y>
References: <20261204173012.3644350-1-mohammad.rafi.shaik@oss.qualcomm.com>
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
In-Reply-To: <20261204173012.3644350-1-mohammad.rafi.shaik@oss.qualcomm.com>
X-Proofpoint-ORIG-GUID: iTGYE5WGyI3W4tS-UJcZmzIjomCoBHoL
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA2MDAxMSBTYWx0ZWRfXym6zEHcxzcv9
 NBwjcPUaFb/Yb1AVkynfBfbIWHmJxEUEI094i9cG+KWflHtHu+H9E3tQErF/JVvj5qk31xR0gaY
 UBw1tkCABI4yJtanDL14+kjG/GPr7oI=
X-Authority-Analysis: v=2.4 cv=QvLLTlyd c=1 sm=1 tr=0 ts=6b14d076 cx=c_pps
 a=cFYjgdjTJScbgFmBucgdfQ==:117 a=b9+bayejhc3NMeqCNyeLQQ==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=EUspDBNiAAAA:8 a=aS7dUKp8-qyvh9T8uFsA:9 a=CjuIK1q_8ugA:10
 a=scEy_gLbYbu1JhEsrz4S:22
X-Proofpoint-GUID: iTGYE5WGyI3W4tS-UJcZmzIjomCoBHoL
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA2MDAxMSBTYWx0ZWRfX0dCNbz4fDvIq
 5iZIzYr6JQHT2GwhW4J/230Y0N5JU25ZWubYMa3E5Y+HmLsq8eM8NOuHl56vTWGqQTxuAyfOSVg
 QeLnGxsBvI+szQbiqpYUMuSqdzMA8G/DuATvzBOg9+H7eAlBGN1C0oLqnfqxL2LaiITAyRiMR75
 Tx1A+/X+ZbJTEkb8YeGXPqjJG2QTVzvw8tMve/sClUI0Q5/YnkywuINwZd6krusQqV+/Zp9nl/1
 Cs5faUEZgCjmGjZZWig7jNjVq1mrZKsKWtVxJZdDpo2GEa0zv6BEIW3ysw2eCKQ1rtD2OTPCcR/
 yJA0YSKxpQ294kb2t9tgfS67HTr6DsmdhKsSJBAbHyPSdrQEFR/xzkNDLUqOwu5gnS7GWIEa9eo
 DVhNBrwZbTkXiY5ksvQuTaO+t1/iqxaHisy+IGraGV527cOUFnvwvfks1AlLOhM5xrd/uNuFK+0
 Es5/EWRd3M4x/MgSSRw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-05_07,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 bulkscore=0 lowpriorityscore=0 clxscore=1015 suspectscore=0
 phishscore=0 spamscore=0 impostorscore=0 priorityscore=1501 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612060011

On Fri, Dec 04, 2026 at 11:00:12PM +0530, Mohammad Rafi Shaik wrote:
> The DAC clocks through an internal reset over the 65536 system clock
> cycles that follow sck appearing, and its I2C control port does not
> answer until that reset has completed. The driver waits out those cycles
> right after enabling sck, in probe and in runtime resume, and syncs the
> register cache once the wait is over.
> 
> That assumes sck is running by the time clk_prepare_enable() returns,
> and not every provider works that way. On Qualcomm boards sck is an
> LPASS clock exported by the q6prm clock controller, which turns the
> enable into an APR command to the ADSP. The command succeeds, but the
> pad is only driven while the audio interface the DAC hangs off is
> active, and that interface is brought up from the machine driver's
> hw_params, by snd_soc_dai_set_sysclk() on the CPU DAI. The machine
> driver runs first and the codec DAI straight after it, so the DAC is
> microseconds into a 5.3 ms reset when the first stream programs it:
> 
>  pcm1681 0-004c: ASoC error (-6): at snd_soc_dai_hw_params()
>  pcm1681 0-004c: ASoC error (-6): at snd_soc_dai_digital_mute()
> 
> The second stream works, because by then sck has been running long
> enough for the reset to complete, which makes the DAC look like it needs
> a longer settle time than it does. The -6 is the i2c-qcom-geni mapping
> of an address NACK, so the failure reads as a device that is not there
> rather than one that is not ready yet.
> 
> Those failed writes also cost the register cache: regmap drops the cache
> entry behind a write it could not complete, so the format and soft mute
> writes of the failed stream take their registers out of the cache, and
> reads of them go to a device that still is not answering.
> 
> Stop trying to pick the moment at which the device has to be reachable.
> Keep the regmap in cache-only mode until the control port has answered
> once, and do the waiting in pcm1681_ensure_ready(), called from
> hw_params where the host interface is up and sck is known to be running.
> Probe and runtime resume call it too, so a board whose sck runs
> continuously is still set up as early as it was before, but neither
> fails when the device stays quiet: failing probe would take the DAC away
> for good over a clock that is simply not running yet, and while no
> stream is running there is nothing that needs the device to be reachable
> anyway. Resume only probes the control port, it leaves the reset to
> hw_params rather than stalling a resume for a clock that may never
> start.
> 
> A device that does answer is soft reset before the cache is replayed
> onto it, so the cache describes the device instead of assuming the
> registers still hold their power-on defaults.
> 
> Fixes: 8987e9a24f45 ("ASoC: codec: pcm1681: Add optional SCK clock and runtime PM support")
> Assisted-by: Claude:claude-opus-5-5

The kernel process has been updated to stop using Assisted-by and hence
the following checkpatch issue.

  WARNING: Non-standard signature: Assisted-by:
  #54:
  Assisted-by: Claude:claude-opus-5-5

  ERROR: Unrecognized email address: 'Claude:claude-opus-5-5'
  #54:
  Assisted-by: Claude:claude-opus-5-5

> Signed-off-by: Mohammad Rafi Shaik <mohammad.rafi.shaik@oss.qualcomm.com>

Also I tested the patch on RRD board (with open boot). It seems to fix
the issue with 'reboot' command but not with power recycle (Power On via
Alpaca).

[   33.862151] pcm1681 0-004c: Control port not responding, check sck and the supplies
[   33.862155] pcm1681 0-004c: ASoC error (-6): at snd_soc_dai_hw_params() on pcm1681-hifi
[   33.862206]  PCM1681 Playback: ASoC error (-6): at __soc_pcm_hw_params() on PCM1681 Playback
[   33.862209]  MultiMedia1 Playback: ASoC error (-6): at dpcm_fe_dai_hw_params() on MultiMedia1 Playback

Shawn

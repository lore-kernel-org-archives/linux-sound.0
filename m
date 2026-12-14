Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797228898;
	b=jebPM3Feou+fsVTIGm8MS0Fy35M6cBv/enWQP8mih5YTCz0P3yvvRlpjpOVUD9gMvZmf
	 2+hEmeI2BqdOLS22BvHX4vmZNX8+5Io2w11Nfh8OkdGQnitzDV5H0mMfrsCpjAj7do6Is
	 1Cyy9ydCh62HeJvDJDKxHveAKZs8FmSsZgqM7JHCnhZN3EEgsSLvpEcICYron+rZtUSIs
	 ZB+CWWVmnNtOBj3hecj6FnLqJiMw7JPny45y87E7digtJcvm3ww/mQwWXyRtU7wXKIYgJ
	 BJOGWjB9uzOCAhsqB0IPIPdqCNUNTJBv31pLNzM8gfxgM0tPhW6vRstvqNYBAnO+Olw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797228898;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=XDiRCYxdaQZ/Zg7uc1tN2rWUTk3h9ppMqmWZ4T7ZM8E=;
	b=I9iypy6HUng4/DG3PtmMlD7HoQXqXuyzv7OSki2nD8JEv+Z5cNU6mrIXqBgky3FkvxHz
	 MW+q+MJ9ZIpL+nbzfLd5LqYtTZVbgN8vByBwQC7lz3ZQW3S91d8YhlWmwaqrI96YGMdML
	 cIJzmrhj+Y3aWHE1UBPWIcmTCIV0z2XLbRxM4RDV6IIqr+Qyd/slK/ojrcWUs9CpCqUCU
	 vB6k2Ojhy2tQKcsVdJsl5STN4SuVdMgsNo6rDYhUIV+9ekDAB3T33TYUQElZMZQ29lGnl
	 CnajiYlJ6QDAfQkTx+DKkvUPremiWIXSvSEDqhHgzV8VMGwAwlWZlCVhetOf8t2O//w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=J8f68ViT;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Y3rYHEJd;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8B8BB606A32D
	for <linux-sound@vger.kernel.org>; Mon, 14 Dec 2026 06:14:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8B8BB606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=J8f68ViT;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Y3rYHEJd
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BE3fCEI944859
	for <linux-sound@vger.kernel.org>; Mon, 14 Dec 2026 06:14:56 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=XDiRCYxdaQZ/Zg7uc1tN2rWU
	Tk3h9ppMqmWZ4T7ZM8E=; b=J8f68ViTJWl/LroxBdiGaTPIvH9R4OURc1FGQL9U
	Z8HdzHb0S/fDs3YwB7Zf8b8jW6zA8tEoqXaQocTZr/aj+vb/jbVnbjboyo3ZpV/2
	tOEjbNWYfLi8s8R+s8tZD3D1jgc80MlOjnl8Q1bsS7+CHt8sM12jIj59GdtxnYnJ
	XxBz3ojUK74cRLZY6iPT4s+KDR5CHS/XmIIjntfoz5krerllBgQkfAfvzeCm9OBs
	iHiFhb/xz5LlrORQQAKrbhMAlqqnAG2zlge6RAxBg5d3BuSdm4PVbR9UnVGFSIKM
	nNOEu/Qp+a7MpY2OcUJStnFL2RBHw3q/6H/4OCBUtbE/ug==
Received: from mail-dy1-f199.google.com (mail-dy1-f199.google.com [74.125.82.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgyfhcnce-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-sound@vger.kernel.org>; Mon, 14 Dec 2026 06:14:56 +0000 (GMT)
Received: by mail-dy1-f199.google.com with SMTP id 5a478bee46e88-3425098ae4bso3964566eec.0
        for <linux-sound@vger.kernel.org>; Sun, 13 Dec 2026 22:14:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797228895; x=1797833695; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=XDiRCYxdaQZ/Zg7uc1tN2rWUTk3h9ppMqmWZ4T7ZM8E=;
        b=Y3rYHEJdC4TmDqfsP2tYJiAr5YNQQff2KPlUdChaDqwTYHyQAOZGmSKWO4B6XW1/Ka
         OY8SNJWcV++kAdDWxcd6JlotIj4xbUCahWw0/jp7XzL1zTJXglD39Ujgbh2m6i7zUZNa
         Fb2S4gEC/OEAA0UB6EOwMnxTbu/Xgsaje7ZhBfJHmUqCpR/SqtqB/Sj2kFG/MGruLC15
         VJJoH8lCR5r7Zibhej3XnLwZ30xjToYHgPghq532QWVWV+pvymImyUwsLthMbZdnfbhk
         1tHTEy1RFflrmV5XY1O2yCVS4SVtCdGijMMpI/EsJWosZy8Iy3Av/td2xJe9jUkp52Qj
         8JVg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797228895; x=1797833695;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=XDiRCYxdaQZ/Zg7uc1tN2rWUTk3h9ppMqmWZ4T7ZM8E=;
        b=YD6x6ZPUQNii9H5kT8/2Io1XxZ+XRLx/MF0lf2G4o4hEedaUP0iySkcUARSGDltuko
         /+YpmCv0m2dVbdEMNm2mgQTeQcP+mzumrZUG3VRCzh2merx2xVV3s8q1OqQRQMI+ZxAP
         FJcE/0f9aQGSCfPxGpkeTmEsH3ayNSaXe9kCVzCZaAM4A5x57+GuO4YPP5ev5w6sWwgq
         YrdjGy/e/POz+Z/qyjiZuEmVI3KY8Hqpe0m22fVQAfrtmT9ONiVci/6PwxkaJuHZrgzE
         K6srzPC3hrbeZcxM+Re1T7hi5YLpwG2FCNAcJGbo6OI18olp1yaDc4pnSzR+2HPK0mwd
         j17Q==
X-Forwarded-Encrypted: i=1; AL+hErGbYtRYag9gcBrLI7bUhMPP74swR1InszxDonE2WG237kMrgtPNysshcq3v2jfRB+fYN2vSMCq+VpreDw==@vger.kernel.org
X-Gm-Message-State: AB4q+uEZXOYiR8k1Ohen6plcETM5nn2nN/I1XPwcx/i69Z371lrySI0A
	rlH2DI0QTqwh/Em5kc3c+aQH0mBcS1FCDqYy2xAbTVb+fpsTbGAGvHv5IrZGRxNvTV2n8MqALWS
	215VOZUhdPlZ1W12eBwy+yJrbkyA9eZEb9A6X0w445l9ktBz1S/4sTGsiGp2hBf3/Dw==
X-Gm-Gg: AZFdTZf7qu0FLe5AOM3jEnpQexe+A+AywukshwaeO4QKKiKE+zQJVJ3oeXz6gKCgJuj
	YIU+435+6/M3Jk4RG6BHBupqO+ZhnMr02KFDq+w/1AhS5i9h5XJN30CGwQMW9xFGvRr/RNXvFVV
	PaNH5PlRDduRtgdw95/B1lUrlOuyafeEZhCOW2Wmtals8AbKoBhCe7mllJE2Km0r/pKp2Rx4xdI
	DUoV6+LtBuzs7ORtOWKbs2SPWz0JfEQ1kKITVaYe4xTsk8yGYWJqAO/9ydF/02HUKhyvwb9l9ri
	I7/lU236zjuaYPwtrXuGUo/7Am2ZSCUuKhEnguKJBxi1i1pjZgiDL596vOkJ2lmGh8/SxiQTdwQ
	WBjgdJTGiU4eY9P/OTg9nAl1TL/NJCfB0y+F+qoOrt2nU3sC5h9Yevqbxd2al3GF6fnWFl1UdDR
	O1UrRzStNAF3ac0PX7ABGMuny2S98=
X-Received: by 2002:a05:7300:e789:b0:386:6c8e:b4f7 with SMTP id 5a478bee46e88-389f4c872a0mr10102670eec.12.1797228895107;
        Sun, 13 Dec 2026 22:14:55 -0800 (PST)
X-Received: by 2002:a05:7300:e789:b0:386:6c8e:b4f7 with SMTP id 5a478bee46e88-389f4c872a0mr10102635eec.12.1797228894446;
        Sun, 13 Dec 2026 22:14:54 -0800 (PST)
Received: from QCOM-aGQu4IUr3Y (i-global052.qualcomm.com. [199.106.103.52])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f7729041sm28339139eec.27.2026.12.13.22.14.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 22:14:53 -0800 (PST)
Date: Mon, 14 Dec 2026 14:14:48 +0800
From: Shawn Guo <shengchao.guo@oss.qualcomm.com>
To: Ajay Kumar Nandam <ajay.nandam@oss.qualcomm.com>
Cc: Srinivas Kandagatla <srini@kernel.org>, Mark Brown <broonie@kernel.org>,
        Liam Girdwood <lgirdwood@gmail.com>, Jaroslav Kysela <perex@perex.cz>,
        Takashi Iwai <tiwai@suse.com>,
        Mohit Sharma <mohit.sharma@oss.qualcomm.com>,
        Prasad Kumpatla <prasad.kumpatla@oss.qualcomm.com>,
        linux-sound@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 0/3] ASoC: qcom: qdsp6: Fix audio after an ADSP restart
Message-ID: <ax-JWLN5Dc_jIU6l@QCOM-aGQu4IUr3Y>
References: <20261130075333.43354-1-shengchao.guo@oss.qualcomm.com>
 <e6afc75e-c599-412f-890c-649049abcf32@oss.qualcomm.com>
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
In-Reply-To: <e6afc75e-c599-412f-890c-649049abcf32@oss.qualcomm.com>
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDAyNCBTYWx0ZWRfX/8t805+nZN0X
 sA+FTjW1+nec6u1yjGSJcfuGMCp7yRsbA7o6tK8tPL6lw8HxVIyw6SzoTtvsGby+nTM0vo4/v7x
 TqIqzzjlEsSMQpLOhWt6uB0NXgt7Y9rRdGtyOgORQDielWxx8Fa4C0tvqjMdwSzmXvMM+FHMwnd
 nKOyFdURPyb/G5RlnkXT67dOm+ugxcNuEbAe19a7nS8WRyWlMo0Xxt3eVKYIid+KzzkiuiH54tc
 a5aapfc7DGAgDbJIj/Zfd69jt0hwCMu4yD4XnzwDo/PGsujj+uhye9afF1d96lfreHvPeq7aqG8
 Kj83lBtEwR5aV19gE/90mH2EbylB4la2kwcAnj3MeVjyZQ6qDK6aptW3wCdri/qfHJCvaE2JKi+
 YyCn9Ly8kzPbS+N/djuyAVWIlVck7QOD5KFDnwsd1OzElGZEaL7EmvSazt/LNjwiq1K9rqjRwcf
 L1bvIAUnw7vgkvl02cw==
X-Proofpoint-GUID: 3hWAIS-85jnBXTOtRCYEW9ZTg31BMiys
X-Proofpoint-ORIG-GUID: 3hWAIS-85jnBXTOtRCYEW9ZTg31BMiys
X-Authority-Analysis: v=2.4 cv=M6nYuCws c=1 sm=1 tr=0 ts=6b1f8960 cx=c_pps
 a=cFYjgdjTJScbgFmBucgdfQ==:117 a=b9+bayejhc3NMeqCNyeLQQ==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=EUspDBNiAAAA:8 a=MZsbh01-Yzh68rFe9m4A:9 a=CjuIK1q_8ugA:10
 a=scEy_gLbYbu1JhEsrz4S:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDAyNCBTYWx0ZWRfX7qoB4TVY9I/k
 hwHQ4K2JxdbLbkMqxBf28Rmuzi+JvgELSutFqSY4Qc8vHw7YFOnI22ApH6J/R+q3BqTdJ5JmaAQ
 NcS74dNbYM33LBGWBH2ULa6mXHkJANk=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_01,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 impostorscore=0 lowpriorityscore=0 malwarescore=0 adultscore=0
 spamscore=0 suspectscore=0 phishscore=0 bulkscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612140024

On Tue, Dec 01, 2026 at 04:25:41PM +0530, Ajay Kumar Nandam wrote:

[...]

> Hi Shawn

Hi Ajay,

Sorry for the late reply!

> I have been working independently on the same clock-controller lifetime
> issue after an ADSP restart, and I took a slightly different approach.
> 
> In my case, the clock-controller device is still destroyed and recreated.
> During the new provider's probe(), before the provider is marked bound, I
> re-add the consumer links using device_link_add(...,
> DL_FLAG_AUTOPROBE_CONSUMER). The links are therefore dormant when probe()
> returns, and device_links_driver_bound() subsequently picks up the consumers
> for reprobe. I have validated this across repeated ADSP restart cycles on
> Kodiak & Glymur setups.
> 
> I saw your comment that you tried re-adding the device link but the consumer
> was not automatically reprobed. Do you remember where in the provider
> lifecycle you added the link? I'm wondering whether the difference is that
> mine is added from inside the provider's probe() before it returns.
> 
> below is my patch so you can compare the two approaches.

Thanks for sharing the patch.

I didn't re-add the link from the provider.  What I tested was the
initial fw_devlink link pointing at the clock controller instead of the
remoteproc device.  With that, the consumers get unbound when the DSP
stops, but nothing re-creates the link for the new controller device, so
they are never probed again.  Your patch fills exactly that gap.

However, it only works for consumers that are already unbound when the
link gets added.  With the stock fw_devlink link to the remoteproc
device, the consumers stay bound across the DSP stop.  When your link is
added from the new provider's probe, device_link_init_status() puts it
in DORMANT (supplier probing, consumer bound), device_links_driver_bound()
moves it to AVAILABLE, and driver_deferred_probe_add() is a no-op for an
already bound consumer.  The consumer keeps the clk handles it got from
the old provider, which are on clk_nodrv_ops by then.  On the next stop,
device_links_unbind_consumers() only unbinds consumers of ACTIVE links,
so it isn't unbound then either.

I tested your patch on Nord.  The sound card comes back after an ADSP
restart, but playback still fails:

  pcm1681 0-004c: Failed to enable sck: -6
  pcm1681 0-004c: ASoC error (-6): at snd_soc_pcm_component_pm_runtime_get() on pcm1681.0-004c

After the restart, pcm1681's only link on the DSP side is the boot-time
one to the remoteproc device, and the codec is still bound to its driver:

  # ls /sys/class/devlink | grep 0-004c
  i2c:0-004c--platform:sound
  platform:4c00000.remoteproc--i2c:0-004c
  platform:f100000.pinctrl--i2c:0-004c
  platform:regulator-3p3-dac--i2c:0-004c
  platform:regulator-5p0-dac--i2c:0-004c
  regulator:regulator.32--i2c:0-004c
  regulator:regulator.33--i2c:0-004c
  # readlink /sys/bus/i2c/devices/0-004c/driver
  ../../../../../../../bus/i2c/drivers/pcm1681

On your Kodiak/Glymur setups, are the consumers actually unbound when
the ADSP stops, and if so, what unbinds them?  I'd like to understand why
it works there.

> Signed-off-by: Ajay Kumar Nandam <ajay.nandam@oss.qualcomm.com>
> ---
>  sound/soc/qcom/qdsp6/q6dsp-lpass-clocks.c | 53 ++++++++++++++++++++++
>  1 file changed, 53 insertions(+)
> 
> diff --git a/sound/soc/qcom/qdsp6/q6dsp-lpass-clocks.c
> b/sound/soc/qcom/qdsp6/q6dsp-lpass-clocks.c
> index 94d96130245e..3cafdfee4e7e 100644
> --- a/sound/soc/qcom/qdsp6/q6dsp-lpass-clocks.c
> +++ b/sound/soc/qcom/qdsp6/q6dsp-lpass-clocks.c
> @@ -8,6 +8,7 @@
>  #include <linux/device.h>
>  #include <linux/platform_device.h>
>  #include <linux/of.h>
> +#include <linux/of_platform.h>
>  #include <linux/slab.h>
>  #include <dt-bindings/sound/qcom,q6dsp-lpass-ports.h>
>  #include "q6dsp-lpass-clocks.h"
> @@ -126,6 +127,55 @@ static struct clk_hw *q6dsp_of_clk_hw_get(struct
> of_phandle_args *clkspec,
>  	return ERR_PTR(-ENOENT);
>  }
> 
> +/*
> + * Recreate provider-owned clock links after an audio DSP restart.
> fw_devlink
> + * creates these links only for the provider instance seen during boot.
> + */
> +static void q6dsp_link_consumers(struct platform_device *pdev)
> +{
> +	struct device_node *prov_np = pdev->dev.of_node;
> +	struct device_node *cnp = NULL;
> +
> +	for_each_node_with_property(cnp, "clocks") {
> +		struct device_link *link;
> +		struct of_phandle_args args;
> +		struct platform_device *cdev;
> +		bool refs_this = false;
> +		int i, n;
> +
> +		/* A disabled node is never populated as a device; skip it. */
> +		if (!of_device_is_available(cnp))
> +			continue;
> +
> +		n = of_count_phandle_with_args(cnp, "clocks", "#clock-cells");
> +		for (i = 0; i < n; i++) {
> +			if (of_parse_phandle_with_args(cnp, "clocks",
> +						       "#clock-cells", i, &args))
> +				continue;
> +			if (args.np == prov_np)
> +				refs_this = true;
> +			of_node_put(args.np);
> +			if (refs_this)
> +				break;
> +		}
> +		if (!refs_this)
> +			continue;
> +
> +		cdev = of_find_device_by_node(cnp);
> +		if (!cdev)
> +			continue;

of_find_device_by_node() only finds platform devices.  pcm1681 is an
I2C device, so no link is created for it at all, and the same goes for
any SoundWire or SPI consumer.

There are also a couple of more general concerns:

 - Even when it works, every consumer of a DSP clock (macros, LPI
   pinctrl, codecs, and with them the sound card) is torn down and
   probed again on every DSP restart.

 - It walks the whole device tree on every provider probe, redoing in
   one driver what fw_devlink does in the driver core.

That's why my series keeps the clock controller device alive across DSP
restarts instead.  The consumers' clk handles then stay valid, and
q6dsp_clock_dsp_up() requests the clocks they had prepared again once
the DSP is back.

Shawn

> +
> +		/* Persistent managed link; probe ordering only, not runtime PM. */
> +		link = device_link_add(&cdev->dev, &pdev->dev,
> +				       DL_FLAG_AUTOPROBE_CONSUMER);
> +		if (!link)
> +			dev_warn(&pdev->dev, "failed to link clock consumer %s\n",
> +				 dev_name(&cdev->dev));
> +
> +		put_device(&cdev->dev);	/* of_find_device_by_node() ref */
> +	}
> +}
> +
>  int q6dsp_clock_dev_probe(struct platform_device *pdev)
>  {
>  	struct q6dsp_cc *cc;
> @@ -180,6 +230,9 @@ int q6dsp_clock_dev_probe(struct platform_device *pdev)
> 
>  	dev_set_drvdata(dev, cc);
> 
> +	/* Recreate links while they are still dormant for autoprobe. */
> +	q6dsp_link_consumers(pdev);
> +
>  	return 0;
>  }
>  EXPORT_SYMBOL_GPL(q6dsp_clock_dev_probe);
> -- 
> 2.43.0

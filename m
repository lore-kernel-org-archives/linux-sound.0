Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797267816;
	b=4piRxbSM6T6b7wn1PXjiy+oogDsKiSCHuBP7i52UkCwxGioPGgYk4858HAQ2r4GkfgEV
	 dX82xxWMCZxo/tSof/9HKNBPctvUSREmpQjKF2l52DsIfra1h50fgfwDPrj8eb35bkekB
	 NZNfERfAkVTiLkKavE7Q1kYgQnndaYiFzsxB/BYNdXStePAPabZa9SuSbw1SMWXSLRT4a
	 S3c550g1MD3ztQtstQ19ux4BIAqX3eGNFbgq/B1BQgoMHrMRstX1gQxSHS11nSadquq+M
	 WVRlnE3PJJ9fwcP9CmkwOtfwWPvWsbvr+zRsfPI6HYKLNQKCerJp2vS6/R/dO6a/YjA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797267816;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=N3HJdf5MajirT01pfC31XCi3wsoCEY0++bmEKKalqbM=;
	b=YYUEaL0nE7euKht0gYHOfb0+Ynd2N5OCwXo8TM2BYvByQ22VQ6NKW5XX3k5smmnoA30i
	 EI5U9cmq7qFBorYkrFpMjj2Db0xitruBvjWrU+6LUR/bMYrSigkwWTBTJ+PLfZ9LonTpi
	 rY2REUyrq53E0YkrfwnIYlZD7ndbZDvDFJzNMgZl8ncamrqDPbOIMkEQwLZhZ4VHftvqk
	 x68zs+QjwNQnDr9AloxegBhKjTl4gwIknvrYepgsQyQ/K30PW7QGa4gy17iWZVAHFZ+TA
	 D13QmSMKOk6vtpWO+r3KXZxoRCTmWb4mNtUfHvwEBpC+VldzriGwbEk9CI+FI1pJyYQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=OOuPfkqL;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=GyW5S9OC;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8522C606A327
	for <linux-sound@vger.kernel.org>; Mon, 14 Dec 2026 17:03:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8522C606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=OOuPfkqL;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=GyW5S9OC
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEGAwJJ1464910
	for <linux-sound@vger.kernel.org>; Mon, 14 Dec 2026 17:03:34 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	N3HJdf5MajirT01pfC31XCi3wsoCEY0++bmEKKalqbM=; b=OOuPfkqL8AygFZU3
	GQHdli/VyoEQTafIRRn8jaEvEfi7fveTX24HX6PtBuvV9Sdnefds4NCiKmKBfcl7
	7QsLmogBMhFJ3yXuyCf/y8sSmFnWf8FsbhTI1JteE8qYSs9LepkSjYpbjIAMHARN
	Smp6zVEDMMhOthwv9H23/ncHnj4npLHeqitwvL9vVsZbTBkKsmECIO+YX4wqgDhI
	krufFhiVCWmsw18c4vuOQfpr8QZ0SLDDzMPRJVSaVndiFSm8+y1Mm7jyTmpu8Jzc
	S8gZoe/4q9HJlocx4nMGbRBvhBFnxB3e++nf7lkGLlCm/dfyOfbo8FG/QcU6Bw/1
	UPlUDw==
Received: from mail-pl1-f198.google.com (mail-pl1-f198.google.com [209.85.214.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjcxpj0su-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-sound@vger.kernel.org>; Mon, 14 Dec 2026 17:03:34 +0000 (GMT)
Received: by mail-pl1-f198.google.com with SMTP id d9443c01a7336-2f04580de55so19971205ad.0
        for <linux-sound@vger.kernel.org>; Mon, 14 Dec 2026 09:03:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797267813; x=1797872613; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=N3HJdf5MajirT01pfC31XCi3wsoCEY0++bmEKKalqbM=;
        b=GyW5S9OC8Y2VWZVYxdN8Z62//Bs8cIqcvOPiHwrAcA2vIdz6y25ZGpiUlrhMpv/s3v
         LPox/xerUPLq0C69irSdjXozQQtKhb2xzMuTH9SeMae9tF538h+F2Iz94/1XrMiwTA+B
         x5mZ1Qc2DvHdZJZ8gRgPTwCL+G0vcX47AnjsbhwxqsbQ6l48Q02RFSl2musiHn6OiJ7E
         rs5rfwXeNAVbmu9xvPUtAGjKYGyAOHRD4N3bT55+XSY+dIpA9Xkgxc6BHjEgWJeL4Id/
         qad/beIa++WFB3/vvH47OrAft8X7mpSvGbicgGzyZaRTJWpoeDKItFPWaoQjYremOqfK
         ETew==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797267813; x=1797872613;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=N3HJdf5MajirT01pfC31XCi3wsoCEY0++bmEKKalqbM=;
        b=BiS4em98+GkF4iglvwQAYPalIfphPQgaTE1RwVfL4rsKRdp6txUYMWwRw1FK5OOcAp
         WhRVnn99gN4p9Yb1KzKmL6nn9dpIrdez7IcZhIGnmAXUJiJcQhgseHivMNDv8JBe+EA1
         u4Bz40V4stClpVjNLjlXWZYj+1dNPemBOWqNRIkdVrUMybXKZIdfiRSl2IITTvwvUoR6
         4zKhfCm7ib01Gerfu5SzakJhVHV0vVoyf9S+ihVRlBmiY5DDEmv0ZRB8AwZoRD95MnCn
         e/A375PYHMinfcKzd6Jh1p/3dDZTJx3W8M7hALBjJhCwyLcuNoEb5RJq+TJPlXzufQvf
         lWkQ==
X-Forwarded-Encrypted: i=1; AL+hErEkiVlsdJfbzAsM9g8dYoXvQWzOWDh5HCqYibuEBtiEPH8PKf/pajF1gUnQ+WGIltgZdc5VEqYEqTuIUw==@vger.kernel.org
X-Gm-Message-State: AB4q+uHBLAp0jVZXmOTrMDihEs7gQ2KZqL0DOIQg37YhD+v2+DSk+jo+
	giX+962PVq9Gcnjn30Xt4eK5oRRrgGyqdH3//UZHuzTHw7K/7sze+tLdkt7ItugL3iKJWRKO1CR
	9/vA75oJ5Gfzz1bBuKnyPVHEEhsXlPbSlGew+M3mmzH/fXSOXUYDgOFJCwkn5jyzch/JXAhvmfA
	==
X-Gm-Gg: AZFdTZfuY1EGItij1wgEoIJy4q1FoGZCbsL1LRSeg4ssL6cO4tkasFjpZ1LCkB0bb82
	0kmoMkAfI6icg2iXauhRCIjK8BNe+OxvGuisEBXRHQBik/YCwqeGCTRoMbWdwpnzlA0KzlTBX8Z
	bLVwsILTxQz03caK9QYTN9A0YxClgexuZrU39AikJ0WVFqJBTVoSxXmGefeojeEardmyCrD4kJO
	cb8KFY9QuQRAxuZGtaruN9ANv2ENDOAmdzvRsyeKtjFlP+Y9aNCO0hjRlT9w/FIdQep4AmV8y4o
	Mu4TbE16CcKd1B9XfBYfLQwYTdHIB2ZfpMLpP9jF8LWZq7yl3hrqAK9LwVeZMZids0Cc7sOXUJl
	qSnr8UVplL5spxlirZNNXmY7hZ2PS+S67kQP8SuzY37XpW5NtmC3GSqwaVVhvQPWf9eOcSR6PUr
	y4RhcG8akL+F44
X-Received: by 2002:a17:902:e5c3:b0:2ed:1df2:8b35 with SMTP id d9443c01a7336-2f4a93dfb77mr57297885ad.37.1797267812909;
        Mon, 14 Dec 2026 09:03:32 -0800 (PST)
X-Received: by 2002:a17:902:e5c3:b0:2ed:1df2:8b35 with SMTP id d9443c01a7336-2f4a93dfb77mr57297405ad.37.1797267812304;
        Mon, 14 Dec 2026 09:03:32 -0800 (PST)
Received: from [192.168.1.8] ([106.203.207.244])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f4b30b2031sm47352965ad.30.2026.12.14.09.03.27
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 14 Dec 2026 09:03:31 -0800 (PST)
Message-ID: <72f07481-fa66-4404-bf8f-4b1d40e9315e@oss.qualcomm.com>
Date: Mon, 14 Dec 2026 22:33:25 +0530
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
To: Shawn Guo <shengchao.guo@oss.qualcomm.com>
Cc: Srinivas Kandagatla <srini@kernel.org>, Mark Brown <broonie@kernel.org>,
        Liam Girdwood <lgirdwood@gmail.com>, Jaroslav Kysela <perex@perex.cz>,
        Takashi Iwai <tiwai@suse.com>,
        Mohit Sharma <mohit.sharma@oss.qualcomm.com>,
        Prasad Kumpatla <prasad.kumpatla@oss.qualcomm.com>,
        linux-sound@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org, ajay.nandam@oss.qualcomm.com
References: <20261130075333.43354-1-shengchao.guo@oss.qualcomm.com>
 <e6afc75e-c599-412f-890c-649049abcf32@oss.qualcomm.com>
 <ax-JWLN5Dc_jIU6l@QCOM-aGQu4IUr3Y>
Content-Language: en-US
From: Ajay Kumar Nandam <ajay.nandam@oss.qualcomm.com>
In-Reply-To: <ax-JWLN5Dc_jIU6l@QCOM-aGQu4IUr3Y>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA2NyBTYWx0ZWRfX6/kNlWfXecrr
 XqlOd7AMsk48W44F6z4+WoKHZG5uo+AfBg3JlqPIJnwvu2zyYPLrPnnjL/cRMlWQfTrTnho3uiw
 kw+VXN1hyxa4D5dUpKGbz3gm73gqrlbIgo7WxIlrMJ32MsVbU0OUD7Vx5eqExZbUtZA1ZvhxT+v
 AsG0MLlSIc9XfyV3S9yztfzFkzhG/7Pfhy6UkLd20rp3pLFWM6cZSSLO6GRYMpPLYAPE1qSLfGg
 0PeQitxJESIZh7eMMSMwEnY3YlUazWACguR6/5qK0GbL3jNXuShe5CFUM9ypb5eoXP2L4dbJAto
 Zrrf2jK+YlEFDc22CeDugbqmY4UBB/gRl5CtZFVkWnVzJuQ/wVHAWHcmbm2wnppHEIXgKIwhFhj
 U/7wpFnZm1Im4zRW6zumdu3qyA4kEZ7avzIfrDsrwujsG8QDKy4vrfoYjN6nuRalbalfmvfygFW
 ZujnDfTnkJWSx72Enbw==
X-Authority-Analysis: v=2.4 cv=Iv2L47/g c=1 sm=1 tr=0 ts=6b202166 cx=c_pps
 a=MTSHoo12Qbhz2p7MsH1ifg==:117 a=fKaJmuHPCQaIh0XIkxCUpg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=dJ8ox40NMbwIYoQYuVIA:9 a=QEXdDO2ut3YA:10
 a=GvdueXVYPmCkWapjIL-Q:22
X-Proofpoint-ORIG-GUID: F92OOWbZOYTgt7fHv9mKE0_g0up6O76c
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA2NyBTYWx0ZWRfX5OrTFrw/R3Ra
 5xjjJY5ExmzQzHa0or2A0iIbDjvZ5v4iVS0LQjiDhaWyAtca66Bl5aU4xE89hgeBYFAy0/cSAFn
 gx7WAbSFQGKnV98x02UNuMdgwSyEPfg=
X-Proofpoint-GUID: F92OOWbZOYTgt7fHv9mKE0_g0up6O76c
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_04,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 lowpriorityscore=0 priorityscore=1501 bulkscore=0 phishscore=0
 suspectscore=0 impostorscore=0 adultscore=0 spamscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612140067



On 12/14/2026 11:44 AM, Shawn Guo wrote:
> On Tue, Dec 01, 2026 at 04:25:41PM +0530, Ajay Kumar Nandam wrote:
> 
> [...]
> 
>> Hi Shawn
> 
> Hi Ajay,
> 

Hi Shawn,

Thanks for testing my patch on Nord and explaining the behaviour.

I went back and checked the device links on Glymur. With my patch, the 
managed links created using DL_FLAG_AUTOPROBE_CONSUMER caused the linked 
audio macro devices and LPI pinctrl to unbind when the clock-controller 
supplier was removed. The SoundWire controllers themselves were not part 
of that unbind sequence.

The earlier validation on Kodiak and Glymur also included some 
additional lifecycle fixes that I had not mentioned in my previous reply:

https://lore.kernel.org/all/20261203-ak-gt-reset-gpio-aux-recreate-v1-1-7795ec3fcbd9@oss.qualcomm.com/

-  controller lifecycle fixes on unbind/reprobe

https://lore.kernel.org/all/20261203-ak-gt-soundwire-qcom-mmrole-rework-v1-0-046ce68c8b0e@oss.qualcomm.com/

- recreate auxiliary device when backing GPIO chip is replaced

https://lore.kernel.org/all/20261203-ak-gt-wcd9378-defer-scp-init-v1-1-33d834e8d307@oss.qualcomm.com/

- defer SoundWire SCP init until attachment

These addressed issues encountered during controller and codec 
teardown/reprobe. So the earlier SSR result was with the complete patch 
stack, not just my local QDSP6 device-link change.

After reviewing your approach, I moved the Glymur validation to your 
persistent clock-controller implementation. Keeping the controller alive 
and restoring the DSP clock requests avoids depending on consumer 
teardown and reprobe.

With your v2 series, ADSP stop/start completed, but playback initially 
failed because the SoundWire controller remained registered while its 
hardware state was lost across the restart.

I worked on the additional SoundWire recovery changes and posted them here

https://lore.kernel.org/all/20261214-sdw-ssr-recovery-final4-v1-v1-0-79dcb5b3d7dc@oss.qualcomm.com/

With your three patches, Mohit's GPR callback-registration fix and the 
SoundWire recovery changes, I've validated four consecutive ADSP 
restarts on Glymur CRD using next-20261209. Playback passed 20/20 
attempts and capture worked.

Thanks
Ajay Kumar Nandam




> Sorry for the late reply!
> 
>> I have been working independently on the same clock-controller lifetime
>> issue after an ADSP restart, and I took a slightly different approach.
>>
>> In my case, the clock-controller device is still destroyed and recreated.
>> During the new provider's probe(), before the provider is marked bound, I
>> re-add the consumer links using device_link_add(...,
>> DL_FLAG_AUTOPROBE_CONSUMER). The links are therefore dormant when probe()
>> returns, and device_links_driver_bound() subsequently picks up the consumers
>> for reprobe. I have validated this across repeated ADSP restart cycles on
>> Kodiak & Glymur setups.
>>
>> I saw your comment that you tried re-adding the device link but the consumer
>> was not automatically reprobed. Do you remember where in the provider
>> lifecycle you added the link? I'm wondering whether the difference is that
>> mine is added from inside the provider's probe() before it returns.
>>
>> below is my patch so you can compare the two approaches.
> 
> Thanks for sharing the patch.
> 
> I didn't re-add the link from the provider.  What I tested was the
> initial fw_devlink link pointing at the clock controller instead of the
> remoteproc device.  With that, the consumers get unbound when the DSP
> stops, but nothing re-creates the link for the new controller device, so
> they are never probed again.  Your patch fills exactly that gap.
> 
> However, it only works for consumers that are already unbound when the
> link gets added.  With the stock fw_devlink link to the remoteproc
> device, the consumers stay bound across the DSP stop.  When your link is
> added from the new provider's probe, device_link_init_status() puts it
> in DORMANT (supplier probing, consumer bound), device_links_driver_bound()
> moves it to AVAILABLE, and driver_deferred_probe_add() is a no-op for an
> already bound consumer.  The consumer keeps the clk handles it got from
> the old provider, which are on clk_nodrv_ops by then.  On the next stop,
> device_links_unbind_consumers() only unbinds consumers of ACTIVE links,
> so it isn't unbound then either.
> 
> I tested your patch on Nord.  The sound card comes back after an ADSP
> restart, but playback still fails:
> 
>    pcm1681 0-004c: Failed to enable sck: -6
>    pcm1681 0-004c: ASoC error (-6): at snd_soc_pcm_component_pm_runtime_get() on pcm1681.0-004c
> 
> After the restart, pcm1681's only link on the DSP side is the boot-time
> one to the remoteproc device, and the codec is still bound to its driver:
> 
>    # ls /sys/class/devlink | grep 0-004c
>    i2c:0-004c--platform:sound
>    platform:4c00000.remoteproc--i2c:0-004c
>    platform:f100000.pinctrl--i2c:0-004c
>    platform:regulator-3p3-dac--i2c:0-004c
>    platform:regulator-5p0-dac--i2c:0-004c
>    regulator:regulator.32--i2c:0-004c
>    regulator:regulator.33--i2c:0-004c
>    # readlink /sys/bus/i2c/devices/0-004c/driver
>    ../../../../../../../bus/i2c/drivers/pcm1681
> 
> On your Kodiak/Glymur setups, are the consumers actually unbound when
> the ADSP stops, and if so, what unbinds them?  I'd like to understand why
> it works there.
> 
>> Signed-off-by: Ajay Kumar Nandam <ajay.nandam@oss.qualcomm.com>
>> ---
>>   sound/soc/qcom/qdsp6/q6dsp-lpass-clocks.c | 53 ++++++++++++++++++++++
>>   1 file changed, 53 insertions(+)
>>
>> diff --git a/sound/soc/qcom/qdsp6/q6dsp-lpass-clocks.c
>> b/sound/soc/qcom/qdsp6/q6dsp-lpass-clocks.c
>> index 94d96130245e..3cafdfee4e7e 100644
>> --- a/sound/soc/qcom/qdsp6/q6dsp-lpass-clocks.c
>> +++ b/sound/soc/qcom/qdsp6/q6dsp-lpass-clocks.c
>> @@ -8,6 +8,7 @@
>>   #include <linux/device.h>
>>   #include <linux/platform_device.h>
>>   #include <linux/of.h>
>> +#include <linux/of_platform.h>
>>   #include <linux/slab.h>
>>   #include <dt-bindings/sound/qcom,q6dsp-lpass-ports.h>
>>   #include "q6dsp-lpass-clocks.h"
>> @@ -126,6 +127,55 @@ static struct clk_hw *q6dsp_of_clk_hw_get(struct
>> of_phandle_args *clkspec,
>>   	return ERR_PTR(-ENOENT);
>>   }
>>
>> +/*
>> + * Recreate provider-owned clock links after an audio DSP restart.
>> fw_devlink
>> + * creates these links only for the provider instance seen during boot.
>> + */
>> +static void q6dsp_link_consumers(struct platform_device *pdev)
>> +{
>> +	struct device_node *prov_np = pdev->dev.of_node;
>> +	struct device_node *cnp = NULL;
>> +
>> +	for_each_node_with_property(cnp, "clocks") {
>> +		struct device_link *link;
>> +		struct of_phandle_args args;
>> +		struct platform_device *cdev;
>> +		bool refs_this = false;
>> +		int i, n;
>> +
>> +		/* A disabled node is never populated as a device; skip it. */
>> +		if (!of_device_is_available(cnp))
>> +			continue;
>> +
>> +		n = of_count_phandle_with_args(cnp, "clocks", "#clock-cells");
>> +		for (i = 0; i < n; i++) {
>> +			if (of_parse_phandle_with_args(cnp, "clocks",
>> +						       "#clock-cells", i, &args))
>> +				continue;
>> +			if (args.np == prov_np)
>> +				refs_this = true;
>> +			of_node_put(args.np);
>> +			if (refs_this)
>> +				break;
>> +		}
>> +		if (!refs_this)
>> +			continue;
>> +
>> +		cdev = of_find_device_by_node(cnp);
>> +		if (!cdev)
>> +			continue;
> 
> of_find_device_by_node() only finds platform devices.  pcm1681 is an
> I2C device, so no link is created for it at all, and the same goes for
> any SoundWire or SPI consumer.
> 
> There are also a couple of more general concerns:
> 
>   - Even when it works, every consumer of a DSP clock (macros, LPI
>     pinctrl, codecs, and with them the sound card) is torn down and
>     probed again on every DSP restart.
> 
>   - It walks the whole device tree on every provider probe, redoing in
>     one driver what fw_devlink does in the driver core.
> 
> That's why my series keeps the clock controller device alive across DSP
> restarts instead.  The consumers' clk handles then stay valid, and
> q6dsp_clock_dsp_up() requests the clocks they had prepared again once
> the DSP is back.
> 
> Shawn
> 
>> +
>> +		/* Persistent managed link; probe ordering only, not runtime PM. */
>> +		link = device_link_add(&cdev->dev, &pdev->dev,
>> +				       DL_FLAG_AUTOPROBE_CONSUMER);
>> +		if (!link)
>> +			dev_warn(&pdev->dev, "failed to link clock consumer %s\n",
>> +				 dev_name(&cdev->dev));
>> +
>> +		put_device(&cdev->dev);	/* of_find_device_by_node() ref */
>> +	}
>> +}
>> +
>>   int q6dsp_clock_dev_probe(struct platform_device *pdev)
>>   {
>>   	struct q6dsp_cc *cc;
>> @@ -180,6 +230,9 @@ int q6dsp_clock_dev_probe(struct platform_device *pdev)
>>
>>   	dev_set_drvdata(dev, cc);
>>
>> +	/* Recreate links while they are still dormant for autoprobe. */
>> +	q6dsp_link_consumers(pdev);
>> +
>>   	return 0;
>>   }
>>   EXPORT_SYMBOL_GPL(q6dsp_clock_dev_probe);
>> -- 
>> 2.43.0


Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798708923;
	b=xSw/+AQUZA3VjGr8N2/zN4MAF8HqZwEMSFZwHb0yDzB00+G+iU/1IFU0RskY1122KHhT
	 xMXGhbkaPVGYin1AHGhH7vGEptBffsCQZKGERkDTba0einYZpgmGZn5Ifii5mcd5ptCzO
	 bk7d0if3eK6TAEtw/TPmqbGbrskFOZ3Qm66Ln71xRQE2QqFNFxzWrvdwkq5+kFlqs7C5U
	 zr9gPVwsk2VWJ/LmXpuqDl/kteItj/h2ZD5EOVU67k3jo74SiUzb1O/vUgVWCrf7JOc2k
	 X1nbCMl7hFwoMJ8u/696Ac/7iyW1NMsgKDTTXzBsGuHU4Q0p7GKUDCAfD2+npBtQ6sQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798708923;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=WKc3t9WoJ9uCmHB93j+SdNmoizats8djW7bp80MkCik=;
	b=OHYtluNdot49k2nRV4sbgLFDx/n4/lLJpo4YGTPpo9oe5GzcNan3o/F9eT6K2PRhJX1y
	 8A3vc7Ud+iZPFZWp3O9fNynzhua6negTJzI7m2mT2U53yFvi/zeoomQvTXwIA/FnfyzcY
	 vtMK8cG9oFzwNeALqcyrBwi6tHxh+friNlVn3PuQIZQSoD1oNi91ChXyyyE+Hy5SXIuT2
	 ImfBjCykqjqSq5qcqBPl7DnuBh92/ata7skLudW7lnbmlvl3eubeXwOrwluItt/K/6wUA
	 DmwLN0vz0+bYnGsPQkmULlrGXs8t2WK2I/G/sW/6ngd9g7K+6UDVzKV0MNTkfNORfQQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Qr6WqWl+;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=acnUOLUB;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 36A17606A31F
	for <linux-sound@vger.kernel.org>; Thu, 31 Dec 2026 09:22:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 36A17606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Qr6WqWl+;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=acnUOLUB
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BV5u0ob3361645
	for <linux-sound@vger.kernel.org>; Thu, 31 Dec 2026 09:22:02 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=WKc3t9WoJ9uCmHB93j+SdNmo
	izats8djW7bp80MkCik=; b=Qr6WqWl+b7gGjQcBEcdb8dRcRETclaTYdIpFfrA8
	YMe6YqdKeRuAyzrODuCd9fMuiw98IENezFbEfzKt75o6wVv4GVcR+cealQd0cunV
	AjTkO6DCDdF8w/DDAefF2A6DEYI/1gf1cGkaNb0sktAWcgVCFOqg1/huHLvSydCc
	qIbtIPGMCKhUstqwoOgtoWLWs0jRAazuQi7rFHbaZr8X7mU38kjJtpXpvKoCnwnT
	T+IsmQrX69BiudUJMLGYLOf8FokUPq3kKylG3DjaKb6Rkeot+9b/5V1XxFeYp4gV
	SLJRt2btVORtF7U1r/VuIr/nvlHmAB/zfBevJVuDU1EpQA==
Received: from mail-pl1-f200.google.com (mail-pl1-f200.google.com [209.85.214.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jwdu40vry-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-sound@vger.kernel.org>; Thu, 31 Dec 2026 09:22:02 +0000 (GMT)
Received: by mail-pl1-f200.google.com with SMTP id d9443c01a7336-2f69fa74768so77229595ad.2
        for <linux-sound@vger.kernel.org>; Thu, 31 Dec 2026 01:22:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798708922; x=1799313722; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=WKc3t9WoJ9uCmHB93j+SdNmoizats8djW7bp80MkCik=;
        b=acnUOLUB5PX3TiOB88cuA9ldMvqmEi9KCItKcAoN/omylok1MA06OBVZy/MZF/3pbV
         o/WoMt2SdXNakz1+VMbXA0C/UtmLirESfevRLVS0olwRuNjTTkFF/6dxtLhkE+sUo2mg
         3GOT/FoDWNeCD6mj/xZMS9K/HFIa6vzL1E/lqMG4LulRyNwAG6AlCwiIkj7dO9SQmCI6
         Hgd5uHRXH38N9XJcmEUcyO6ujDcLZ4tYaF9p2cFDvi2meAmMxl2omUYOwjP0DU+5QnaW
         LR5h7rY2n+lt3ueGnbgM9GyRALvbI8Ey3kPYeFgDGCvX+jfZy2Cs6kNJZz4oOkeFp7fS
         3hQw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798708922; x=1799313722;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=WKc3t9WoJ9uCmHB93j+SdNmoizats8djW7bp80MkCik=;
        b=PGiHnXJHZh3Wp+0XuRb/GuNFtJRV1Jj7EN5eYsESNYIGGfm0hkQASmJxbrOwteH3AQ
         ZArn34A7dCbLFN+tdwTGM0Co8oHx6EHPv5fOJG3nc8WhySYN8ebmegCUyEw6i9vE2HOY
         XUkA4Mp6TnbwEXhkyl77BQxFmhXG0O90yJL8i3KVNfOa1MlHD4QdnKkHXhjCZw2SWIJM
         A6vHMY+RHc/fBxIGVqx1KAJhyzKd7P0jQzi5ym2TouYCmwVlBNkEqtFOSnerCEZlzzQg
         +9nDaBR9uEOLTDgCNKdmc1OvwVNehsBcAHXSBeGKhpxO+3gJkopYGujbz5rZx4p/B2nd
         XvRA==
X-Forwarded-Encrypted: i=1; AL+hErGD8CE8df4U/Kj+Ar/GXiIcvfY9LYIYU3vU0XDkqY59+B/BTQ0yAd77OtipGLju5uZWZ6VfONgxORZgag==@vger.kernel.org
X-Gm-Message-State: AB4q+uGq7O/GfBw8lNN3+YMDfEgmwpru0yaPEqEeaDg0whBVI0qe665x
	LQ6Rs1Kq28rkkLRpUvbo8V/uEzxRu1u+on9wDa9qFVCe0dcjTVqnjQz4ZujBpgO8zHus5P+tCBj
	IyB87IzdwXR1GO055t5dzU5qRiboexNby0rpq5P0uo6y3c2hujFD2DTktSMWnyIJaxliYSFH9qg
	==
X-Gm-Gg: AZFdTZe0myZdXP788iRXMYcWI/oYNmrl3hX+JgRxZzIwXohYtO0eiE328WffOfAl0vi
	X35XOyR5O5fePs225GLRZqEQeKs+0nIeOZ4ubUnT9khfIyrO81NCqkfnZH1E8LubhnDLvswUuDJ
	pbj8fx/IqY0eySS8jhtMAgfSQJWsfQ80zL3C6/Ve74wUBH10Toz93dSM2tvT42KNR4HJRQX/tkE
	9dmQBaa3OVOsjTQqjTGh8aqsLydwKqosq4nxpPQUPPSoSNky5pz3pza2z0evo4iXjl239Xe1XUn
	l+gfn/GDC7tSthVcBSJPQ0DNSgg61vJL3UIttwMj2RCmt0+3S0xBdvIKy2XpY/h1jHeZn51gLqK
	pvP9cZ/JnYfOxGQIaBffY70/s4tfBzfpi4PMUcAj+ySy3q7tpxon0NlWmzb+G5UMkgMxzN4BM5I
	en22JBNSY6eM8/bDQ1UeF0V8k=
X-Received: by 2002:a17:903:46c8:b0:2f7:61a8:24ef with SMTP id d9443c01a7336-2f7722fc8b7mr249429505ad.15.1798708921551;
        Thu, 31 Dec 2026 01:22:01 -0800 (PST)
X-Received: by 2002:a17:903:46c8:b0:2f7:61a8:24ef with SMTP id d9443c01a7336-2f7722fc8b7mr249429235ad.15.1798708920925;
        Thu, 31 Dec 2026 01:22:00 -0800 (PST)
Received: from QCOM-aGQu4IUr3Y.na.qualcomm.com ([114.94.8.21])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f7165f8cd7sm233218595ad.53.2026.12.31.01.21.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 01:22:00 -0800 (PST)
Date: Thu, 31 Dec 2026 17:21:55 +0800
From: Shawn Guo <shengchao.guo@oss.qualcomm.com>
To: Pierre-Louis Bossart <pierre-louis.bossart@linux.dev>
Cc: Vinod Koul <vkoul@kernel.org>, Srinivas Kandagatla <srini@kernel.org>,
        Bard Liao <yung-chuan.liao@linux.intel.com>,
        linux-sound@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org
Subject: Re: [PATCH] soundwire: qcom: Stop accessing the controller while the
 audio DSP is down
Message-ID: <azYes4WzOgpAWiQq@QCOM-aGQu4IUr3Y.na.qualcomm.com>
References: <20261216135802.243329-1-shengchao.guo@oss.qualcomm.com>
 <8202d8fd-763a-491d-9f95-a2d19d544440@linux.dev>
 <ayOHvwHYorjE2Ykm@QCOM-aGQu4IUr3Y>
 <9e2ac5ef-0453-43dd-8f66-26f49e539181@linux.dev>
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
In-Reply-To: <9e2ac5ef-0453-43dd-8f66-26f49e539181@linux.dev>
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjMxMDAzNyBTYWx0ZWRfX9hOO91xI9xoT
 nE0nE2RqVA7hsIFyW0kklYm7z49uIeGFnItwxgI8nn6rImW7ER462vDkZLxCyD2l/UDMVWSfmQQ
 MERpNQ3FZkCeRk9GQykLnblqtow80EE=
X-Proofpoint-GUID: 4QSL6YYrz5G8IrnraIiOOsH9KTYWkwbb
X-Authority-Analysis: v=2.4 cv=dPYzC+Zb c=1 sm=1 tr=0 ts=6b361eba cx=c_pps
 a=IZJwPbhc+fLeJZngyXXI0A==:117 a=Uz3yg00KUFJ2y2WijEJ4bw==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=aNesyfuzsFiVYmhfdvYA:9 a=CjuIK1q_8ugA:10 a=uG9DUKGECoFWVXl0Dc02:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjMxMDAzNyBTYWx0ZWRfX5ISKcdtTDhhj
 nrynnOxX9uwvBQJSSfiQg7QLwsgPRNPechJEtgtGw7YLa2l/XkSZCd28dISvy9hJSCojIChJk4E
 GicUZ0vEwPvyZVDvPmWfoVgnmmdE/N4KBN1eNnKL/8AiDaVm86wDg9v0Gaz0gCjScTXapjsDNuC
 KHksmlqO5qoh4qvOYLebay7aNSzXjXgbELS7ERijUlM3StORnJzGwJOpdntYT53aBy3TYREnJ4v
 EKx4mkW2ZpwhcYbbiRMRlYbeZ8Y8MUzKoUEdhMnfOjaLDUbcl5pMBe1GFMeAhOaieBgSCEwl13E
 vXnfbIExruwfcmqdGLdZpeR+Msaw7H0AwG9qhKLnOIPsre3AYR3ldRREYakfZ9sLqE1DqZaC1se
 qKNusjaf0ciYJu5r2A+lccowsvrzibSLdFEiehNc3UNFQbLmaesV6cJKq38DrCUGOZg1Slnx4Yc
 NV2IbLXQh+315zIZOCA==
X-Proofpoint-ORIG-GUID: 4QSL6YYrz5G8IrnraIiOOsH9KTYWkwbb
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-31_02,2026-12-30_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 impostorscore=0 phishscore=0 adultscore=0 bulkscore=0
 malwarescore=0 clxscore=1015 suspectscore=0 lowpriorityscore=0
 priorityscore=1501 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612310037

On Thu, Dec 17, 2026 at 11:20:00AM +0100, Pierre-Louis Bossart wrote:

[...]

> > Preventing it is the point, and the runtime PM reference does that for
> > the access that resets the machine today, the one in runtime suspend.
> > The check on register access is for the crash case: there, the DSP is
> > already gone at QCOM_SSR_BEFORE_SHUTDOWN, and the stream teardown that
> > follows when the sound card goes away still disables and deprepares the
> > stream, which transfers on the bus. Failing those transfers is the only
> > safe option, and the teardown carries on regardless, as the card is
> > being removed. I'll document it as that in v2.
> 
> Yeah but the entire stream state machine assumes the hardware is
> functional. It doesn't make sense to disable/deprepare a stream if the
> hardware is gone already. Somehow you need a kill switch for the whole
> SoundWire bus/streams, where you only deal with clock/power usage. On
> restart you assume that it's a hardware/bus reset and work from there.

Agreed, that's a better structure than threading the restart through
runtime PM. Let me give the hardware background first, as it's what
made v1 look the way it does.

The SoundWire controllers on these SoCs sit in the LPASS, and their
clock comes from the WSA macro, which gets its own clock from the audio
DSP: the DSP turns the LPASS clocks on and off on request of the
kernel, through the q6prm service. When the DSP stops or crashes, those
requests are dropped, and once it is running again, q6prm makes them
again when its service comes back, a little over 100 ms after remoteproc
reports the DSP up in my traces. Until then the controller has no
clock, and any access to its registers hard resets the SoC, without a
kernel message. I hit that both while the DSP was down and in the
window after it was back.

So the two notifications remoteproc gives are both at the wrong time
for a restart: QCOM_SSR_BEFORE_SHUTDOWN comes before the DSP stops, but
after it is already gone on a crash, and QCOM_SSR_AFTER_POWERUP comes
too early to touch the hardware. v1 worked around the latter by
restarting the bus on the next runtime resume, whose clock enable only
succeeds once the clocks are back. That is where the state variables
and the suspend come from, and I agree it's fragile: it doesn't recover
a bus that stays active across a restart either.

For v2, I'd do what you suggest:

 - On power-down, a kill switch: from then on nothing on the bus is
   accessed, the streams are torn down without bus transactions, the
   peripherals are marked unattached, and the controller only drops its
   interrupt and clock.

 - On power-up, a complete bus restart, as after a hardware reset:
   initialize the controller and let the peripherals attach and be
   enumerated again. To do that at the right time, I'd add a
   notification from q6prm for when the LPASS clocks are available
   again, rather than using QCOM_SSR_AFTER_POWERUP.

For the kill switch, I don't think the SoundWire core can currently
take a bus down without bus transactions, as the stream state machine
assumes working hardware, as you say. Would you prefer that in the
core, e.g. a way for a manager to mark its bus dead so that stream
operations complete without touching it, and to start it again from
reset, or kept in the qcom driver?

> > This is the sequence the qcom driver already uses: the controller
> > enumerates in hardware, and the driver passes the result to the core
> > with sdw_handle_slave_status(), in probe, in the interrupt handler, and
> > in runtime resume for buses without clock stop. The patch reuses it for
> > a bus that was reset. A core helper for re-enumerating after a manager
> > reset would be cleaner, and I'm happy to look at one, but it would also
> > change the existing callers.
> Humm, not sure what enumeration means for a controller. The enumeration
> sequence is defined in the SoundWire spec only for peripherals.

Sorry, that was sloppy wording. I meant the peripherals: the controller
has a hardware enumerator that reads the device IDs of the attaching
peripherals and assigns their device numbers, and the driver then
passes the result to the core with sdw_handle_slave_status().

Shawn

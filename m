Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796015724;
	b=mdwXrn7LN78Aqjh+5Poy6+ayvcicwSEuU/IjU5K6CsQ4lDuZYAlbVDUBX0wFuLBuU9JF
	 2ekBbmhtjGGltD6gQdsuNqSReMi0HEDsiry3TQ4Way0M+3f3ZOsLD7E0YFTtIOK0D2Nek
	 ZqWI9jcPUZyxlDAyP/ZIk1ZrJ9+bcyUodGQiYs3DqIPCgRnI136LEMjOrRBZ0fgoebg1p
	 2h2OKeUERSuqFtS0612MxMTUNNfBk2nN8MpPf9P9/PucwWeeBkiQwqjlCkwScqTUDwiiM
	 vudSSAajYsSF4Z1yUHf7M1ieNM4H7M3EeRmbgQfPnvkBbgLNo0prh/qvR3amgS4Axag==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796015724;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=wgNWcnsTNS7yp04NsKrVwuipzzkN8zlmoXEbsOOet0w=;
	b=us+9CQ10PKNJGmb/DGWla1jMwl5eaeNwKYJgJwIeG8OXpuOwhV7EhUMAc7MoOce3aK79
	 U6TtaCD9LLVW9FwiIYTtnXkBV94a+UUTNT/LNc0ULc3ofi8/y2R4yh2pN84xySRggsRl+
	 7nsyTgDf4GJPNKfy91Ca+KPWUdRPBE/ZbjffuIgnLhV4zOAdjDHJSeCHEfh6zWURxvHLI
	 vPiCW0mYaWCwmcu+qPB1HTBzqmRyfsUeWdCt7YdUT0bKQh358bOyg3YWaIl+MMrm9SrRU
	 tbTRoTq3IuypC+3PTdfnhpSlq0fKIc/w9ySlsqJ7rOZ2/Lp84TCH8VC5AOZXwxmxWIQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=IhHGOS3A;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=edgDHN12;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 96334606A327
	for <linux-sound@vger.kernel.org>; Mon, 30 Nov 2026 05:15:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 96334606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=IhHGOS3A;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=edgDHN12
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AU0kGu4865579
	for <linux-sound@vger.kernel.org>; Mon, 30 Nov 2026 05:15:22 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=wgNWcnsTNS7yp04NsKrVwuip
	zzkN8zlmoXEbsOOet0w=; b=IhHGOS3An9xda4ZE2sDc6u+u9m7ibTzREQiyiFp7
	Br0fWVrmAzKevUMz7Sq6suyzIF2Hf0+zn8zgwa0lEEBsd5ZlwYhnBh98AeD7uACH
	AlPEd3+EjGatCGz0c/tI7jeE100Jr2n3fCy7GOtLP4ktD032bAu8cOHVsI9FC0On
	QxY8sTs9R/HGtK1epXLcjMPEkRqPrLWprKlKX1YV2zM7ETFVXVBOwQM0ImB5Vcok
	PVu3O6WIxVXVnSuCioeiW35UKhvllvFXteKUJoo3rBfL2qQDi2PULCN6nVtTenmr
	rfaN29vjAw83/O3YKfz74uLnviB41qzDYVhWZ3GczMOeNQ==
Received: from mail-dy1-f198.google.com (mail-dy1-f198.google.com [74.125.82.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j7p9gmtqx-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-sound@vger.kernel.org>; Mon, 30 Nov 2026 05:15:22 +0000 (GMT)
Received: by mail-dy1-f198.google.com with SMTP id 5a478bee46e88-375bac6bd21so9802271eec.0
        for <linux-sound@vger.kernel.org>; Sun, 29 Nov 2026 21:15:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796015721; x=1796620521; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=wgNWcnsTNS7yp04NsKrVwuipzzkN8zlmoXEbsOOet0w=;
        b=edgDHN12yCPrDGNt4maPgW4VyDche2HTtN+3bc/FAOel/uwFoNBTA8AmRAkCx5UoNi
         p+U0CFr6oPoqSjCGiMRjmo+Fl8Shhe4pG++4FtVwfbqfCS0rodVhyIS6QR7Idh28uZjp
         9iCEy/slmW9xZhjPez6Uun4rM9QMn/fCPzSHvdaVfPnNoG87RhqY/FwuH/NaDgfJEHrh
         b447oQryxR8FEFb4cq4opRQVrQ3QJdMp5M4lLca58XIHMEbEwRS13h0xyRsZm941pZEp
         4ssIe+rv37X/y1PHfWvqb02eJItbkQ5reum2FIsMiXis20TaQ5YuhoyatEaeYzoxeiJs
         23GQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796015721; x=1796620521;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=wgNWcnsTNS7yp04NsKrVwuipzzkN8zlmoXEbsOOet0w=;
        b=w8AmPrWO06O40v6Xr+lAdPu2fH83/gYRAlOEoy9NBNjnaFqOirReGaxDQNkNBrU0kO
         sqhoUPLXLUU2Sg6WpyUhznHuAW/QtpoZtlDTlVR33siB2Nwt/jcY/DO47VPXsFcAIx2E
         OqTYjnkhbs7OzKonXNtYd14nP0oPb4K1efnz0JCjmwsi+u/fCJC33R+fmBqKumDG6jIW
         kEVgDVUyJxmSbI6IvRWHh+55c7vAS7UX4i8ajiaIfqbVQpq1IhqntMdDcmk7aGqU0L3B
         rwxjIVG9vXOO93/yD+RUlIxKSu6shUQDgGvK3Or0MBwLnGWsKRDxqd0bs4VZUevEZxwF
         fpCw==
X-Forwarded-Encrypted: i=1; AL+hErEA4vqu/eskpr1iGY2rovB6EP02eECK7uCtOnWI4skT3H9P7+d2wXyL1N2zz6dJO8M2FuwY0urlGIa1/A==@vger.kernel.org
X-Gm-Message-State: APuU4Z+CKrO+LcTzZkXGL+947POIrVji+bGFhy5xTu7B8/4B+tV070VO
	XTff/uxrbLALRY/KIT+Zd7LUp7TUsIiDpuKRSvc7jzSfpooxpKIy4tbLdiiGmSbuPuZZ1WrL3M9
	g6INXGC19wN1nobChLdgFkpi0vQYR4/EpJYq0UXJOEWnbGuZxO6opIQu2eM6FO00wtqUaw8Kj+E
	1rFxY=
X-Gm-Gg: AZFdTZeJBs+kE1VgWzvY5zX3zfxXkK/59zjCo7GyyhQxufgbF0CTp1YNCMJKmVpsrMb
	5Qw4tSroGhL1e6AY8mKW8tmUKOPvNSLbX0uWK/8Qfuq8Q3ZheH+R7uj1S8/vQAo0OwVkmM7Ee8x
	xSnuziURu9cJAJkL/u4jTc+8Pr/IORmRIU6BI8hc6ynGsJ89WNMwU+w7mJqSe5oV9U0CASj2kXz
	hJiwNTALDn4MrCWmthOtKVOiJ8/cd3NotATMojMwJYtuX0Zaevfi0r+uViHH1T70LdqyGyKs66j
	ElwfB3eCE24BepM8oxjJpMW8YfJorcpTGNdPKP1cPSahTzfUCFf6nr8VyOlOk7ELBGmxymJCkSA
	cemZOcX3KgeV6ksU9r6g6LDPtC42BNZ3JGJzfkjGc4xGbEWhVD/p5srajdUCpxjo1GHJHGPy82R
	y5wVVdhw8jfc4WawQ=
X-Received: by 2002:a05:7301:6782:b0:385:2ea8:aac7 with SMTP id 5a478bee46e88-3852ea8d7d4mr44139367eec.23.1796015721270;
        Sun, 29 Nov 2026 21:15:21 -0800 (PST)
X-Received: by 2002:a05:7301:6782:b0:385:2ea8:aac7 with SMTP id 5a478bee46e88-3852ea8d7d4mr44139338eec.23.1796015720738;
        Sun, 29 Nov 2026 21:15:20 -0800 (PST)
Received: from QCOM-aGQu4IUr3Y (i-global052.qualcomm.com. [199.106.103.52])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-386c7c62a91sm55740606eec.17.2026.11.29.21.15.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 21:15:20 -0800 (PST)
Date: Mon, 30 Nov 2026 13:15:14 +0800
From: Shawn Guo <shengchao.guo@oss.qualcomm.com>
To: Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>
Cc: Srinivas Kandagatla <srini@kernel.org>, Mark Brown <broonie@kernel.org>,
        Liam Girdwood <lgirdwood@gmail.com>, Jaroslav Kysela <perex@perex.cz>,
        Takashi Iwai <tiwai@suse.com>,
        Mohit Sharma <mohit.sharma@oss.qualcomm.com>,
        Ajay Kumar Nandam <ajay.nandam@oss.qualcomm.com>,
        Prasad Kumpatla <prasad.kumpatla@oss.qualcomm.com>,
        linux-sound@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org
Subject: Re: [PATCH 2/3] ASoC: qcom: q6dsp-lpass-clocks: Restore clocks after
 a DSP restart
Message-ID: <aw0GYlwkgaoTuDZZ@QCOM-aGQu4IUr3Y>
References: <20261115032027.414953-1-shengchao.guo@oss.qualcomm.com>
 <20261115032027.414953-3-shengchao.guo@oss.qualcomm.com>
 <c0a37fa2-902b-44c6-90bd-bbcce34a160b@oss.qualcomm.com>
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
In-Reply-To: <c0a37fa2-902b-44c6-90bd-bbcce34a160b@oss.qualcomm.com>
X-Authority-Analysis: v=2.4 cv=BuYIUoX5 c=1 sm=1 tr=0 ts=6b0d066a cx=c_pps
 a=wEP8DlPgTf/vqF+yE6f9lg==:117 a=b9+bayejhc3NMeqCNyeLQQ==:17
 a=kj9zAlcOel0A:10 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=wZiRYsU8z3Rz7fHH0Z0A:9 a=CjuIK1q_8ugA:10 a=bBxd6f-gb0O0v-kibOvt:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDAyMCBTYWx0ZWRfX4H41OTcWQ7C9
 63qSNGyVLD5sV2Amp9szevHBfVFnH0XDD3qqP4VJIyJRXqobUJ2vOyQF84r/wb8uH0Aq91NtDp6
 uRP11SvuPSWmuQ/J0fcmU3G/N+6Pycs=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDAyMCBTYWx0ZWRfX8XTPHB7DgAKW
 ZVmJY7sw2IY1jM/QVVUF89uuv7m5vVdIfM+UCa2Lyz7LJvl5r7e356KGDyyibWpUyo3iBYUx4Hq
 6p4GcJHQAnkOH/kRbSEcwxm8KSDwnmHTx4KO+nduFZlSNoXgcbDZj1tHtiBGQ0jr9rhj9zm4mo8
 Nfefp3RGRxW7U+KsftIupXMNfz4Ss+Mdn2Sr9Zk3rM0VvKtVEDnccAn19mq3vdoFSwxX8Q0xMVV
 7+7Om7++h1Q1Gm1DlAcjKw2bIlcvc6Cg5xTb+iiVFBgjfolPtF5b4vEIO+Uc9bF3eB4avdaRaKI
 iSae8AVfCw9oQQTDeR7EI27Or6FL+iCDW1aA5E9X1P1sikzhTyVOoV52zL5DPJb7dlH+7g5dg0V
 /BVcULIUsJ+qQdn3U8PF8XLkk3OTYrJkhISdRAOBvY4mqx/Tj7iuqZouI7avBO9y2WMB/A44LbL
 0qQIW4llpG0Co2FOpjw==
X-Proofpoint-ORIG-GUID: 8XpsA60LEp5jghtv50qzduFh-7nWvamS
X-Proofpoint-GUID: 8XpsA60LEp5jghtv50qzduFh-7nWvamS
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_01,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 malwarescore=0 lowpriorityscore=0 clxscore=1015 phishscore=0
 priorityscore=1501 suspectscore=0 adultscore=0 bulkscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611300020

On Sun, Nov 15, 2026 at 09:56:16AM +0000, Srinivas Kandagatla wrote:
> On 11/15/26 3:20 AM, Shawn Guo wrote:
> > The DSP forgets all clock requests and votes when it stops. A consumer
> > that still holds a clock prepared across a DSP restart then holds a
> > clock that the DSP no longer provides, and its later unprepare releases
> > a request the DSP never saw.
> > 
> > Track which clocks are prepared, and add q6dsp_clock_dsp_down() and
> > q6dsp_clock_dsp_up() for the DSP service driver to call when the DSP
> > goes away and comes back. dsp_down() marks the prepared clocks as lost.
> > dsp_up() requests them again at their current rate, or votes for them
> > again. Unpreparing a lost clock skips the release, since the DSP holds
> > nothing for it.
> > 
> > Fold the prepare/unprepare ops of rate and vote clocks into one pair,
> > so both kinds share the request/release helpers used by the restore
> > path. A mutex serializes prepare/unprepare against dsp_down/up.
> > 
> > This patch does not change behaviour on its own: no driver calls the
> > new functions yet.
> 
> Looks like you are hitting the devlink issue that decides to create
> provider link between remoteproc to clk consumer instead of prm clk
> controller to clk consumer.

Right, I see the same on here: pcm1681 has an active device link to
4c00000.remoteproc and none to the q6prm clock controller. The
controller's node has no device when the remoteproc binds, so
fw_devlink_pickup_dangling_consumers() moves its consumers up to the
remoteproc.

But fixing the supplier alone doesn't help. I hacked in the link
fw_devlink should have made (clock controller -> pcm1681, fw_devlink
flags). On ADSP stop the driver core unbinds pcm1681 as expected, but
nothing probes it again after the ADSP comes back: fw_devlink has
already consumed the fwnode link, so no new link is made to the new
controller device, and nothing re-probes a consumer whose supplier was
deleted and added again. The card never comes back, which is worse
than today. Only with the link re-added and pcm1681 attached by hand
does the card return.

So a devlink fix would need to re-create links and re-probe consumers
on every DSP restart, and would still tear down every codec that uses
a DSP clock. Keeping the controller across the restart and restoring
the clocks the DSP forgot is the smaller change, so v2 keeps that
approach. I'll add the devlink analysis to the commit message of
patch 3.

Shawn

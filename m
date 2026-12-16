Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797423183;
	b=FaU0tNKgx8+2f/Kb6Igg7gaQ8DPh8fwuyXf8ivNeRghbJmnTSwGxUj/+DLZ8m0l2kOo+
	 XUkRaL4PVP4EPJFdHaHYiwfke9YwVPPn5tOeYFi1CXKiCUwRuk8K+2j/yCCojJZ/1GW7W
	 TcT1U8Pyi+23W7vQIuZMG4tA7TUDKJ+Xn5I+7tlgi7DO2ujuCz4LknG7xQDMDncG1oJC/
	 9S/nCw2L4qTMBIg+tyJY6X5j2IHyEmQ2kvZSy73Kw57ctAa2kLTSVQ8L+uQPoebyu4BQ4
	 M351Us6i5+IouvCsEj/rKapp2Rhf4sbIFmZukGJcoL16rEhz17r82kJ79k1FJsx1EPg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797423183;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type:X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=JA8PUS+qeXHMTVBAWclHmq/1MA99875cPPc559WORYs=;
	b=4TWQ7XOph5UXQX1LOnvhQP6Pz+cMi6NRVCEG97XTR892driAFry/lwkRwQODe2oor1Oi
	 KqWjlOevvFSCRyhGj4Unk45nh/Kb6ke3Zbk7TSfBT9Rzp6FdAy1exmdD2TAqhcQYibHPQ
	 25KSMWaeYobLww0zzYnsdah9LVFqo5+Y6FzN5r27s1MUWfWm28KqJg1Cqt5ToVX8dhnjz
	 7EYlRgwAXSVAhZNNVyOCzzO5nSD5lcv0HXePwxJHuWjVVaQ9ilCrBT/EE+TieOBML+Cql
	 2rB++grpb4/HDAUapVxAiY+EEDOYqm7g1916TnlR7DAgn2nl3WW+eWznYK3z3zEbAtg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="G8i/0XOL";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Rp70vYyq;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A95A5606A32D
	for <linux-sound@vger.kernel.org>; Wed, 16 Dec 2026 12:13:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A95A5606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=G8i/0XOL;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Rp70vYyq
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BGBb2kE1449661
	for <linux-sound@vger.kernel.org>; Wed, 16 Dec 2026 12:13:00 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=JA8PUS+qeXHMTVBAWclHmq/1
	MA99875cPPc559WORYs=; b=G8i/0XOLRM07yiRszVCoI7VIzZPWwiDilno/qXnr
	aSHX0PVLsArJ88f6tYMxc5urjVhQkBTJ12wIfaODENtx1NSFycge9AvenD8J9Guv
	BTgXPqe9OM/PaKJjOIbw4Uduo7Ld8Drts5WweQ/YxSaSTF1/vz07UHMKMlfhbbgE
	38km6v9KTyCs0BZAhJNZ4uk8rTrIF+uFwdtrWqu1nrUgDd27I4Hr1pwKK+4hlcmz
	2jsXegJtYLFdVxBUpUhWPt2R7YzKQ4fT0tbDKPqt/VKps49JHEOyFyIwYsS/cwGb
	/XhW+tBkWJn+LxrfojUM6pJLLnbkuM5ztHf5nBAMda88fA==
Received: from mail-pl1-f198.google.com (mail-pl1-f198.google.com [209.85.214.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkse7099h-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-sound@vger.kernel.org>; Wed, 16 Dec 2026 12:13:00 +0000 (GMT)
Received: by mail-pl1-f198.google.com with SMTP id d9443c01a7336-2f0651873abso24233705ad.2
        for <linux-sound@vger.kernel.org>; Wed, 16 Dec 2026 04:13:00 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797423180; cv=none;
        d=google.com; s=arc-20260327;
        b=ibz9yYKEefYgA4wBGfyMm3F2SXjOWWkX/ta0L/S67j09Jlt6ZrOyUu1dFZfA4sQOwA
         FfH4E3NEnpo1oB/UpPO95Ps2A+hRQuCwC6XORiu2Ed9trrz/auX3Z1bQG+VK3y/a0EVJ
         20ebDNMWePDYCw1IDUHwcIt2oGRKGTeeHv4m47UXMcCFFQgqJoMlDlEtA+neY6NqcfbE
         EWI9T6I3i6a0X6XJV3Aa8O7U+CoO2JG+S9ScJCxjwN2YDhINuMb8FuO11I0lN47jtJYn
         ER/a5coqXbVTfwbFN2tPvT0RRbk062JdMU4rXqTewNODemS8fLjqCE+1g5U2rv0U8lx1
         4i1Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=JA8PUS+qeXHMTVBAWclHmq/1MA99875cPPc559WORYs=;
        fh=c6SaOf+JmqkTKsl+mNAkhs0uPcv3X3BBaDX3kd9/nho=;
        b=azNwrMUHL4Sbtsl5C3g1uBvf6rsSe9EnprRJReC2GQav/zV+g3TonCpb4dbWo4Dqx/
         2W1EofjDKbO6E+7k30t+1tkEgMvkJxUJoBQcu+x366fpC32310r6tjzFowJXtiCN0cDK
         yFIvLtmzqWpjqGkIo4iRktar0xizA8sGw1jbRr1B5Iye839hoSbHWh9PAvPLS9csWio2
         SGQaChZMCyj2Mn3Zsh6o+TKB/IISZz/pjCg5tnKQT6qr5upyRuRz2Lyf7+X10NLWzN/d
         rwgpaz3Nt6KSv0Tuze49hT9/0fw/zgG8EkTMdC5eGNQZ6mbqIM5/vB9q8cAu+ynI955R
         8oPw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797423180; x=1798027980; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=JA8PUS+qeXHMTVBAWclHmq/1MA99875cPPc559WORYs=;
        b=Rp70vYyqHCGvyZDsDLajq6nC2H/LRf7Nt4pxzZI+9I36zzUlVXXy23Ko/IORFJfNPZ
         vX8POmuESs4jLi5xYOCM1kiTWwvZzcfhxu8S+A+YUxWjXJIp9Sfx74R2LraXjsiP/DHO
         8mUohy4lAW/KNOXV2jVxJk15Gc5q5+JGTMLY2agUJVk2lrqjgGY08vTb8rRjwI5e5HoN
         QN9coqFvutGZo1ftVZ83rlvTJROuCLV2sQchGy4bQERrPcv6yhsGZBGmNphkm9HN6f6e
         eoT42cxd9n4wy4GHYzBQL1pmSKt6eO5gBVvtBc1suKnvl40FI2gwrNtKziVeF72YJxUQ
         ROqg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797423180; x=1798027980;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=JA8PUS+qeXHMTVBAWclHmq/1MA99875cPPc559WORYs=;
        b=1VYk3RimWDAPbx5dswNrbXPYO/9VWK17vY+BYA3/aXgxmZUr02H/lAWh2WqqznAo4v
         BJ/0pyo2n03uhY2q/qzAEbIj+TD56Wz+LvpQsjFkVdGzuEyPKyFRgTfaTAfaW9n7kP17
         Bnzghr9s2jGM8IiI9CUX+15kSP4Ngxia8uytj+ju3bSrsqx0g/gUXncoBzFD05pcOWrz
         zMpH3QwfGcnYDkOQnT98zZbU0FO0YX3d3NhlnRvvP6kvcVZT/vTZ+qQfpmaiLJgKQlqV
         bTJwLLSid95wF6HxGAzPZWmnVSdan8aC8uS0U+mjdgCLDNdCmWs28CE12fzOv1sbEt5D
         D9fw==
X-Forwarded-Encrypted: i=1; AL+hErHDVQCoVkljATGBJtnY4wzl7aXYeXC8EdptR6KuASeeoqWibQUoPQeyrSeXWNwk/gDwBBJNnamqRpDeHw==@vger.kernel.org
X-Gm-Message-State: AB4q+uGJ8sqPMmJIAj4+8Tf79yIDjL4w7ZN7XN6KLkNC/qAJ58ew2x4M
	mgyII5KPQ2eBSW02izYzCV/12lKjyPD8KOeXbIOR1YDS/njmoFOpHS9LQxwh1uvti+zP8tOkaRE
	dW9fwVWPYnzeM93gBuHDKxm5XjtzXCu+zwrwwA8k0AynjDtKXGhTErNm1JJ+hwEBygZYfICwcZJ
	ch14XE1WzItZoXUN4YBLu1ovR/sUkPIcWWtxhUanNz
X-Gm-Gg: AZFdTZfYSxXoEJk0FJZ1PCRjXKx5TOl6zqznpRSLE2NAiAuBFzeZftC5c00on8LiG5r
	FckSq6e1dSPOeUK+LaM/7CIEk7XwtG9GmEG7/5E7GxuXoL6lJwv1KHaslFdVeDemJ8fhPbo8TxB
	DmwecoqCWvNu5bUleezt3pT6mIC5b5yNfCrH5rpGZbpRAX36zzDLNd6OJ2ztkvBjQHPv8jLCOxB
	n/oGyR+Qg==
X-Received: by 2002:a17:902:dad0:b0:2f1:8c0b:891e with SMTP id d9443c01a7336-2f51f26ab66mr19928045ad.15.1797423179555;
        Wed, 16 Dec 2026 04:12:59 -0800 (PST)
X-Received: by 2002:a17:902:dad0:b0:2f1:8c0b:891e with SMTP id
 d9443c01a7336-2f51f26ab66mr19927805ad.15.1797423179015; Wed, 16 Dec 2026
 04:12:59 -0800 (PST)
X-Mailing-List: linux-sound@vger.kernel.org
List-Id: <linux-sound.vger.kernel.org>
List-Post: <mailto:linux-sound@vger.kernel.org>
List-Help: <mailto:linux-sound+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sound+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sound+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sound+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261216-swr-qcom-clock-stop-v1-0-7ce09519540e@oss.qualcomm.com>
 <20261216-swr-qcom-clock-stop-v1-2-7ce09519540e@oss.qualcomm.com> <006c13f9-036d-4e9a-a22c-a57e39462658@oss.qualcomm.com>
In-Reply-To: <006c13f9-036d-4e9a-a22c-a57e39462658@oss.qualcomm.com>
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Wed, 16 Dec 2026 14:12:46 +0200
X-Gm-Features: Aa3M54p20lsg-GqjIYe8FGqCmUbCS9sCk9_sliQzAFg6mHh8Up1iDHpiOnvoKVU
Message-ID: <CAO9ioeVZufjD+PYHMsDqybs4pUQWJL1-MRqTt4bm9TfHzxmBVA@mail.gmail.com>
Subject: Re: [PATCH 2/2] soundwire: qcom: decide on clock stop when suspending
To: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Cc: Srinivas Kandagatla <srini@kernel.org>, Vinod Koul <vkoul@kernel.org>,
        Bard Liao <yung-chuan.liao@linux.intel.com>,
        Pierre-Louis Bossart <pierre-louis.bossart@linux.dev>,
        linux-sound@vger.kernel.org, linux-arm-msm@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA0OCBTYWx0ZWRfX3fX61a/xZfoB
 g6jb+Z9+vr2C3Eg+wWq5IlCcn+oTE/Lv5xW+56QDPnehYojDCRHtBzsWStpUFzLLqpEtP3VHKF+
 25msm+AZm3hXbeA5eX+inPjAG3kPA50=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA0OCBTYWx0ZWRfX5UvAkXU1Lm7k
 jlnIkOdx7fDzGcsgel5ArIANve6y0SBUKqnzNlyjI7qnhGemIaZihXZXAdjtlrf9IATttLVVVF2
 cqLe55wROb0HopCkSOg+JKjnUBvdcAd4Wt2xq9V9rgjH0s6lh7yM2kf6JmPDKwAtPQCnyFR+dZu
 eWAJTCU1KQHc2BtjhibXAojwPONM/63XVzCp+8LrvqMfFkjQAhTFlapazwP3+NoiT5Zg+6XxrVH
 nHdMTqtfe+IW0GMGjHPbmXBtJ8jhOsNDj5TAudpH2oLzQ4H/0hYmUswNnvQn+23C7AAvIBAldDg
 52wjhwVWVrgM364ihLLXbnFHbWOirID9gbSuz7pnBXxfsBjHp53YQzrevNemwgP3L/oju4cfLsA
 H+svN89fgoJZR3lmPZgtg8YFkQ31lWHUtwOXgKsJymIPHWxvlixmhRJSvsHGOl3s1b0yGG+WeMx
 Du97y1kdUFsfZIM0+wQ==
X-Authority-Analysis: v=2.4 cv=aognmiZV c=1 sm=1 tr=0 ts=6b22804c cx=c_pps
 a=MTSHoo12Qbhz2p7MsH1ifg==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=rJkE3RaqiGZ5pbrm-msn:22 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8
 a=r9WD1cbeCo_fMcuYT0gA:9 a=QEXdDO2ut3YA:10 a=GvdueXVYPmCkWapjIL-Q:22
X-Proofpoint-ORIG-GUID: PyRl2wuk5kFCcpQxhM5UBeq9X034L-Zc
X-Proofpoint-GUID: PyRl2wuk5kFCcpQxhM5UBeq9X034L-Zc
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 lowpriorityscore=0 phishscore=0 adultscore=0 priorityscore=1501
 clxscore=1015 impostorscore=0 malwarescore=0 bulkscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160048

On Wed, 16 Dec 2026 at 14:07, Konrad Dybcio
<konrad.dybcio@oss.qualcomm.com> wrote:
>
> On 12/16/26 12:56 PM, Dmitry Baryshkov wrote:
> > On RB3 the WCD934x SoundWire link at times stays down after a runtime
> > resume, and the WSA881x amplifiers on it never attach again:
> >
> >   qcom-soundwire wcd934x-soundwire.4.auto: swrm_wait_for_frame_gen_enabled: link status not disconnected
> >   qcom-soundwire wcd934x-soundwire.4.auto: link failed to connect
> >
> > The WSA881x doesn't support clock stop, so the controller has to be reset
> > and initialised again on resume. qcom_swrm_enumerate() works this out
> > from the last device it enumerates: it clears clock_stop_not_supported
> > and sets it again only if that device declares clk_stop_mode1. A device
> > whose driver hasn't set its properties yet, or one that isn't on the bus
> > at all, leaves it cleared, and the controller then stops the clock on
> > suspend and resumes without the reset.
> >
> > Decide on suspend instead, from all the devices of the bus, so that one
> > that doesn't support clock stop always gets the reset.
> >
> > Fixes: 4830bfa2c812 ("soundwire: qcom: set clk stop need reset flag at runtime")
> > Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
> > ---
>
> Same as
>
> https://lore.kernel.org/linux-arm-msm/20261213-qcom-swr-system-sleep-v4-1-1f94cd0d842d@oss.qualcomm.com/

Seems so.

>
> ?
>
> Konrad



-- 
With best wishes
Dmitry

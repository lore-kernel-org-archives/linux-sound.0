Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796205264;
	b=bSVlxLUHm4AQxGRO/crE6gH6HmmRM/YBAWed2isq1oPQh+z22DRmZK4khkmm8KGIcx0s
	 VOo/YJGDyoGEoNEAGxewW8GMKHUn/kOQ/cHUtQuJGHnESCH0reaFBeJjVzc9qrC6fR1tP
	 y4yJjS/k9sVV3Csl4/39H/cYYNVVoK0RGsc0jH1yPBDTwa5FhHnKSjXnhfu5m+T1c7jFM
	 cIZOYmPUYgMkdGncdf/r45KLUWYTF9ywKKRHNz/ozcASXdyBdAo4y8p67jXGiBqflrpJ4
	 UeUZOgcq9rsxI+pRWl3BkqFzk98iOPf1DgjLfhmnE0Fb1eRiTOkW7SvxbqCwlWFmSRA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796205264;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=bk27O1Hm346as56dv9k5do0ULEMhdIXYKjE/P2Uu/8w=;
	b=2DVwHb+1QuesKK49Ax2+oPE1V9jbderBx1DBFZ/QYk10WHC2rN9CTRXyLlZF6oP2uZXz
	 Ix8VbSp/OmjGNoqZuQa10X5GaBs+NGs5XcLTI5c6V4rucy39Y8rCemZxHLqXG1xpeNy0y
	 tisxUXEL+eBjzsrtef50TC5mMmXPReXAopUp7Fg1/utA5y6LDCtGwRcVvMbJ8C/q74pjA
	 AbF31dtgqQ0AeGR9ILgzr+yxtyVdffbDycLemEHODkRt37q5CJMVZUpcqpdgD5uoOmqJd
	 Cnwy3g63qPniHz9m97sw3XcLmsU+ApuwiDDkgaA/K9RnA2xcz+Fs63M7aLo/XbCgqHQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=U7i5jGZ3;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="Bil/pJZm";
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AE6EC606A323
	for <linux-sound@vger.kernel.org>; Wed,  2 Dec 2026 09:54:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AE6EC606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=U7i5jGZ3;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Bil/pJZm
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B26qFaW1566948
	for <linux-sound@vger.kernel.org>; Wed, 2 Dec 2026 09:54:21 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	bk27O1Hm346as56dv9k5do0ULEMhdIXYKjE/P2Uu/8w=; b=U7i5jGZ3x8QawSPa
	f3mLJbBIS6qhN7NikDokTZtykGGCkBG9mOH3RZOMCQj3cFvqcFUZ/wBWAX347xp0
	lmQqRSEFbw8UfgvPqw6F1M+nO+WguakwmTUzH4P/PQW6U2MuV7fkMS//ZAA82rlI
	pevL/SLTtQoDXpqsE5Q3de+0A/cC7lq4CTmn7OGsCAT2fPqj8pw47vCGzheWsXCk
	jIdmtWL0DfgCkwGMhaOkTGgEGHIumOBN+G0PE3s6eVVmkVs2zOuQY6/TVgOom2wy
	s6fLpgdqS568KwFJu9IcdsIhI3s98kl1U7al/pXZxFvSC9nlFdZMreSr/933UBmg
	vp6Ldw==
Received: from mail-pj1-f69.google.com (mail-pj1-f69.google.com [209.85.216.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4ja4m8avwb-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-sound@vger.kernel.org>; Wed, 02 Dec 2026 09:54:21 +0000 (GMT)
Received: by mail-pj1-f69.google.com with SMTP id 98e67ed59e1d1-3b456fee3b2so10266747a91.1
        for <linux-sound@vger.kernel.org>; Wed, 02 Dec 2026 01:54:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796205260; x=1796810060; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=bk27O1Hm346as56dv9k5do0ULEMhdIXYKjE/P2Uu/8w=;
        b=Bil/pJZmYHNWZ7DQWUcvfwpUE1SOXat/poklsjaRKPJPM+ewbr7AbLRqEBj2ZyvxbW
         xn9eZUtj6cu2mBv8/3Xr/8CYxqJMuvgEmqq7uByMCUrgPkCKfD/XA8l1whObcRE44WrP
         NsHz7UVr8pB7xR3wCzuo5/l7IhWQpDJpwlGyiNwE8GVYl4eUs7jo3z3jEDkYpP4jGxq4
         LBIDMx0JfpZW4puWs7GzOS7kANDlFE1Y22cN6crJcvfLn43wR4+CpH5z5KcdXB7kyC+x
         d3VWmUSwxY3xV5eTOlIvDxkonIhAh1JReOXHpQe8wcptr72P+JOT6Wtmpf0HKG1NVcgF
         hoKg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796205260; x=1796810060;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=bk27O1Hm346as56dv9k5do0ULEMhdIXYKjE/P2Uu/8w=;
        b=Ba3Zf/lVXohJFYYi4exFAm8GMSzLHt6/XtsrSn+AVOsoCgxX0nYqF0qQMIqIAoKpjC
         KyFL16L88ogVNrpYKd1eHCDnsPlz/s3Js0YRVsOw4NZPGt2vVLMHTED9fCGNe4r7kAvh
         n+36n5fnSVwCUWCCGluw7S4PlDNceO707GL18F0IxyJE7swrmne9qivI1iPE2+SdvVsx
         T2aglj9iR05JvhTxiw6NhvjeqPpNgk4W/7CLo2ghKf24j0NUm/VBJliMzzD12tjBcfps
         QMikmua9NjmIZSMkfsfNs3YGocEbKSLBWW4ZUD8LaB67KHZP8wKJsuAw2S+/lJcR7n5S
         umWQ==
X-Gm-Message-State: APuU4Z/rufKYsc6eaQ2fJNq18Si+xOWYUiv2MXF8ahaATmOA7zkxvbIk
	+ybwYPBAbZVkgr1UcGOIyK8Oi4BdBaNhhVKN/xNj9+56GmjhmbGfVLVRpKN9znfh1bRyI/mRs49
	e7cVN+pXnuRYkqw4la7JWNsk4UPQSo44bL+mEc8fg8g+DiwyvWhd28qqfHd5qMwNonHkfiikXRw
	==
X-Gm-Gg: AZFdTZdrQMYUk4dDpCYsnQb6MpOGYACbujB3txlT+0uKNt6Kt64QsbxT9E7HK6qTErJ
	XcIM2jZYmH31fW+r+N9yIzn+9Kr4pesRUtMFH9MnUb4Vq+jww8UmDzIqGSwKRNeyB7Enwv/dOKp
	OajD1dBb0kACcZWiQxw1brxQr0Qay56L9ZRiOFuiyWKMZ8ZjqTsKfezvbqlRHSzE1it6AE2og/f
	U/CufRSuhQCTiX8BG7I37LZQ1GaSriOFYv8AX12qKLLS/6yRFd9dJejRp9bXIDMuvaYYhxFv9p2
	z23pNGH0w/zIVQvjZMMrYKBvlDrG7w31GYag0zV1GQ6cbHxqOD/V1MMyux5eIZRmyDM7Qkfq9YG
	44rBRCTPnS38+9K2bf70YkdE3q09tHyjoP8anL7eEUCETJgb8yHEco1mWgDGvnI3SnTXfsCqG5y
	ji
X-Received: by 2002:a17:90b:5407:b0:3a4:ba6e:65c9 with SMTP id 98e67ed59e1d1-3b41cb3e5e0mr33237116a91.59.1796205260259;
        Wed, 02 Dec 2026 01:54:20 -0800 (PST)
X-Received: by 2002:a17:90b:5407:b0:3a4:ba6e:65c9 with SMTP id 98e67ed59e1d1-3b41cb3e5e0mr33237096a91.59.1796205259694;
        Wed, 02 Dec 2026 01:54:19 -0800 (PST)
Received: from [10.218.21.218] ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b44b6fc28asm30978799a91.1.2026.12.02.01.54.18
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 02 Dec 2026 01:54:19 -0800 (PST)
Message-ID: <da034018-57f7-439d-ba5a-9ee352a7a962@oss.qualcomm.com>
Date: Wed, 2 Dec 2026 15:24:16 +0530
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
Subject: Re: [PATCH] soundwire: qcom: re-arm the controller interrupt after
 gating the clock
To: sashiko-reviews@lists.linux.dev
Cc: linux-sound@vger.kernel.org
References: <20261128-sdw-qcom-irq-v1-1-d053ac530faa@oss.qualcomm.com>
 <sashiko-outbox-238531@kernel.org>
Content-Language: en-US
From: Gopi Chandra Sekhar Reddy Kanala <gopi.kanala@oss.qualcomm.com>
In-Reply-To: <sashiko-outbox-238531@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDAzOSBTYWx0ZWRfX5E8ZgtMbhPfP
 EdLFevg8HYKnxhQCdAtSCXjZPy0kVt0V1spU7ciPg4cXwh8oZN0oteHL4JtJciBFa0tdAk+LalJ
 J0oDlo8B6CLMWIt015x2ejzfEj1QfKo=
X-Authority-Analysis: v=2.4 cv=P6CvFSAu c=1 sm=1 tr=0 ts=6b0feacd cx=c_pps
 a=vVfyC5vLCtgYJKYeQD43oA==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=HexjhIYQqAW9S7oNM-sA:9 a=QEXdDO2ut3YA:10
 a=rl5im9kqc5Lf4LNbBjHf:22
X-Proofpoint-ORIG-GUID: D3dQFIhYPG09rFmVYRTsHiFzwGu6Ngsv
X-Proofpoint-GUID: D3dQFIhYPG09rFmVYRTsHiFzwGu6Ngsv
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDAzOSBTYWx0ZWRfX9MPJ9SwNGxlZ
 TFwWlDXUO6gk2kjvQvYSNrH9x8CcqruJ6mHSO2s9c5PXCcp0PV1tQ1ZnO5TVtXQf+lqqRDSOim5
 8bX83A2GZCwKTMsZTGwO0eOIYsHG0KzoLHO/O7YFbfFLz9tqzgrW3IBkFOsJTNmqXi4sHwYvHIv
 RP1EfZfCHBM3KeIReoyRVhg/PZQ6XbVjXUdr95R58hTX1AQx+mHJMTTDy45qHiG1hNPKcaXwX+p
 VixS3ihOYhMgILVlQxa057LPxOJ1QMM2ClUKzFjh/R/aAiSeqxHvoepXSxIzK8fnkXFUUIvkxO2
 Q9NzYDh2uRics2UJuEcKsZKQuj7jMSM0rYKn88CpGoJBGRCYXK4w08uZbStu2GkuQwCwrBaWBCe
 zNDuLqSfazOPhPzFfB9keQlksF8a0hC+t2n7VAvAPIU574Nhj69xw2Dp6luGKgdW4F1/d3PsDJI
 vx6nY1nwmPTW47bzbyQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_02,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 lowpriorityscore=0 adultscore=0 clxscore=1015
 priorityscore=1501 bulkscore=0 malwarescore=0 spamscore=0 phishscore=0
 impostorscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612020039



On 28-11-2026 13:39, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [High] soundwire: qcom: pending CLK_STOP_FINISHED_V2 replay in
>    swrm_runtime_suspend()
> --
> 
> commit 650a30f5b562334bca4f136e5ca1ea065589e930
> Author: Gopi Chandra Sekhar Reddy Kanala <gopi.kanala@oss.qualcomm.com>
> 
> soundwire: qcom: re-arm the controller interrupt after gating the clock
> 
> This commit re-enables the SoundWire controller IRQ at the end of
> swrm_runtime_suspend() after gating hclk and removes the corresponding
> enable_irq() from swrm_runtime_resume() so that peripheral alerts can
> wake the controller while the clock is stopped.
> 
>> diff --git a/drivers/soundwire/qcom.c b/drivers/soundwire/qcom.c
>> index a4cb62897192e..05ef7bb2c5f7f 100644
>> --- a/drivers/soundwire/qcom.c
>> +++ b/drivers/soundwire/qcom.c
> [ ... ]
>> @@ -1893,6 +1892,8 @@ static int __maybe_unused swrm_runtime_suspend(struct device *dev)
>>   
>>   	usleep_range(300, 305);
>>   
>> +	enable_irq(ctrl->irq);
>> +
>>   	if (ctrl->wake_irq > 0) {
>>   		if (irqd_irq_disabled(irq_get_irq_data(ctrl->wake_irq)))
>>   			enable_irq(ctrl->wake_irq);
> 
> [Severity: High]
> Can calling enable_irq(ctrl->irq) here replay a pending
> SWRM_INTERRUPT_STATUS_CLK_STOP_FINISHED_V2 interrupt and pulse ctrl->hclk
> while the bus is in Clock Stop Mode 0?
> 
> swrm_runtime_suspend() only masks SWRM_INTERRUPT_STATUS_MASTER_CLASH_DET
> in SWRM_REG_INTERRUPT_CPU_EN, leaving
> SWRM_INTERRUPT_STATUS_CLK_STOP_FINISHED_V2 enabled, and ctrl->irq is
> requested with IRQF_TRIGGER_RISING.  When sdw_bus_clk_stop() broadcasts
> ClockStopNow, SWRM_INTERRUPT_STATUS_SPECIAL_CMD_ID_FINISHED wakes
> qcom_swrm_irq_handler() and completes ctrl->broadcast, while
> CLK_STOP_FINISHED_V2 can assert at the frame boundary after
> disable_irq(ctrl->irq) and before clk_disable_unprepare(ctrl->hclk)
> finishes gating the clock:
> 
> CPU0                              CPU1
> swrm_runtime_suspend()            qcom_swrm_irq_handler()
>    sdw_bus_clk_stop()
>                                      complete(&ctrl->broadcast)
>                                      ...
>    disable_irq(ctrl->irq)
>                                    <hardirq: CLK_STOP_FINISHED_V2>
>                                      handle_fasteoi_irq()
>                                        /* sets IRQS_PENDING, masks line */
>    clk_disable_unprepare(ctrl->hclk)
>    usleep_range(300, 305)
>    enable_irq(ctrl->irq)
>      check_irq_resend()
>                                    qcom_swrm_irq_handler()
>                                      clk_prepare_enable(ctrl->hclk)
>                                      /* CLK_STOP_FINISHED_V2 is a no-op */
>                                      clk_disable_unprepare(ctrl->hclk)
>                                        <-- pulses bus clock while stopped
> 
> Because SWRM_INTERRUPT_STATUS_CLK_STOP_FINISHED_V2 is a no-op in
> qcom_swrm_irq_handler() and does not resume the controller, the replayed
> handler toggles ctrl->hclk on and off without a clock-stop exit or entry
> sequence.  On platforms such as x1e80100 and glymur where hclk is the
> SoundWire bus clock itself, pulsing the clock while peripherals are in
> clock stop corrupts peripheral state and causes subsequent clock-stop
> exit failures (bus clash, parity errors, AUTO_ENUM_FAILED).
> 
> Masking SWRM_INTERRUPT_STATUS_CLK_STOP_FINISHED_V2 alongside
> SWRM_INTERRUPT_STATUS_MASTER_CLASH_DET in SWRM_REG_INTERRUPT_CPU_EN
> before issuing sdw_bus_clk_stop() (or leaving only SLAVE_PEND_IRQ
> enabled during clock stop) would prevent CLK_STOP_FINISHED_V2 from being
> latched while ctrl->irq is disabled.
> 

Thanks for the review. The resend path itself is valid, but it still 
requires an interrupt to remain pending across the disable_irq() / 
enable_irq() window.

I don't see CLK_STOP_FINISHED_V2 as that interrupt. Nothing in the 
driver requests a controller clock stop. The only clock-control writes 
are SWRM_MCP_BUS_CLK_START and SWRM_V2_0_CLK_CTRL_CLK_START, and every 
call site writes them to start the clock, so I don't see where a 
CLK_STOP_FINISHED_V2 completion would be generated.

The one interrupt the clock-stop flow does raise, 
SPECIAL_CMD_ID_FINISHED, is already serviced and cleared before 
disable_irq() is reached, since sdw_bus_clk_stop() waits for that 
completion before continuing.

This also matches what I observed in testing and debug logs. Across six 
clock-stop transitions on three controllers, I only saw 
SPECIAL_CMD_ID_FINISHED immediately before clock gating and did not 
observe any CLK_STOP_FINISHED_V2 occurrences. Based on that, I don't see 
a pending interrupt source that would trigger the replay sequence described.


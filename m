Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796980084;
	b=N+K88NZe164l/PosfF2WwtDrZ9QgnShiiZxw1TXLZp/AFyi93asmu5fqM5BHHq7SUh9v
	 u3CRNRjRcGpH6rDnftAodKLLr8ntznY+L/epnh15iNXTPeDGby2fdV8bChn98oeEQmesg
	 a/VLtkl/vMI3xMYtZCvlB24+tyAJN+nvFVzE62sZkKm8CoaKgPKtnKLrqbrxHVv3Mjuoo
	 GBujSud1yzfLW83eEIhBni5jX6xIktG5J+vMrk5v7kdC3jCE3bubDPzlULRj++OY14J2T
	 v6vRk9Ykl3eSxCdqk1K17YvpratcCW+e0KWk6IHzmj4ENpmJbHKKQ9zxJVqRCwP91/w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796980084;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=ZrhSV2c0P1YREQA127hzV0+aivAqUbSnt2rrKKGCpFU=;
	b=0A651AkttrcT7y8SQ6W+eTv2LzB1sXSZ+m9F/HDa/OAEJOJBFEJwK7ruyHLs+oSLqpEI
	 fbhzaFABOb3POTAccCLzN7Yg6yid+tfYVHnZp2JWJPim0az8ePY1LkEQbrR+tF7E5yN76
	 lSy4kF+ojfexUNrBgPZ1ymSTdg7bB6lnam3nQMlFBmBtAGjc7780qKrTLNX757P8jIbnW
	 /0bpo1OAT0ZmDrr37WjobsqjXpYEmjxZ4GYOYuroPPYf6NcqCRrIy80wlTKEWmHpMItGA
	 fHJrnwOBOniIukRQRpsRlIApwtXgt1gG/g3FqXRibuBwQeKwngLe99gNHf9dWkEU5QA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=OTnNFxPI;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="YDS2J7/X";
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B3775606A31D
	for <linux-sound@vger.kernel.org>; Fri, 11 Dec 2026 09:08:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B3775606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=OTnNFxPI;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=YDS2J7/X
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BB8pZGj2019782
	for <linux-sound@vger.kernel.org>; Fri, 11 Dec 2026 09:08:03 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	ZrhSV2c0P1YREQA127hzV0+aivAqUbSnt2rrKKGCpFU=; b=OTnNFxPISvIekPwR
	Wf4lJUzw1o7togucYUHwL6jvoC3L8HtaUq6thnW2sfhbBiLOEPJtGL+PRkKrLjrC
	W9cCj1Qb9WwZPOqh+aKoa1EDV0+0aDT2BtehBdhQgt3j+KxYPvdfpIRg+uNO5hM5
	zeHDo6qFrgksKu22YvFYenWKZWzbAHmA4rWfkChcdjamRtf6I+D1TqcZfrspC7tu
	AOl9wnHF6a8Eea6flk1pnU/T8m5tLuNp1yszJDvevFIs/9vW6TEPmnnRfo05z2mY
	aTfUFG9mH9DV42u4XhN46bW/dovvs3WMT2Uog5MLpojGwPyhWHslmegZnHJ0vlW2
	GFaoAg==
Received: from mail-qt1-f197.google.com (mail-qt1-f197.google.com [209.85.160.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jg2h1tm3j-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-sound@vger.kernel.org>; Fri, 11 Dec 2026 09:08:02 +0000 (GMT)
Received: by mail-qt1-f197.google.com with SMTP id d75a77b69052e-55e7c8ba388so2163891cf.0
        for <linux-sound@vger.kernel.org>; Fri, 11 Dec 2026 01:08:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796980082; x=1797584882; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ZrhSV2c0P1YREQA127hzV0+aivAqUbSnt2rrKKGCpFU=;
        b=YDS2J7/X18fUEDMO/5L0dKwQI4LAOlqbBfHJSBThTQhlNH46j3KUhBita++zBIYylx
         1aaOAuJK4qVWvcrRG3WAs2JT5aLeVLZAVdVPI9D24y1g551RF4PEQqWZtoj9597hROye
         zvACtUZqEQztLkawpPhuyQcVVe0ACKOSrrAhOoyTga7YqtSZjnvDVrJ6eKfFwrREEW/3
         9566zjrRcrJ7eoQUgg0171VMk/D1bcO5sno1Sd4UekYRMTGXLVY3WTOBoKr3cKWIG+NV
         u3MrxF9OZymb6PT/rLBeU7fGMuVchLgkvaGflogpVqJVhnmXb/Z6zXcx6alLVMr2LQYq
         5REA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796980082; x=1797584882;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ZrhSV2c0P1YREQA127hzV0+aivAqUbSnt2rrKKGCpFU=;
        b=QZgyN1Ha55jOIolDasBadRE6NDJQwwlllkZjQT/24+K/i/7V0fnk7AXsTkZAZpMQbz
         d+PwwhW5IChxxhXZYN6Jm3zlflZtSjOQFaG+5UMFJD/IJT/26paLz/zUcA08t0BsVsfv
         LaqdkO8A2Aoj1ueK/3PpXCHQMx/dklpRI//MyNT6hF53IpT05+epzhZp7edwdJU63sNw
         gwTFVZiWfPsWIQLIN+0+kG/NQ5FuBFs2oea0Yf4EjgneZvY79oFL7kIu2q6vznS/6QfF
         Nsp7vTZ6tO48udut0sVNWH1DZiiUqR1gBoqZ6b5ByNNyS5YgNt4OG2b2PJbSI023hlia
         GoMQ==
X-Forwarded-Encrypted: i=1; AL+hErGwHrGzXJxm9sRaaUDZzR0RiNutNEFrMmMKkYRytMecPyLQyAsyesdG2kJI+mSukWEL/Hm2NGZJSs+a5w==@vger.kernel.org
X-Gm-Message-State: APuU4Z9I2c3AsIPvRf8LkKPMF10UgI9shb9h0XSI0yH5nvznhU5itSEc
	GjG7RDiRVhjDo3aKtUzp2sWktJXwrYsUi9XMUKrAEiK4krRNqjIHuS7rFEodSQDNqeHFx/vvjzx
	gsUm6M0V6XPOpMzff3IVZa6+j5qHQjleasTd2/44QznT4aZPz0AtVWT7e/oR/nEawBg==
X-Gm-Gg: AZFdTZcOsjQ1DyPtChUHEBUPZxabdP7H90Ij7Se7lvV4TVHV3qb9vTz+BEpsp7U83lh
	nrzL+Xr3DY1xmKXyKv4sKbofzNw7+/fqZcQuZNiBYNAhnE4wBJCfBeImoGmbGkB3Vg+4ecXewKj
	/sb67AaYKqdXJerIjrxzFVKi+fihvHksyna7fCRC+dLMuf0/3Rw6brO/M0CcqQ+meYQwyBqjv7a
	qrcgIRBnXccCGskMeHo4K30x8CsoJd2NrxaDGzt1LQwUGUGIRu1+G6uT6to+pCddmVOBoiMsRUI
	Ksm+fPVe+6PPtxrFY/B8/rqx8uAV2f4z8HWVmn0rCzkPgn0WkHoOMo1yyh2WJ+jevV82vKDUHFs
	PrU444DbPRHLW0RXiMDgxudnBg/K+wX5BPFvZ4osjt6JPhx9OabOGCra4SNMaUJDyQzgD3Hc=
X-Received: by 2002:a05:622a:9d8:10b0:55d:bbaa:fd0b with SMTP id d75a77b69052e-55e9fc49057mr6394901cf.1.1796980081550;
        Fri, 11 Dec 2026 01:08:01 -0800 (PST)
X-Received: by 2002:a05:622a:9d8:10b0:55d:bbaa:fd0b with SMTP id d75a77b69052e-55e9fc49057mr6394671cf.1.1796980081082;
        Fri, 11 Dec 2026 01:08:01 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c55d0950148sm60774666b.29.2026.12.11.01.07.59
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 11 Dec 2026 01:08:00 -0800 (PST)
Message-ID: <40417f86-78cb-4bb1-86db-7f966a33d362@oss.qualcomm.com>
Date: Fri, 11 Dec 2026 10:07:58 +0100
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
Subject: Re: [PATCH] soundwire: qcom: handle interface clock failure on
 runtime resume
To: Jiawen Liu <liu1298662399@gmail.com>,
        Srinivas Kandagatla <srini@kernel.org>, Vinod Koul <vkoul@kernel.org>,
        Bard Liao <yung-chuan.liao@linux.intel.com>
Cc: Pierre-Louis Bossart <pierre-louis.bossart@linux.dev>,
        linux-arm-msm@vger.kernel.org, linux-sound@vger.kernel.org
References: <179598033513.2.3324784559138164822.pattern-ext-053.3@gmail.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <179598033513.2.3324784559138164822.pattern-ext-053.3@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDAzNiBTYWx0ZWRfX/cycY3f7XlgJ
 dQFachReEhPUEJj+aRi3juZflO7T1TvJkxLcCLoQ8DJY3xFaAd1L2FbMETyWBPuhZ7SyvVuQybF
 XXNvJcg12en+itzm8AFNS/cnJBClkOTIZgf6nk1AstguqNi3oMosiZc2cFjpg9hFSJXmeaftFzn
 t1IHOKc5T0d5y3TeGcqHl/ybMw1n29pcGYcT3Pn7jWhdsPROWBpXw49SuYFqQi22TWwUH/uznAc
 fRVC5VsUDnNugTe9JN+5e5GTPsrB9XbkXD5A6xQwGc2f+qyFIDGzx3kjA/U4MdmRYFtT+aRIntL
 oZwqYkLO1koaxDn4Gxy9D25pZ97CdBAFHObOYFjJ3Po3WKTZQ2cUfVw79xcwgTTlSWXiwHeYGC0
 gVW5JA/TQLG04BvufDdDNWr20gy97HiXXvtEkPIFfEsMipMOVcpJKps8LFgse/E67lOmyii0MYu
 AEjSgk4TraqwDNUqJLA==
X-Proofpoint-GUID: QN6C8t7EX1z55BRDBL_3IL1gJi2YxkfT
X-Proofpoint-ORIG-GUID: QN6C8t7EX1z55BRDBL_3IL1gJi2YxkfT
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDAzNiBTYWx0ZWRfX2tVC7+Ux7tjf
 tOQzUO6X4A8QM9lXnIgaNxkEQubNhHmZhDT8/4XCHjtyCA0/LoEoMQOCz1iC5SW1chVTpqs88l9
 r5Wq79Ll4UEd94g0v4p/RldwNlcHZTo=
X-Authority-Analysis: v=2.4 cv=MoLHeGae c=1 sm=1 tr=0 ts=6b1bbd72 cx=c_pps
 a=EVbN6Ke/fEF3bsl7X48z0g==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=pGLkceISAAAA:8 a=HjLBbT4jfyc-jXdirpcA:9 a=QEXdDO2ut3YA:10
 a=a_PwQJl-kcHnX1M80qC6:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_03,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 clxscore=1015 priorityscore=1501 impostorscore=0 bulkscore=0
 lowpriorityscore=0 malwarescore=0 suspectscore=0 spamscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110036

On 11/29/26 8:25 PM, Jiawen Liu wrote:
> After runtime suspend releases the interface clock, PCM startup can
> request a runtime resume. On SDM845 with WCD9340, an RPMh active vote
> for the parent clock can time out during clk_prepare_enable().
> swrm_runtime_resume() ignores the error, enables the main IRQ and
> accesses controller registers. Runtime PM then marks the controller
> active, so callers can proceed with I/O without the interface clock.
> 
> Return the clock error before enabling the main IRQ or accessing the
> controller. Keep masking the optional wake IRQ before the clock call
> to prevent an asserted level-triggered wake IRQ from retriggering on
> failure. Unbind can proceed after a failed resume, so disable runtime
> PM during remove and release the clock only if the controller is
> still active.
> 
> Verification covered source review,
> arm64 builds of qcom.o with CONFIG_PM enabled and disabled, and
> git diff --check and checkpatch.pl. Runtime and hardware reproduction
> were not performed.
> 
> Fixes: 74e79da9fd46 ("soundwire: qcom: add runtime pm support")
> Signed-off-by: Jiawen Liu <liu1298662399@gmail.com>
> ---

Sashiko claims this is racy

Konrad

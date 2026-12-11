Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797027170;
	b=g60KqOI5NH+emBlDIi51xqF2b2g0T4tUpvHBko53sKmUACnBibjmvGo8eDYcF0g6LQg6
	 c1uqtVz99TaAGapiPIXM0sOq4607B423l0pFyjxacqA7Jitv/D+TlAxTFMFPZSieGL1xa
	 Gx5PngAQYxJl/X6Nm1B7v2ehgruUeCqQ7/cRxMCek40juxdb7kmlVV8TI0szUX0JMU7MX
	 UIU88Ay2NE1E7op2obOAgDEzD6bV4VObyYDs4zoJe/3TY8wmYBN+S7QeyR9ORb5zfX8ww
	 1uBai5tXbOlg9v6NOtC3StsH3VX3ipl4oDDP6eCr+OTVnGKet/gGuHrAE5D9GX2/d9g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797027170;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:Content-Transfer-Encoding:In-Reply-To:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=b4VN+tc+cbaa2cdcBmhh35MpvRijWbwQdgV+I1S62mo=;
	b=eJaKUNUvZE33QRX6BqbKDGDlNrcvLAVijc2W0nPUljkLlKQpqr5LXnKBU/BF0cYDJPFb
	 MVt7b/Hn7pyRv07iEGGwepoTktMhPFTag+HR3pSFOwIIUucacDMHIzHiwCuaZIJdc5paH
	 tP8uRJvH8zNL5jFxkvFo6ESMakzWfh+INjWwDwD8UXdzXLrFQ9jihvSWinCnIjIFG90os
	 Z9sJjnQf+4gRMBx0yHjRBS43yCiLbntzaCLiu5CPukpjpu1wzWJ5uGr2vucl9aD41l8NO
	 zJIHByIDNp3OLURFMo7YULOJCC2q7mckShhiMy9bn8rON4MVfa7FDVrKjp79TFTwbkA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="YyWI/Y2m";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=CzXaTV9v;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EC38D606A31A
	for <linux-sound@vger.kernel.org>; Fri, 11 Dec 2026 22:12:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EC38D606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=YyWI/Y2m;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=CzXaTV9v
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BBK7Bj4718835
	for <linux-sound@vger.kernel.org>; Fri, 11 Dec 2026 22:12:49 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	b4VN+tc+cbaa2cdcBmhh35MpvRijWbwQdgV+I1S62mo=; b=YyWI/Y2m1DUdUcEi
	t1IbumSepi2tRu0sij9aZSdLaByOUMhpciBJpkknCyTXAzB0Yg/9mEz2F6ABR0v3
	mBzbq/AVaI55b9UTXxIcY4imJLd0B7JL1omXDyN6ptjs9vUg6gz4R6tpWIuKml28
	wWUDHX1lCGNi3UdUDWULEmWO5Bx9NzBKg3ncDrIYeK/pS9SPRP1zxLceEso+XSuE
	HjxWXjGZNO1yOztzAht0pco5/lfDsxJPqAuPQEOOyeKcnCPe0zIaAAvi3BCQl/cA
	QDPIxMyOEpAM4/VtJC8TRNCIMWHmAGl6X0dtIMXeey+i9bmdISW6oarrk/xoZmb9
	bVlqog==
Received: from mail-qt1-f200.google.com (mail-qt1-f200.google.com [209.85.160.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgq2prnmp-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-sound@vger.kernel.org>; Fri, 11 Dec 2026 22:12:49 +0000 (GMT)
Received: by mail-qt1-f200.google.com with SMTP id d75a77b69052e-55d7544d113so28668741cf.1
        for <linux-sound@vger.kernel.org>; Fri, 11 Dec 2026 14:12:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797027168; x=1797631968; darn=vger.kernel.org;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=b4VN+tc+cbaa2cdcBmhh35MpvRijWbwQdgV+I1S62mo=;
        b=CzXaTV9vtKHJ+leVzTFLgJzyumQFYGhSaEB/+dl5kd5rfXQoDf6Q70gvE6IjTlLkj9
         Uart4lf7x4Akc4mxULxWlqRYpeM0zQfgevwR8O5GBzydlshBp2SrmgooM8uNfd21xQ+/
         /mOXOiefoLBVkGSb8hNbGmHAuYUfQ3ImL0vKv3Bus5wACXlDMZhMsl5bV2u5SkrtrhWX
         0D4ViM1GY8dRFncGTOCKnDuJFkYVHc6rGIvrdRMG2nC4jM/dtkV5P9tYRuC01ugv/PmA
         v8WyZfTpRfytXGLhWza8PvB4+P+1FK8njrLKkF8xASpl8Nkd3lsKVCLQKvhBAjfXHn7Z
         xc/A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797027168; x=1797631968;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=b4VN+tc+cbaa2cdcBmhh35MpvRijWbwQdgV+I1S62mo=;
        b=FX+yeN5rpTxcEc6xTz98xxdeLn1fAC/7p5/uXCfpf28AVrqksZ7/8YX+cx8b8t7TPp
         4xLaFBoAQncgDVMTyjUVEVnwSR6BPdcyKsdM32F9G+Mai1+RB6qB4ORBAqF3ghDk0bCx
         g4bRyWjxb2oR8pYEfyvhq6xu+A9h2pUvBjU9H1vafeuK/ekVl28a8uE9rBRLygb5tb2C
         W+EDw2wJAfuTQoabqFURhwJBoXF+4RnNUenFdT4o0cpAi/anl78Mk3Po3AJ8Erd+sb7j
         eD2IpnleRWftPYwmApaAu+GfBnjIJVTwcvlb+R2FhG/7pabHcd2PPCA0V1JUA4Y18W3P
         pCJA==
X-Forwarded-Encrypted: i=1; AL+hErFaiOYjok7M+K9x6E6Ci97Vs111abrk3hym9dG2cL8fzwVx2SIA3dXR2AaD4yR0vKMeIawtqo20GPk+oQ==@vger.kernel.org
X-Gm-Message-State: APuU4Z8yWgxYlHuXa0Oz54J6FUOQr6OpFxPjzd1HEqrhB+wi7W8/Keb+
	PyvWOLEr+TQWL/LSTV+4uBGgxjCHahSJwy0oAnbxF7PreWM6Sak7TAFYLnnDxVJcS8T8AGtBYOG
	ScaTxUOcchDHgC9TBAX5uOu17HZ5+FbHOcoIAbcIne5KfD+l3nNpCtoaaTLmXPVFj+A==
X-Gm-Gg: AZFdTZeyxx8bflfIsiheOvgm5nYRjVUBf99sqxebqmgSKSmXSPZomm2JuJI0DzzllZf
	FtKtGnL/D8WQyNqnznfaKucBdDth9HX23tuj7vci9wR8DCnDdJOanR9CgcXpSzgvewrZOz1gRR4
	GA8cLUm5C/+zOVdWObtviOU0QUJ155AEnTuUiOwcz76JsSmV7GYs8fLRt9iKATzkLMb2ZDllWGi
	c1ctjEr65pJsbim10lF3KkKqE3GSxpPyp5LqS1uRxkXy2/DolvffD8I09awZFoNwcqkLEo7oEUc
	JQddjUDx6eMCuKmTWiLz9+5Qu0V81ShVPamIZSyKXmKzn97nE6hdVLmWv5IFktYFaFavKv6xVNi
	N7kZEi03fp9H6Gu9yRBXntXzcw7iduAcR5YiPIkWDhE8p/iY0ZylsM3Y6fvTCWo9Eq1ue/QcMfH
	iqIIpgEXn/+TRpHl8zYuXxdjXkGzKdTkINmTSYjolakFEo1iwlS2eTlLVMaSwrlS3SBui9jA/Eh
	ZAN9GU=
X-Received: by 2002:a05:622a:589:b0:530:de54:ff67 with SMTP id d75a77b69052e-55e990de20cmr70587771cf.50.1797027168039;
        Fri, 11 Dec 2026 14:12:48 -0800 (PST)
X-Received: by 2002:a05:622a:589:b0:530:de54:ff67 with SMTP id d75a77b69052e-55e990de20cmr70587591cf.50.1797027167701;
        Fri, 11 Dec 2026 14:12:47 -0800 (PST)
Received: from tern (2a01cb0807de0d00b3e43f06996e032e.ipv6.abo.wanadoo.fr. [2a01:cb08:7de:d00:b3e4:3f06:996e:32e])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc28ad69fesm53184755e9.2.2026.12.11.14.12.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 14:12:46 -0800 (PST)
Date: Fri, 11 Dec 2026 23:12:45 +0100
From: =?utf-8?B?TG/Dr2M=?= Minier <loic.minier@oss.qualcomm.com>
To: Ajay Kumar Nandam <ajay.nandam@oss.qualcomm.com>
Cc: Mark Brown <broonie@kernel.org>, Srinivas Kandagatla <srini@kernel.org>,
        Liam Girdwood <lgirdwood@gmail.com>, Jaroslav Kysela <perex@perex.cz>,
        Takashi Iwai <tiwai@suse.com>, linux-sound@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH 3/5] ASoC: codecs: lpass-va-macro: manage clocks in
 runtime PM
Message-ID: <axx1XWtgAsYoC38Q@tern>
References: <20260928-xo-sd-runtimepm-v1-final-v1-0-e3ebade3aeb7@oss.qualcomm.com>
 <20260928-xo-sd-runtimepm-v1-final-v1-3-e3ebade3aeb7@oss.qualcomm.com>
X-Mailing-List: linux-sound@vger.kernel.org
List-Id: <linux-sound.vger.kernel.org>
List-Post: <mailto:linux-sound@vger.kernel.org>
List-Help: <mailto:linux-sound+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sound+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sound+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sound+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20260928-xo-sd-runtimepm-v1-final-v1-3-e3ebade3aeb7@oss.qualcomm.com>
X-Proofpoint-GUID: kb-B1521Cw7s2meqU5ZXaUaxk7QEbURi
X-Authority-Analysis: v=2.4 cv=fN+sTpae c=1 sm=1 tr=0 ts=6b1c7561 cx=c_pps
 a=JbAStetqSzwMeJznSMzCyw==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=M51BFTxLslgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=EUspDBNiAAAA:8 a=mGo0GQXuc9ojm4a-PlEA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=uxP6HrT_eTzRwkO_Te1X:22
X-Proofpoint-ORIG-GUID: kb-B1521Cw7s2meqU5ZXaUaxk7QEbURi
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA4OCBTYWx0ZWRfX/Yt4bQVyiLM2
 ZsaBu9jyf0q8vc09vS95inIRe7AnCMlNKwt59870SaeDLQR/aO235tBzbjga0q6RGKwcrMSXHY2
 hQL85pYQQ1e4zDc9p+XA54vpZkEKaqs=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA4OCBTYWx0ZWRfX3JULhOPiqaF2
 r3f9FfpkQE9ddn7tu8sfcOqZkkq1uDeJtkcZgvrmHy43q3McKVhgvxkGCSb6+qiKgF0v4vkucbw
 49v11Djb4yc9TkkTzuSzpLKsx5ruZW3A8Zp6Z6T+b4YXVxndDqAcmKo8O7WKdYrHFJANkbOd5+i
 GfDuTzImMFX9R4RhLFUKNYYPNXDO0TxkPHPdbgJ/RaJWKlpe2/ghfn/agVym9lISuGZihoCajrq
 EIOSMIe7GOi/Hcc817J0YkF8Wphesaqm/KzF+gkn3UeKdgIB9HnZ560DGnybHZ2H3V4eDGFAEfB
 qav2r9jWZqNiF6nOwOZv6rTOhgswsWdmT0G7o6764uN6iQ8+dCVTh/tAZeyVCtoTd0MzYbQdV/G
 xg+oonfD3Q0jHAvSDHquQaIhgwhQGtO+PFZ1kiqJMkbKyZI58dxW4I82TGgwScR/R1UpHQF9+ZC
 1oVHwnIdOOI+ctaBK0Q==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_05,2026-12-11_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 suspectscore=0 clxscore=1011 priorityscore=1501 malwarescore=0
 impostorscore=0 spamscore=0 lowpriorityscore=0 phishscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110088

Hi Ajay,

On Mon, Sep 28, 2026 at 04:02:21PM +0530, Ajay Kumar Nandam wrote:
> Replace PM clock framework usage with explicit clock prepare/enable and
> disable/unprepare operations from runtime PM callbacks. This keeps the VA
> macro clock prepare state tied to the runtime PM active state, so idle
> suspend can release parent clock votes.

On the Glymur CRD, this patch also fixes a full SoC reset: on v7.4-rc4
and v7.4-rc6, ADSP crash recovery with the LPASS audio stack loaded
resets the board (PSHOLD) while audio is being torn down, even with no
fastrpc client attached. Blocking the LPASS audio modules avoids it.

I bisected the qcom-next audio branch, where this series is carried, to
this patch as the first good commit. Then on mainline, each boot doing
ADSP crash recoveries (remoteproc debugfs "crash"):

  fastrpc daemons stopped, 3 recoveries per boot:
    v7.4-rc4:                0/3 boots without a reset
    v7.4-rc4 + this patch:   3/3

  fastrpc daemons running, 10 recoveries per boot:
    v7.4-rc6:                0/3
    v7.4-rc6 + this patch:   3/5 (the remaining resets are a fastrpc
                             issue, fixed separately)

It applies cleanly to v7.4-rc4 on its own, without the rest of the
series.

As it's queued in Mark's for-7.5 branch (7b982a5e39b1), v7.4 will
ship with the reset. Would you consider asking for it to be handled
as a fix, or requesting a backport to 7.4.y once it reaches mainline?
You'd know better than me whether it's safe without the rest of the
series; in my testing it was.

Tested-by: Loïc Minier <loic.minier@oss.qualcomm.com> # Glymur CRD

Thanks,
- Loïc

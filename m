Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797345157;
	b=lto0BgZxW96id4L6ZgfgkdN71/4k6TSJoOg9EufLYVUT+TgKSZWFKCR4gIbixDGJgPjN
	 WGO83jlp4SSVgNoAw0j9+wYmX+xczNlNYtwa0imM4lkmrwFGKmApJWeNyahlLPtG5YELF
	 HqP7xr5EQtt8Ht9IDjbZl1HID6J5rRJx9EzEFAKgKhPKJL4rXSRg3/kflQrhP7eAzEjOM
	 jlLgCb6vgvb5Uqh9MWe7svSSDMAdtMO3EpPMiZVxCk04GDeeS7REln9yHqjU4U9GFGt6v
	 5Im3bdY8aE9hYdw6n3zAQP9HBwNtxp1CC2KwlU6DWWiXIbpcXqZ3UJijRZfko5biUFg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797345157;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=buTIPE9/LGnR7UHYFHlkE264I1dKjFShTeIHNbG/eoM=;
	b=g/JFebZjnmqZIiU4QmX465VjAUY0nXwZpI2PxKoosBvptZzQJGYoKLsPSFqGEWbc3hVI
	 Cu91ahnQiL7OvLSXTKdTu27aePC/fO/0ZVX1+ITQG0pv3Km/g1pgQlLpE++uHsflrDjcp
	 abh1MCINqlLegM22jDyPr+MBSKFg7Tyoyt974so3jeNnkZOSCwiLJCkMhIYVr7rQvtkox
	 Bx/5HQYQ6El0fLzjd1p6zDeWlcRo39+E0zQEmggvxHxg/5Az8cQfJ44mMLKAdtmDpH3le
	 Xv/Z8vPHp4fIWy3kqbY5ysqYUwgpDUT7FX048pmjfPjFTtxKdh6/ykc8y3hHjXNhl8A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=gVVQWOTE;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=AnQwc5rk;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C3EE0606A322
	for <linux-sound@vger.kernel.org>; Tue, 15 Dec 2026 14:32:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C3EE0606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=gVVQWOTE;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=AnQwc5rk
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFD1Sgg065246
	for <linux-sound@vger.kernel.org>; Tue, 15 Dec 2026 14:32:35 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=buTIPE9/LGnR7UHYFHlkE264
	I1dKjFShTeIHNbG/eoM=; b=gVVQWOTE8AlbKZ5/f7POkA+fBU+4McDLHWcZU0b+
	bY+DyuH5w/iw9wk4HpZxq09BWDffSdH4DIPe+2JPjT5xYR9igt2B9R3ubs/KdpCn
	/0P8lZNfsAlx5bhDCMF112UnLAxSeapk91tUiopttXni6IV9cptSMXSb1d8h4yZ5
	jiAiwE095tm5zLBtz7/p45KNXCZBCWgUoWMd2HFmVndsab/iH9+PGWC0Fu+i4cKh
	UtWp7Fanl512FjlRkdpsgGcaFQ6raV/6MNUNaIyjJaqhorPxY4O2NfYx6uh0yZ/V
	P/OhjmQnZ+R1esAnTqluPMuXtWgskc6OowWhQbTyOz59nw==
Received: from mail-pj1-f71.google.com (mail-pj1-f71.google.com [209.85.216.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjwd52rhy-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-sound@vger.kernel.org>; Tue, 15 Dec 2026 14:32:35 +0000 (GMT)
Received: by mail-pj1-f71.google.com with SMTP id 98e67ed59e1d1-3b7f8421792so631663a91.2
        for <linux-sound@vger.kernel.org>; Tue, 15 Dec 2026 06:32:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797345155; x=1797949955; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=buTIPE9/LGnR7UHYFHlkE264I1dKjFShTeIHNbG/eoM=;
        b=AnQwc5rkho3LFsI1WVj5n8mhZX8tSDRpYweRtp8o3wf81nRlbmIts+AJabChDXNZgS
         wk7cDTySg3lUG2KyoEi9YJ7M7nqn4lvz0Yu0fGDyC1SgQVcpb+6PGbhLakGY5v/KmxD2
         ALG8ow1qLwLSBiuaj1ZzJtQo6dk6ejWTvLmPCqcoUwwQXqTZCvmDXbmO7Bqx+5Xj27gp
         5PRf4lw+LX0hoSODGjFiq4Zpw/sEo7j4IvR6awxMx9vLAMq3zjrSGvFO3OdmiXzCqpZJ
         m3ZE4X+iuyJkdPP17U4+DRDDxJOCT9+anHIRdMWj6UDQcHL3GLlWRxmy8tqq8RAaFvl0
         b0NQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797345155; x=1797949955;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=buTIPE9/LGnR7UHYFHlkE264I1dKjFShTeIHNbG/eoM=;
        b=vB8h+DbJyjRX+0eT+ykS7ueHybDXM/YE8ZHKI19Lb2suQdtRAzA+VNthi9Msq0hnvp
         63FAgdEeFOnEgjhLSvl9oT4RtjbcPlFNW7TO+4xtD3IikJxPN+2siV/Z+49Ba2F5OJE7
         3IOjnRVkgDNEAnEB9uwFZSeFif/yethTwlXCLKj6SLBtX8M5qV3OnJ7sNlLoQ71K4l2F
         I3KRtqKFqz47b9jbUT9KOjdUJxcj6qbZhWfSDUcLMXm3n12zTlZkFVkEAL2neuI9Z3s3
         oMEPUMvcAh4EAUMjPgdxAynRKkbKinzZEMoI/lO+URfHrnCHjtBUZyOJwYEu1/iAdiGU
         PxNA==
X-Forwarded-Encrypted: i=1; AL+hErHp0RH5e7KgLrgWwxtCn0qz1rDJA/m4lKc3rHAo8VXBBW4c4zga/m51KlsxFBPMZ/bLZes1kew/Bgf8MA==@vger.kernel.org
X-Gm-Message-State: AB4q+uGZjDuXFybgCUKySeperRJRU5RaZsFESfsW1qsJAd/ss2Dpvgxv
	tjTLP6qzfBfkDKmypFvCvvcsDnJnpOMO9wbz2qYxI5rlfVbswQ06yah94pEB6ZUKy8WFKKd990R
	SyzlQm/BezCu0tvOWIDiU7zrHIz9sKfmu37K5UJ+y+w/xFXIfl/6bJwlc8JHtL0W3fA==
X-Gm-Gg: AZFdTZf3QWZHhLl7Zf7Mc4x+0SCdDKTNqs1dm9quX7RJnwWaYvWxILDSuM2RvuFUsbe
	k4KSMpBDlodtRw0e3loAuNOQNUHJsathJziMUwjm5I5jjktGNu3sW5+Of23D9Q4hmvWzVx6nIM0
	05Spt/XLAg6QXWHINPzfUF33jkmS1Rk43cgcRYgZpI/wRpQeEAI+Iv74JhsMWdrHoNVr00j1/MR
	6yQC04eCof5/9Mrvvwn+HbZ3b7X7FAK+A5xrQu+XW0uKTERdlxZsfE1DaDS7l6EEWjc/po6wyf2
	neclWNBk+kup/TTi0dYiNGlkle/rHeZCk/4/iiWazVso+jpb2RtZY0Rj05+h43uqBY9axHEvEV5
	Lu5rAhMoXGMFByzmr/0YKgvmgDaO+4+3z032ndsAOH46RkqmgKqG+hre4xSxrSrejH/sXNeWYG5
	hqjki+nnGzR8NkBShiiwr54c9+PQ==
X-Received: by 2002:a17:90b:164b:b0:3b1:7329:a127 with SMTP id 98e67ed59e1d1-3b8ea00e4d8mr7182893a91.20.1797345154387;
        Tue, 15 Dec 2026 06:32:34 -0800 (PST)
X-Received: by 2002:a17:90b:164b:b0:3b1:7329:a127 with SMTP id 98e67ed59e1d1-3b8ea00e4d8mr7182852a91.20.1797345153813;
        Tue, 15 Dec 2026 06:32:33 -0800 (PST)
Received: from QCOM-aGQu4IUr3Y (i-global052.qualcomm.com. [199.106.103.52])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b934dbbd9bsm4418277a91.17.2026.12.15.06.32.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 06:32:33 -0800 (PST)
Date: Tue, 15 Dec 2026 22:32:28 +0800
From: Shawn Guo <shengchao.guo@oss.qualcomm.com>
To: Ajay Kumar Nandam <ajay.nandam@oss.qualcomm.com>
Cc: Srinivas Kandagatla <srini@kernel.org>, Vinod Koul <vkoul@kernel.org>,
        Bard Liao <yung-chuan.liao@linux.intel.com>,
        Pierre-Louis Bossart <pierre-louis.bossart@linux.dev>,
        linux-sound@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        Ravi Hothi <ravi.hothi@oss.qualcomm.com>
Subject: Re: [PATCH 1/4] soundwire: qcom: Reprogram the controller when the
 link fails to resume
Message-ID: <ayFPfLiyQVfdQ1SS@QCOM-aGQu4IUr3Y>
References: <20261214-sdw-ssr-recovery-final4-v1-v1-0-79dcb5b3d7dc@oss.qualcomm.com>
 <20261214-sdw-ssr-recovery-final4-v1-v1-1-79dcb5b3d7dc@oss.qualcomm.com>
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
In-Reply-To: <20261214-sdw-ssr-recovery-final4-v1-v1-1-79dcb5b3d7dc@oss.qualcomm.com>
X-Authority-Analysis: v=2.4 cv=I9Xw19gg c=1 sm=1 tr=0 ts=6b214f83 cx=c_pps
 a=UNFcQwm+pnOIJct1K4W+Mw==:117 a=b9+bayejhc3NMeqCNyeLQQ==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=i-YgmrvDl3y2NFOMXaYA:9 a=CjuIK1q_8ugA:10 a=uKXjsCUrEbL0IQVhDsJ9:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA1NyBTYWx0ZWRfX4aB26XcZywVn
 PoU5vXjYD5AfVWrHY4/3erpK01ST0piG/lX7bz+z3P4QOgQlVzQDPpIgbm1ba+v9PDjORAic7p3
 mTs+mgbOPq89Dz4YqHX/uBg9k5D92WYbscnTdO/6+5L+CWX1bX1fx8G+arhxSbqVWC8eT3jw14A
 AnPQcRgF1QkKw56PgqF1nOKa4EpMCEe+fh3+scQyBgBRMzsvu85fl3he0velJPY7BAA1Gjqt29V
 HW9krwC+2YIbGy1/XfIwis9JPlXxvTuvR1x35rdcasQ9tOdQ8YzGgMNAFSBmrtwysZYSjbCY86B
 eowYLmuMj+pmDt1MVf7WlZWXPX/Q3ML9sSPxC3hbfUUT6I08pAJNd9ru1wvTC5LTAZ0zpMSZEs7
 mv1hREgLAuhBuSWhAKphNav0TBXrHX4VZ3SK8MO1tmFqp5LA/nQOPKzcbwWWajNte/Bsk0lXRYh
 Y6f+FatnStRtN/79iXA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA1NyBTYWx0ZWRfXzOsPKMjl0HJL
 DHQ0NVbopvu6ZgL+Vvmpf6JSbRL8d3RNBHzo9azwXby4rDZWZnhl+7NXTRBKY2ZUyQrmdGZrHnY
 gAGR+082KtQf4ay3OJC62tEq0d4NBkQ=
X-Proofpoint-ORIG-GUID: NRrlUdiBgonBsKOGQYri3GuhQz-4Bxz3
X-Proofpoint-GUID: NRrlUdiBgonBsKOGQYri3GuhQz-4Bxz3
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 spamscore=0 adultscore=0 bulkscore=0 clxscore=1015
 impostorscore=0 priorityscore=1501 suspectscore=0 phishscore=0
 lowpriorityscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612150057

On Mon, Dec 14, 2026 at 05:02:10PM +0530, Ajay Kumar Nandam wrote:

[...]

> Whether the link has to be enumerated again afterwards depends on how the
> peripherals lost it.  They only lose their device number when the bus
> clock is taken away without preparing them for it, which is the
> clock-stop-incapable case, and there the hardware status is the only
> source of truth.  Peripherals that were parked in clock stop kept their
> device number and their configuration, so they do not take part in
> enumeration again:

That doesn't hold on the Lenovo Yoga Slim 7x. The WSA884x SD_N lines
are LPASS LPI pins, which the LPASS power collapse resets, so the
amplifiers are reset along with the controller. Reading the controller
at the start of the first resume after an idle ADSP restart, before
any recovery, gives (debug print):

  6b10000.soundwire: COMP_CFG=0x0 ENUM_CFG=0x0 SLV_STATUS=0x0

against COMP_CFG=0x3 ENUM_CFG=0x1 SLV_STATUS=0x14 on resumes before
the restart. After this patch reinitialises the controller, the
amplifiers attach again as device 0 and are enumerated again:

  6b10000.soundwire: link failed to connect, reinitialising
  6b10000.soundwire: SWR new slave attached
  sdw:1:0:0217:0204:00:1: Slave 1 state check1: UNATTACHED, status was 1
  sdw:1:0:0217:0204:00:0: Slave 2 state check1: UNATTACHED, status was 1
  sdw-master-1-0: SDW Slave Addr: 210217020400
  sdw-master-1-0: SDW Slave Addr: 200217020400
  sdw:1:0:0217:0204:00:1: signaling initialization completion for Slave 1
  sdw:1:0:0217:0204:00:0: signaling initialization completion for Slave 2

So audio comes back, but because the slave status interrupt makes the
core notice that the peripherals were lost, not because they kept
their device number. Since a power collapsed controller can't tell
which case it is in, it would be more robust to mark the peripherals
unattached when reinitialising, as the Intel and AMD drivers do with
sdw_clear_slave_status(bus, SDW_UNATTACH_REQUEST_MASTER_RESET) after a
manager reset, and to fix the commit message accordingly.

Also, the reset can be detected before trying the clock stop exit:
qcom_swrm_init() always sets the enable bit in SWRM_COMP_CFG, and it
reads back as 0 above. Checking it on resume would go straight to the
reinitialisation, without first waiting for the frame generator and
logging

  swrm_wait_for_frame_gen_enabled: link status not disconnected
  link failed to connect, reinitialising

on every ADSP restart.

Shawn

> the status register would report an empty link, and
> handing that to the bus core would detach every peripheral it knows about
> for the rest of the link's life.  So only enumerate again in the first
> case, and leave the attachment state the bus core already holds alone in
> the second.

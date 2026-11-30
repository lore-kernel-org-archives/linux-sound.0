Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796026144;
	b=iz/EE64Ffk77rNprvxnJZrszjVjLDrkR+t4G/mikWZ7DgPW4N/PBOWB+1lv1+t9Tpnjh
	 G4+rbZCHiHgzL1H1di6ArR8eXzyvJal/FPO7hSaedN29QgO0JFFD1SQPYZgPqWReZ8c/e
	 7TTYfYnlmuFOBn87qbJypZ3JQF82+/4b4yj4pNy24IGy8D51Etu+nvnxOOjLRCGsMsh+L
	 FXX/oGRI/t+twAOTRlcQs3ZBC7IAWqUsKPYddjp2pDYA9dlQLtUmTDn6eFAgZpFPlTieY
	 FteXHhbiagkVY0uQvgoU3kW/TqJinP9FuqSJ3ikUVF+xh4CdCmruV8rkGUboOT11DQw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796026144;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=FgC8gp0E4/zzeQdSbGKtaQHE6Da5NVYrtPPJK4HGfJM=;
	b=fGqwIwGFqc2V5AJk8TvCY4BrNG/vIPQ+W5yzZ7pHpAQfkaivU42gZZD/e507jhVoEyH/
	 aFQFXD7AVRZgiuHW5G7aZpDmQsszAWzUH+kpv1q3bFpHU6YCOtM3+W3dntYyzjn/L5Evx
	 ZbcKksmfHn4H3mLercmuFQC0rGQsfXN3s+4wm7ZrIVyct4FS2KPVRXnlvovSiKYoiZ+pG
	 Z51TYL6/CdIRTPnY5oqsn8Wsm1oeK7ZI6z5NUHRg7FASN4HPsHoE2CfSr68p0+kHpIGoN
	 Sz8poPXKrQ9pqjVuKXf73Lxjx7BjpHkz6UFiTm85EcYuJ8qB+noKZvnn97bX+WWOkeg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=K5QWg0xX;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Wv7EGKiC;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8DA72606A32C
	for <linux-sound@vger.kernel.org>; Mon, 30 Nov 2026 08:09:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8DA72606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=K5QWg0xX;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Wv7EGKiC
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AU5Gh8j787207
	for <linux-sound@vger.kernel.org>; Mon, 30 Nov 2026 08:09:03 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=FgC8gp0E4/zzeQdSbGKtaQHE
	6Da5NVYrtPPJK4HGfJM=; b=K5QWg0xXpvXyzezGIjA0ZVC0G+aumqLUZmeEXdTM
	KmjxMN0+TFfBHdMJqZKfGpSXPGMCbcTjuc6yQdPSyqwkv3RVng49WxHFaGm0RRaz
	RD1M68Vp2/a3lNO6zHGgwtyKeHqE43sc/bknCzBnsiv36pipoejlk4IEGXl4QTrh
	339IzfBzyAJLlUUif1Dwwe4Jcv/ZHWWWQcJx8VkLaQKszoH9DvNU3g5SA/XkGa4f
	RaYu42W4sRBGZDE3mK7LBBr8IuF9awqpKBKGeZdpKBkj4G8Thtd0NGO8ywtUTpRO
	n37KV9TaK+UpjlYNTxHV8akeu2kGVDD8WqoNlzslTclAwQ==
Received: from mail-pl1-f198.google.com (mail-pl1-f198.google.com [209.85.214.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j7r89d594-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-sound@vger.kernel.org>; Mon, 30 Nov 2026 08:09:03 +0000 (GMT)
Received: by mail-pl1-f198.google.com with SMTP id d9443c01a7336-2f022026e60so109168515ad.0
        for <linux-sound@vger.kernel.org>; Mon, 30 Nov 2026 00:09:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796026143; x=1796630943; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=FgC8gp0E4/zzeQdSbGKtaQHE6Da5NVYrtPPJK4HGfJM=;
        b=Wv7EGKiCcd2jrAIrSTK4QzZHvUDM8Yh/JnBDpxTdJKehDZwmGTo8g0BD0MKrt7LLy3
         1fuMLyo7ZqgvncsS/OB/FB1l8gVVcb9YZV1ctDbBuku7dHmxGrSrIukjWwChxdlhh536
         JdbPpBdZXI0wKKCn78DCBF0r8BQofILyP9sS9EWAbpDcTjUWp5EDZbHPZ6t1SBthoQ0N
         bfJz22Ofj6K1umls3EdMUAimnTMUrl8xFh7WplU1S6oP4umiJD9BQiXgnmU41S4FQQiF
         gocZxDsN1IxbWofhPN9a6f8d2Q5jjBMIJdtnz1bkaRwWLMlKvFCJSL4dMJcD4B2OfIYR
         0mDw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796026143; x=1796630943;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=FgC8gp0E4/zzeQdSbGKtaQHE6Da5NVYrtPPJK4HGfJM=;
        b=H9Hhy5AK+2auJ2C6reRppoXkHNX+iiXwUJbQWNbloZ+wFrvS9nORUIWk4c7/j8HXJg
         PRVx21/EEQiw8J6s4gKY9DucSGjtc/Ybch4z2yuU9Vlv6IZKCuiy2gJwROvcgyiiPs7W
         d/Fk73t2y149Qq4S/mkYhpbVM2aKAhDpxnCs7NE2SzE3z/kgL1Mi3/rVA11CcLmJWHDm
         EZZma3EirmkifI9daFGIX3nPL7mjNtoYeyEtG/S72kCRLikwoGD75qexPbDHtquJTggN
         +eRfiHeieiTl3TwcdaTcNZFGGFM9EvjJ61V0qGcNTHOHz9BjTWsEmxieiTwcW4OFzK0o
         klhg==
X-Forwarded-Encrypted: i=1; AL+hErEl+fmxF9vBcpNG4FJZnlNr4zam0kxVtEUVg9a2DF1iFd+wI3og49grv/xdKdN/gP8KDcCHdTJIUYywow==@vger.kernel.org
X-Gm-Message-State: APuU4Z+rSmxM4ghBQoUYce19p93tp3UpIvyEa6vCce3TCfQDoxQNT539
	6SOslIiL4ALgUKME6i44P1x5ZBPc/Y8wUUmuv6UL/hyGcmlKIjNyOkokcWhTC6Xca2fO6gI40Ls
	YP0ko01Heh2l30/+XkIX94MmWt+2yceIxpQk+c22om/JaxR23KZkfeZnUiT7fF9IPoA==
X-Gm-Gg: AZFdTZcrxrzkuVn6p9jHUeJRdXNo9/ZwC3Og+Z6bhL673eVn3Nt1xnO61TdQ80O/rI6
	OAWoCqo2r1sR9RmeknJQSe0ABHsGSuVqQwFMLxU6dKM0IPWBT8U6oQm9Yw/lNzmsOXdkII/4UyH
	DrQU5C/kfkQMPn4awDfRu4H2BFW7v22x+9/u59QqHwNNWFLJzSYfyXOHvHCJTt7j0OlgN40BlJf
	bYm2xy06Ip+CHpHIv/C7JknE2BezeM3sjZc0goSiQ9JkjjM4rOXBjvLbykgQhd4hjm0rdP037ot
	KYDvWi6OPITeV6OqrbT0O8vapv4S3Ud45F/4blmuA8z6ie+UtA7I9FczrmS45iK8CVkCfKoYEuG
	1KXYRGFt1RYyEuIVpbqkk+v9S7P5/RJJLsaEv1/UIbhtLS2emXxWV+vLqX93FLr9heZMVoRVb6X
	dEToc8p3XhJzbL1n/T
X-Received: by 2002:a17:903:1aeb:b0:2f0:a586:81da with SMTP id d9443c01a7336-2f0a5868268mr172896745ad.0.1796026142719;
        Mon, 30 Nov 2026 00:09:02 -0800 (PST)
X-Received: by 2002:a17:903:1aeb:b0:2f0:a586:81da with SMTP id d9443c01a7336-2f0a5868268mr172896535ad.0.1796026142258;
        Mon, 30 Nov 2026 00:09:02 -0800 (PST)
Received: from QCOM-aGQu4IUr3Y (i-global052.qualcomm.com. [199.106.103.52])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f07877d6afsm132657865ad.42.2026.11.30.00.08.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 00:09:01 -0800 (PST)
Date: Mon, 30 Nov 2026 16:08:55 +0800
From: Shawn Guo <shengchao.guo@oss.qualcomm.com>
To: Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>,
        Mohit Sharma <mohit.sharma@oss.qualcomm.com>
Cc: Srinivas Kandagatla <srini@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Mark Brown <broonie@kernel.org>,
        Ajay Kumar Nandam <ajay.nandam@oss.qualcomm.com>,
        Liam Girdwood <lgirdwood@gmail.com>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>,
        Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>,
        linux-sound@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH 2/2] soc: qcom: apr: Publish GPR callback before client
 probe
Message-ID: <aw0vFxVaZ4Y0eRYU@QCOM-aGQu4IUr3Y>
References: <20261022144130.2443667-1-mohit.sharma@oss.qualcomm.com>
 <20261022144130.2443667-3-mohit.sharma@oss.qualcomm.com>
 <bfd794ab-7c62-4627-9c96-44a8a3bf5d3e@oss.qualcomm.com>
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
In-Reply-To: <bfd794ab-7c62-4627-9c96-44a8a3bf5d3e@oss.qualcomm.com>
X-Proofpoint-ORIG-GUID: 1tEyHO0xReE4QM-oqZFJBdPJQwwaCcZg
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDAzMiBTYWx0ZWRfXy5szjwJY3Wqt
 PedaEokp8lL8pZ8m7+HJAiSjqjLGJQ/AkV6vmCbn4+vgbzJ/xv6mC+5CCjdncKC4a+5tEhVFKr3
 utLUAELrdVDlTJE4Hutyr/lOWk+kPuA=
X-Authority-Analysis: v=2.4 cv=Eedd0/mC c=1 sm=1 tr=0 ts=6b0d2f1f cx=c_pps
 a=MTSHoo12Qbhz2p7MsH1ifg==:117 a=b9+bayejhc3NMeqCNyeLQQ==:17
 a=kj9zAlcOel0A:10 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=8G2HQ0P9srmf_d4daVkA:9 a=CjuIK1q_8ugA:10
 a=GvdueXVYPmCkWapjIL-Q:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDAzMiBTYWx0ZWRfX0YudI3d7uFnj
 Au3IN4UrVkcWJvysZmvQ2+1KKdBCxQtQ/ul5ik4Oo31X5ViqktVhjvmNR+x6bARkxFkhccwNcVp
 ZKW/lO5E8SynhUSGMzfq+229pBkCS1Niffgn4ErjqqVdM4xhaIhe8oIG68ZqesObD8OdmsaiW2b
 tExKwA0h4Rqim/N8nSpTgjlNv95vBKCTGnZNRDv5CHJsTsTKNiGjnNY6E+erytpkbig+L5+Nilf
 IcpMDwbTWvoDireG7Dyq3NyrncayEx00RUY7VmayfMzzvKd/W61aAOC6ZPPoE4Laq9GIMLMup0l
 rFm33hD2vQqPQrLxgbMbv9xOC3PemTYsQhGZP6iaxeuchQEIsjm0GFs49qglifBY6Kl5vIA1v4A
 Q823JlCTV92vW+gJup2IjcC+qg5zDGFoSjwD9AMNzs1awRdR9Phc09YLSKvz6npkUM5rBjG4TNU
 ZHv2h6g/ocsEcN1HYew==
X-Proofpoint-GUID: 1tEyHO0xReE4QM-oqZFJBdPJQwwaCcZg
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_02,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 impostorscore=0 bulkscore=0 lowpriorityscore=0
 phishscore=0 clxscore=1015 spamscore=0 suspectscore=0 malwarescore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2611300032

On Sun, Nov 15, 2026 at 10:00:40AM +0000, Srinivas Kandagatla wrote:
> On 10/22/26 3:41 PM, Mohit Sharma wrote:
> > A GPR service driver can issue synchronous commands from its probe path,
> > or populate child devices which issue commands before the parent probe
> > returns. The APR/GPR bus currently installs the GPR service callback only
> > after the service driver's probe has completed.
> > 
> > If a response arrives while the client probe is still running, GPR finds
> > the destination service but cannot dispatch the response because the
> > service callback is NULL. The client waiting for the response eventually
> > times out.
> > 
> > This was observed intermittently on Qualcomm Lemans and Monaco platforms
> > when q6apm child probing sent an APM shared-memory map command before the
> > parent probe returned. The failure has the following signature:
> > 
> >   qcom-apm ... CMD timeout for [100100c] opcode
> >   q6apm-dai ... Audio Start: Buffer Allocation failed rc = -110
> >   snd-sc8280xp ... ASoC: can't create pcm MultiMedia1 Playback :-110
> > 
> > Install the GPR callback before invoking the client probe so responses to
> > probe-time commands can be dispatched. Clear the callback again if probe
> > fails, and preserve the existing callback ordering for APR clients.
> > 
> > Fixes: ec1471a898cc ("soc: qcom: apr: Add GPR support")
> > Cc: stable@vger.kernel.org
> > Co-developed-by: Ajay Kumar Nandam <ajay.nandam@oss.qualcomm.com>
> > Signed-off-by: Ajay Kumar Nandam <ajay.nandam@oss.qualcomm.com>
> > Signed-off-by: Mohit Sharma <mohit.sharma@oss.qualcomm.com>
> > ---
> >  drivers/soc/qcom/apr.c | 15 +++++++++++++--
> >  1 file changed, 13 insertions(+), 2 deletions(-)
> > 
> > diff --git a/drivers/soc/qcom/apr.c b/drivers/soc/qcom/apr.c
> > index ea7f83916d8d..829e5c8fdf98 100644
> > --- a/drivers/soc/qcom/apr.c
> > +++ b/drivers/soc/qcom/apr.c
> > @@ -365,13 +365,24 @@ static int apr_device_probe(struct device *dev)
> >  {
> >  	struct apr_device *adev = to_apr_device(dev);
> >  	struct apr_driver *adrv = to_apr_driver(dev->driver);
> > +	struct packet_router *apr = dev_get_drvdata(dev->parent);
> >  	int ret;
> >  
> > +	if (apr->type == PR_TYPE_GPR)
> > +		adev->svc.callback = adrv->gpr_callback;
> Why do we need this check?
> > +
> >  	ret = adrv->probe(adev);
> > -	if (!ret)
> > +	if (ret) {
> > +		if (apr->type == PR_TYPE_GPR)
> > +			adev->svc.callback = NULL;
> same

Hi Mohit,

Do you plan to address review comment soon? Otherwise, I will just send
my version of the similar change.

Shawn

Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797343513;
	b=SqLF3SxqGWRaWNppde5IVv+8Mb9YbwG3EikNQ8cebmpV/tomP3zqmwRTypgGyMdBhkl0
	 4CISqFEzRajlDyjuCkzLEGz2tC888nYKHlDp4orqsMd3UVJnqorQQay9B8HR/EBJKgudB
	 DOOdN8SGX0jAH0LeuHvD9dTtk1NhUCyu5Ur9HnfztmAzSVDalMfPre9B7dVEVuDhWP/At
	 lU+8mdS7kItHE8K6QqloJrTtRg9Znyh7E9gABd6HK3f2dMD3ceLKbYndgHcXoTd1R9rso
	 YVTM4+y7UnCiuauedk6PDbQHokQpua0CuSvhJQ7I75qRSIOilw5RmCxImUnMlpaRd9g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797343513;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=2yp3BdvDPiPeouYsKNZItKk+N+D13DM5nzF28tZzDes=;
	b=kiaAPztceBuKlc+m548MFesx1h9NB0J02YJWR6F8OlFlZ8sTchyhXa9AVcdFtjlKbnxU
	 nV0cZPNLtw7DcETLIQdHFOTzUxNN15LuuosG86uzytg9H2WBCfwpSjThhEVTCWz5QrM4o
	 3orFCzSWond3c/OmhzavAKCgnPAIazH2VQQWZ2VQ3H66OF8jZlB5kqEbd7wv9Srf7PyG0
	 ZlzA71+H/x3v8ZpI+IBsxufL4xg8zz7JIHP0Xqk7sd6sIbB0G6ZseQ2PP/QT1+5BFK/ZC
	 E/SypLnzCIKbczNM+KA6KjMSlL/R4U4vmNUHaKIVi2XIQ+Ga6h+TPeS0GzzEW6J9tag==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="e/+r4YZm";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=fcf5gZef;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C7B0B606A321
	for <linux-sound@vger.kernel.org>; Tue, 15 Dec 2026 14:05:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C7B0B606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=e/+r4YZm;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=fcf5gZef
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFD1q9g469250
	for <linux-sound@vger.kernel.org>; Tue, 15 Dec 2026 14:05:11 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=2yp3BdvDPiPeouYsKNZItKk+
	N+D13DM5nzF28tZzDes=; b=e/+r4YZmf/UqdSRam1Tv/i7rxai8m4aDSurI5lcQ
	R72l8d6Wbu2HpmNjbNsx5rwH1TzEO+S5lpBQI3UI7xNBRPHu+seZEYvKOhLls7k9
	BWk9LjuNA6r1EBIXv7UgNmdH1Al/Wr7uqzPE84ut5L7d1kJG+EH+vqST+C6gh07Q
	PcRnOXgvrVsITIWpIp3USrmaXeYuIBD8ZWuhhir2Vq+qrhp1i+DO0Vaf9sAtBBaX
	yH9dIJpw8bHv7KE1NK6ig9ubAcJa4SSLO8FTIkwMLzSKcCpOLNhr/zSDQEY9wTYw
	3AjyAQeFlJ459gBjHJvapWIMq2CjH+VjWNLXLVDTPgtM0Q==
Received: from mail-pf1-f200.google.com (mail-pf1-f200.google.com [209.85.210.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jk1bgsqm8-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-sound@vger.kernel.org>; Tue, 15 Dec 2026 14:05:11 +0000 (GMT)
Received: by mail-pf1-f200.google.com with SMTP id d2e1a72fcca58-8e0d2faaaccso729227b3a.1
        for <linux-sound@vger.kernel.org>; Tue, 15 Dec 2026 06:05:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797343511; x=1797948311; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=2yp3BdvDPiPeouYsKNZItKk+N+D13DM5nzF28tZzDes=;
        b=fcf5gZefI66XiAEwhsWhFR3fQz7Ml2pvDo4zGcs8kKWKA9oeO4i9jnk5ZW2z9d+ANx
         Oiq8a8ZkbhxdyPkTexHmuhmR0gYPtrRTTu06gSR9b4l7kHlIbLuSP/eDi94c78tCLFsJ
         4jTXXm41ffRgWAw9ZpF0if+ZNE9eTy2Jt9I4fBMjVnHeevDsfisWiS37kYcq0SVuLbf/
         At4c5DyJms62BdxYp7F+Hitre8m2Yw8eE45ntJEY5eyfUbIk6Q1UI7vSXEXXpQnbzwup
         GAqj7Y9MTZ1Tp2h8pk3JNg/v7OYaIfeZ1H9JsQr/TN7yzgD8AtZVsBJSu6tD7aHTJ8Jn
         WTwQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797343511; x=1797948311;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=2yp3BdvDPiPeouYsKNZItKk+N+D13DM5nzF28tZzDes=;
        b=Y1UhBwcRVVAHz7EXi0WBEmHhSkvv3kfbxFGHsaCXVamJI7PjpVE9Lfb/lU3wTZ442W
         n8erh7DFk+YGP16fhYz3zXtHLHQdLMu5zbjrCqABwBPHF75kHX2A7P8EJD6j0dTEXlJy
         Ni8z/kihLWMqrVOgG767tzPEpVm3NLlyub0uMGKNs8HcaFUniuPEhNEVNhwdIvBE9jng
         riwxHtA7I03Kyiq+o/2GfsYVXiDxU/3OVBUP0KD7GQX4kxVlXkcJPBeOM5fe7rNpjU6X
         bSL0WwqnwJpeOhSiezbMMpGnDFlmv1igo9nvbQ2wK3Yh50inubJP7M50jSvCHomo39Y9
         MQiA==
X-Forwarded-Encrypted: i=1; AL+hErHi9sW1dZcogYSycFBxROLBXXZASRJg1cM9Chz+BfdM0CZ5vGrQsbr7ROC5XqCUcmgkVANjruh5vsORPQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uGBcjxjQffdjdayuI9AbZVaKUchHErLivEij/n+nPTiGepyh8/+
	QSsYyKskpLcUwA7Nb3QZ+TkjeudQBx6JGk6zhoU0dtWKvAkPiZ4JjqaPMSHQYIX1RJ1okOFyAvX
	/LyYLqa+8jescC6guQkWRAx3Lj2rbBey5F2UCTAyWWJxpVsHfwrk/znCaL9TYhN5/JQ==
X-Gm-Gg: AZFdTZfIwegePE5j/RcLMneqB15TyLjVBpL4DOXGdKKUZvcpcEuFcYI74TlDfnjZ3Iv
	jkHJpDsATtTwZ6OOb+PXEha1uQEPBNgNKkxklkcYNRJ/cjzmcDHtpOEFj4znvCdaeyqVGcD/o9X
	3vEe8fa306trZf0o34fA4byHelE+myrfMs4IQ8xXwtE//rqDEwo4a1cj+sFpY03dnH6wCgakP+h
	bCOdyxbng9W7i006REpJ3chbkBffEBKoFmoGIRjl7Vy3fO7bCfjbMo2kaNKduwAFdHaesO4BVo2
	I+509X3NryUE0G+j+YYlsytfMZbfjnv680RAG3JIGWCJnugCX8oxGxlZEH6SmHtrUamX4r2u57+
	Td1RhbyiZvwXkpGhz5km+kp3gf28xY3XUzk+CFWEHykf3lXsYNh/scC1nSNoUqa+m7BIlBDKulu
	+dkA3xOFBAAtPS7ZbGrhdjGiRWxQ==
X-Received: by 2002:a17:90b:57eb:b0:3ad:47ce:3876 with SMTP id 98e67ed59e1d1-3b8ea02642fmr7500947a91.61.1797343510311;
        Tue, 15 Dec 2026 06:05:10 -0800 (PST)
X-Received: by 2002:a17:90b:57eb:b0:3ad:47ce:3876 with SMTP id 98e67ed59e1d1-3b8ea02642fmr7500895a91.61.1797343509686;
        Tue, 15 Dec 2026 06:05:09 -0800 (PST)
Received: from QCOM-aGQu4IUr3Y (i-global052.qualcomm.com. [199.106.103.52])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef79be2ff0sm2267357b3a.30.2026.12.15.06.05.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 06:05:09 -0800 (PST)
Date: Tue, 15 Dec 2026 22:05:04 +0800
From: Shawn Guo <shengchao.guo@oss.qualcomm.com>
To: Ajay Kumar Nandam <ajay.nandam@oss.qualcomm.com>
Cc: Srinivas Kandagatla <srini@kernel.org>, Vinod Koul <vkoul@kernel.org>,
        Bard Liao <yung-chuan.liao@linux.intel.com>,
        Pierre-Louis Bossart <pierre-louis.bossart@linux.dev>,
        linux-sound@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        Ravi Hothi <ravi.hothi@oss.qualcomm.com>
Subject: Re: [PATCH 0/4] soundwire: qcom: Recover the link across an audio
 DSP restart
Message-ID: <ayFJEDy7LTZ0IJhq@QCOM-aGQu4IUr3Y>
References: <20261214-sdw-ssr-recovery-final4-v1-v1-0-79dcb5b3d7dc@oss.qualcomm.com>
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
In-Reply-To: <20261214-sdw-ssr-recovery-final4-v1-v1-0-79dcb5b3d7dc@oss.qualcomm.com>
X-Proofpoint-GUID: wYHIeJXmWlzxhVFpD3HtHK8ZBCZw1BVc
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA1NSBTYWx0ZWRfX4NiptRo7Dumu
 R3ZST0kpWQ1yt7YBBvGYmvCoefIWRyTehAGa7lvEVhTtO4VH6/xiyUquQBhzZY4chqOIY8VH2k1
 zm3cYxLaos1/IBfv/WFegXhpfMfx51c=
X-Authority-Analysis: v=2.4 cv=X7XHu2Te c=1 sm=1 tr=0 ts=6b214917 cx=c_pps
 a=mDZGXZTwRPZaeRUbqKGCBw==:117 a=b9+bayejhc3NMeqCNyeLQQ==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=OQaoV4nq8vkKxvrDBEkA:9 a=CjuIK1q_8ugA:10
 a=zc0IvFSfCIW2DFIPzwfm:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA1NSBTYWx0ZWRfX7Zb9GZTgOtMb
 jF2cVmHqIatTmXHvohgq9iHqlBmvbHIBFXvKkmEibeO7fQGZ2Mp1Pv7TEk6aHxhHj6RhKr01GA6
 ZDHQEcv7J/EB/ah3LVOPareWzYvwBGVM1fO+5p6AvbdPOl4i8uKlilA+QSXOTO2Iz+WKEKYg0l4
 vSKV0/BHqvs1z+0v68bsL9cw3GmQiEH4JKLuyttjCSCsu8+6ao8NxEHCpoipW3BeqWiALYMloKl
 mGHLcwzGypDZ0OYB4tC3uKCfdB8sn+ZtWERZMllYsB+QyxLYSohPeTxIU3esLOaSkz782blUvLF
 QZqO+dhrR6lFCq+l4K9Cj7QDKyAdZlWbYTekPDGDN7jm4a4DKghBN3cdbaja6giXWCix/pxMuCI
 YR9bh1vmLHFPqmoV+XlH8AWwk418OBb87xHMLmxSKy/OGSTGaOvay6a+Di5CZ2Va1FEc1pdm1gS
 Z3ccWTetzzArAeLiYeg==
X-Proofpoint-ORIG-GUID: wYHIeJXmWlzxhVFpD3HtHK8ZBCZw1BVc
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 phishscore=0 adultscore=0 bulkscore=0 impostorscore=0
 clxscore=1015 priorityscore=1501 lowpriorityscore=0 spamscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612150055

On Mon, Dec 14, 2026 at 05:02:09PM +0530, Ajay Kumar Nandam wrote:
> Ajay Kumar Nandam (4):
>       soundwire: qcom: Reprogram the controller when the link fails to resume
>       soundwire: qcom: Reprogram the controller when the command FIFO is stuck
>       soundwire: qcom: Reclaim the command FIFO entry a bus clash leaves behind
>       soundwire: qcom: exit clock-stop after link reinitialisation on resume

I tested this series on the Lenovo Yoga Slim 7x (X1E80100) with
the following changes.

- [PATCH v2 0/3] ASoC: qcom: qdsp6: Fix audio after an ADSP restart
  https://lore.kernel.org/all/20261130075333.43354-1-shengchao.guo@oss.qualcomm.com/

- [PATCH v4 0/4] soundwire: qcom: force runtime suspend across system sleep
  https://lore.kernel.org/all/20261213-qcom-swr-system-sleep-v4-0-1f94cd0d842d@oss.qualcomm.com/

- [PATCH 1/2] pinctrl: qcom: lpass-lpi: Restore pin configuration after LPASS power collapse
  https://lore.kernel.org/all/20261214131721.52837-2-shengchao.guo@oss.qualcomm.com/

It fixes the broken speaker audio after an ADSP restart, so:

Tested-by: Shawn Guo <shengchao.guo@oss.qualcomm.com> # Lenovo Yoga Slim 7x

Shawn

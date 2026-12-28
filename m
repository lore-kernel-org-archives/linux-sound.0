Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798429837;
	b=c+8S1Ixu+i0fVDw2EN7VufEtMIEjjPzku74/tl1zNXdDZ/sXJgp447fwRaJ1BCbF7leG
	 nlVnn/ty7e6bBRbS/oeXE1QKmjl3TOVM3VVPTdUwp44bu+OGS+fcfMrQciL5znmTgyVnI
	 kvOce5mfNYL9hcw/PgH1LCPJRm2w7F1HEGjLvkA2hUZKbRcrVc17B/hPRZb1zRnwFxfSo
	 LSDSVDcuqIeLIGBwZGGXdL+woUlumYoaaR7p0k9yEOxFtNwo4Szm2YxkIG9mkzbdIAD6c
	 L+gmVcM6PqTK/HFwE6WZdOso+w4v5hFyDGRnZWG1iuOhI55SuvjdHyU/vwtOXxqaqiA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798429837;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 Date:Message-ID:X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=pxfnh437b5nUGkwhcwluT4+X/dv8jFKk9gHpfHOszlE=;
	b=ekxDlgAkdTU+omd7hBIg7OkNKlYX1w6P+U25FXa0Nqxh7PjIM+ycxVGu/MiuKfzstgDU
	 2puX7HauJgLNpPJ8oLflsilXN8ApOrr4SLByAdIhWw2jb8bbkDigA63PrKRyEanlQhws+
	 tJFc6xAgZ+jJnDIZnHcnOvnGkLFlSXs45yhODrtGVYUqL+MuIPXPd8qb50uExx/o+N0cO
	 rKzA2WfJO5+mxehpTDZuXPu5jXUJIef55YrPZgIW6lOg6vuVkQ5ExPMKzbkjhffrqwzJA
	 eycOv8b/5Gg1eMgT6UGmwGe9nZpep5wC9NKgGT9t8YyIHTNl2RtVMTy6opCZCghi9Qw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=R9gdsjmQ;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Mle5vq+2;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4BA91606A31F
	for <linux-sound@vger.kernel.org>; Mon, 28 Dec 2026 03:50:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4BA91606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=R9gdsjmQ;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Mle5vq+2
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BS0LJDP3782052
	for <linux-sound@vger.kernel.org>; Mon, 28 Dec 2026 03:50:35 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:references:subject:to; s=qcppdkim1; bh=pxfnh437b5nUG
	kwhcwluT4+X/dv8jFKk9gHpfHOszlE=; b=R9gdsjmQJAt47bfU+i+6OWKecP9K/
	HOR2TrVKj71/9mBl3TQxjEwLXcsnsGYeRcw19IxICdK+jjwk5oJtIBcgwoGAK6NL
	3E/4lhWgjlkb6RQsuBrvt2Z8LaIcZR9QkFrR/pvbqygGOsHD3b1z5oZjkg9OEJ2J
	gAQZ8eYJBzf5qTk6T0hJWD4iIpQ+bIXYqf0KW4vwoRi3LK6fP0DF9FMzOog2qlyr
	lZm9Wl1rRvE+qObvTMmMFBmLZvylPvuIjASU9dBFG38mPC0+McsfMNQFfIc/v2ow
	OxNrDwCb2MCsXgIWDWfU9UGPK4AfDwrwr4St61Rjeo0V4i76yZ5h1Ut/A==
Received: from mail-yw1-f197.google.com (mail-yw1-f197.google.com [209.85.128.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jt6rjunv8-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-sound@vger.kernel.org>; Mon, 28 Dec 2026 03:50:35 +0000 (GMT)
Received: by mail-yw1-f197.google.com with SMTP id 00721157ae682-8b8eb69a206so43409707b3.2
        for <linux-sound@vger.kernel.org>; Sun, 27 Dec 2026 19:50:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798429835; x=1799034635; darn=vger.kernel.org;
        h=message-id:date:content-transfer-encoding:content-type:references
         :in-reply-to:subject:cc:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=pxfnh437b5nUGkwhcwluT4+X/dv8jFKk9gHpfHOszlE=;
        b=Mle5vq+2rrMdDskXhxo1sYwyHoL2FPyiKqXhhS2OU+3wJyHr0Cyeen5ycoMfI2I7lW
         0CgWjOiYdDfMDKONJdEoW8lUYQBM4QhLVMGB9gbThRz92Iqtn9zapgaM8HHmxeMmWn4j
         GFj5u2iVZOKpPxQ6jcnJbYI/+xzh1k8bf7KPCtJplgLfwYZcQSoqb+aiKbfkjLk9D9ZC
         3R3Dtwu+yoJGPrvFFq70g2dVB8JOIzd9lkJwySyCBHuwXuY5ItXVEY2hS40qiRqeyxXr
         jT3FA3pFAlZD3GC+HaGvHcDpoqkC814V8ZDAK8/s5s+q7qCFDaCSMO5SBKqT59Gbc8j2
         pGpg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798429835; x=1799034635;
        h=message-id:date:content-transfer-encoding:content-type:references
         :in-reply-to:subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=pxfnh437b5nUGkwhcwluT4+X/dv8jFKk9gHpfHOszlE=;
        b=fJPD2qwokFI/hpOKO/IFsISveKXsZVHDiJgoIVMTswJB92yFbpilctLmjZdocbRdM/
         9w/6p3UTuL9CISWRSjrHEYRVSCGGT9Rd+utMb8r6oZ8hBUcCSKHlJOOb7e8WquhubGX2
         fugiMBWPocXFcJiSUTCvWA1ormsqlpjZt1rCTFppJIUltBGZENO/tSV8rIFRQPR/4x7M
         BA599jqjeV1oVDgrbq+Z6on0lxpN84+eQ7M/VQxm2j50/edMZ/c6vDisR8Fjbg7fGY3D
         Im9NnIwNRTRPJuRkHDE910qunxNCkaWdk+fD7k5IIIcff/HTVdzsr6A8apTS1vIwidzP
         e6Tw==
X-Forwarded-Encrypted: i=1; AL+hErEz4XJQBcT/aW9KHWf5PmLL1OLwidvehzJ67LJBhSmyHuCGCb+ie2bT33qtHbnW+TKpaIapuh5kxdt3uw==@vger.kernel.org
X-Gm-Message-State: AB4q+uEpYcQjLLAGTCZav0LuPAe0q5nukD3F5KU0rrhNE+llQnMFbRBw
	5BGr8DyXkoZivPRhYV23G5o4L51823HXBayunFPfjO40iNoJqTq9AJA0uI+vQELYZni+tKz5DiZ
	RS9cD4Kk50Acwh7Bp0d4rLY9NbLdEVmXiRgaosovhfzknQ60pMTVQN3ffQecq0MylRQ==
X-Gm-Gg: AZFdTZdR5XPwNlaixuD2B0Fgcwl6s0Duv7d14DCbxwbqcqDE2704h7CxREnQ+RqXiTT
	ExMkR0AttjXkwJ1hEm+gEsxLl+Hyun1saBLlfC0pwkfNWP7+11IJM0TbkdeNNUjcqi1bsmK3GUX
	olk3Zo0+PbWOT1ilDsV0iRlAeuu1YDOf9zbf4X+iM2ZOhofNtbsfYJ1QB6gy+bVm6COQahcsn5W
	u+lNd0wATsH/2poKv/bgQSSADoWYsZ8kjH9KXRFq/G4dk0OCY98q7/cOLaS2nBZyBKSt6K6n2aM
	wy5R7Gr3UAyJuWI6pgiCldQHTRfskS1JDgsXhMKXMLZqv5xWQw2PLSo7XHbPaF6FxMqEVaPCgC+
	jKTfD4SG5NTcajS/neGpixuzSOXn6Gn8IvI1W+ovBwhqr+0QjUgzjSy6P6ZExehf2EAThoWDGB0
	l1UaG0d+6uXk0Fa/TpvW/Lzv5aTtoUQqDceX0RnBIryIyRSXumbS/rBIE=
X-Received: by 2002:a05:690c:a84f:20b0:8b8:fc74:f988 with SMTP id 00721157ae682-8b9193872d6mr29172777b3.77.1798429834408;
        Sun, 27 Dec 2026 19:50:34 -0800 (PST)
X-Received: by 2002:a05:690c:a84f:20b0:8b8:fc74:f988 with SMTP id 00721157ae682-8b9193872d6mr29172637b3.77.1798429833789;
        Sun, 27 Dec 2026 19:50:33 -0800 (PST)
Received: from x2e.localdomain (108-208-224-205.lightspeed.gnbonc.sbcglobal.net. [108.208.224.205])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b8e2e86f19sm120747117b3.19.2026.12.27.19.50.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 19:50:33 -0800 (PST)
From: Tyler Baker <tyler.baker@oss.qualcomm.com>
To: Luke Macken <luke@phorex.org>, srini@kernel.org, vkoul@kernel.org,
        yung-chuan.liao@linux.intel.com
Cc: pierre-louis.bossart@linux.dev, okerixx@gmail.com,
        gopi.kanala@oss.qualcomm.com, konrad.dybcio@oss.qualcomm.com,
        linux-sound@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org
Subject: Re: [PATCH v3] soundwire: qcom: wait for the link to stop before gating the clock
In-Reply-To: <20261204195210.3952887-1-luke@phorex.org>
References: <20261204195210.3952887-1-luke@phorex.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: 7bit
Date: Sun, 27 Dec 2026 22:50:31 -0500
Message-ID: <179842983112.9981.590267267747404623@oss.qualcomm.com>
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI4MDAxNCBTYWx0ZWRfX/YOStt2RwCrT
 BWnjIj4r4AjWy5fPHbDijU0mRJsliPw/XcSz971uPRDqhl5SnVcsr/xKBbp8u7Yfg/HBPedoWaN
 xG6f7POFY8x323qKgn4MunWv1cFkmaA=
X-Proofpoint-ORIG-GUID: Wl-21i1Ey3TbBERlbka_FDmFId3Ujwoe
X-Proofpoint-GUID: Wl-21i1Ey3TbBERlbka_FDmFId3Ujwoe
X-Authority-Analysis: v=2.4 cv=DYGCOftW c=1 sm=1 tr=0 ts=6b31dc8b cx=c_pps
 a=0mLRTIufkjop4KoA/9S1MA==:117 a=PFxtTy0squD/fJwW5Be2sw==:17
 a=_dRij9bGa7NbiKAu:21 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=EUspDBNiAAAA:8 a=bgGHnYRKP7qzuTXF1KoA:9 a=QEXdDO2ut3YA:10
 a=WgItmB6HBUc_1uVUp3mg:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI4MDAxNCBTYWx0ZWRfX6p6Y8CB/ux6+
 AT/+W877DNJTIqDP091kt+Rgi05Z6kJ/ySNuUXR44WGXGYHo6zNfdhb220DzJnu83YZ6DHCnL19
 H/mfmMUL6230I/Xw1mqc+Tj4/Z8bsg2FAGptvMuhSVeQ+ejry51Rrw0zNlYeMpr+95IQps3nIwP
 /80Rwo6EOIbtWVW9nVwe5DC8uqo4Etfm9lAfTb1a3/XNM7mgZBGO2ccaYKB9knkyvRuxjk31dfh
 rqe6JRCCwaAXeGbdF+A9lBJlBB0XfvP7EcwE/CfNy9GSfqbw2hMYIbcB6PlXORR8lbQHfnprNbK
 mCUAuJecKyoHzGdirj7QcuFjjiItP8OE1mUTPY8bCjGAT5dkWmR8tbtJEsbP5Ym7elOCED7GlYG
 Xz9oODMogw14waep+2Z8uFuarCglMLq/Oc4xFy5caw7mhTlabX3/za/DK50FKRl+2HaryEv1vgY
 vEcrUTdxYNNm+UOX8IQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-28_01,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 spamscore=0 clxscore=1015 malwarescore=0 priorityscore=1501
 phishscore=0 adultscore=0 bulkscore=0 impostorscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612280014
X-Mailing-List: linux-sound@vger.kernel.org
List-Id: <linux-sound.vger.kernel.org>
List-Post: <mailto:linux-sound@vger.kernel.org>
List-Help: <mailto:linux-sound+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sound+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sound+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sound+owner@vger.kernel.org>
Precedence: list

On Fri, Dec 04, 2026 at 12:52:10PM -0700, Luke Macken wrote:
> [...]
> On this laptop the speakers sometimes stay silent when playback starts
> after a runtime suspend.

I had the same problem on a Zenbook A16. Every now and then two of the
speakers would go quiet after a suspend and stay that way. With this
patch they made it through 442 rounds of play and pause.

Tested-by: Tyler Baker <tyler.baker@oss.qualcomm.com>

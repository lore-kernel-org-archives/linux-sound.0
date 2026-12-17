Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797545981;
	b=oQdAMIfiKJLzOkN+GfgDGj8GATFOJH82xgQtaUjur4VvQDUUv5ImxQrRGcZLm9ISYnpk
	 l0QfXZxa33E42Xfr1fMAFGrgl1v4QO1B4wEKC7FTTvsljQr88OzTVutWSz3PS8iBCAHR3
	 bDNlA0auN0RUdJuSUDsDNAX5St3lBDQxyv8spH+F+6y/khtb3wY/Mtm/UlVoOlilOgp3e
	 UzRl8RhgViXy05rHfdC5sbHFrXhJREO+U87fMprHHatonJVqMQZPXEHzFnFFy2i00qRLa
	 A7pTFdvhsCOBgrqIp0gZpXmXLDOc8uKoJrm3lzxc76Ft+FDMOosuEbf9YfQJqox18dw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797545981;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=P+7LNjH3KFHuzorXg350ySlW42WAt3RaCpsINzTZn98=;
	b=jSsxxB/+Lvnkc0kWWIg3DLE4uWljR62aqelWID0GFuKmwjOFH1fA1RD/Cz5N8hXPfFG6
	 az7tFHf9XBskDPKKuh+17j07qZGI2AbNCcKJkHrOdZimSGsiHUHV7LocNUlWDPsZfJRxr
	 WAZqvXn/WgPePv7ZZHGXfW+PQowY2qIm6k1/NWDBJYd9xHEwaejlPgqJTt5lR6RQC6W39
	 d2LMFMgpG604pT4Kg3IBD9AorlzyOmxbNX1GxhpNfgnTrWSq8Xccw7TrE76Q1Ui1GP/nJ
	 PuZqu51miWSH+gRUqgUeTnDCbpot0rZh36XmAA39WrURbAI3rDo9zmHeuh4ZZoMIs6Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=E227ld5d;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=YFVe27p7;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CA6AD606A31D
	for <linux-sound@vger.kernel.org>; Thu, 17 Dec 2026 22:19:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CA6AD606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=E227ld5d;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=YFVe27p7
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BHLoxJJ529649
	for <linux-sound@vger.kernel.org>; Thu, 17 Dec 2026 22:19:39 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=P+7LNjH3KFHuzorXg350ySlW
	42WAt3RaCpsINzTZn98=; b=E227ld5dEhyeoIiHwrHyoz+1TEGLo2jvK0hr99Pt
	ikyxF4qGMIaWw6q9o+Gd59VW/jM5iV3ps10IN1ccMn2wUb1Kvs707WkWtf9sfDz8
	PJwZqM/8gWGu0SEzg0BVr+Zzc8c7VPSD+u5evAuikOjyLE8dsQgwDmfjLoOL+5KI
	JD2dhlZp37OO6o85G7f6reeLQJjVF6QCTOJqH/wgSVDIWZMrVGlGkNTNys93xQa4
	9qzLMM95md7JeORV4DCV/AhWB+4mdRJoEqDS/oYXAzc4fHV64ypHYFg2ay4f3Idr
	s86CeBCBkKIajPze1KtnpMlEq1+4lI0PslebEWeGQQmMig==
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com [209.85.222.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmhq6a03r-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-sound@vger.kernel.org>; Thu, 17 Dec 2026 22:19:39 +0000 (GMT)
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-93f33438950so276110185a.1
        for <linux-sound@vger.kernel.org>; Thu, 17 Dec 2026 14:19:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797545979; x=1798150779; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=P+7LNjH3KFHuzorXg350ySlW42WAt3RaCpsINzTZn98=;
        b=YFVe27p78XYyeZ3ktoxYdnYKI+KTQl/xn/xeyVEuJI1OAW6uBAJl4HPg113i0EPcwG
         lUHRX7knq1LoN41IttwdXJ72gD9yZ5nJxL3rTf1aklC4Yx7ASL5hMIr2hZRh9FPIVq6M
         aTXTLzTLPokVJydH8Sq1BrW/E6mChymuB6qKKSVMwq4Cq4fbdPpQaCHNpDjksy/y3i7s
         L0F++gDzddhafkdBzBB6ENnGF6n/3vckFTe1Ol1pSU9peJa5ZWy4iNpfBaEjOWyABWuX
         nZ5r+daXHW93wMjl7udH0b7BF/2a0j5XUAYKHRyJL1loSRBnLJO/CFEYgqzgTU/2albH
         rJMQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797545979; x=1798150779;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=P+7LNjH3KFHuzorXg350ySlW42WAt3RaCpsINzTZn98=;
        b=Qp4jvnImmB+6Tj3oZDlh6GKsFBLw0rCkOCvCwxt6n1h2qqWDsP6y8ZyVvgqZ/EGb2W
         Zi0nmNWK7m7ZNhV6lKWHB6EuqlgwOizfSz6VrttyeiX9gvKDu8qYJr2erc2VQvhCWED4
         H1V+6StNcI62KpmF6ILoTYjo2nq38K6uuG6VOKaxQcogMwwvBXe6NTTYPNDFklHN7vYm
         rBBqYHDWuPhTTDtjP8WWdLNJ6AqJ0H9ypwIYRu/+1PkCrXJsobIV2SW6rxbSQofED3ut
         SQoBiYLpR++oiRRsV8Hq73/m6EYX0joXHmjQ4EmDCcmrSzK8Hz7F/ES0/azNZYS2/tb/
         gqCQ==
X-Forwarded-Encrypted: i=1; AL+hErHfVPyAJ36LHP/4kRC0q31aEqI5+gYs09KUAdsdcnMXIXNY1EUzoAAvXXZs1NyOT21X6r5ykYk81LYOcw==@vger.kernel.org
X-Gm-Message-State: AB4q+uHPbMG5sbvVAr51dSdzGzsQVoRADQRwBHW4d8r+1WKdEBT4Ivfm
	ED/Dyxg54PvgC/QhVo9r72lcf6NE18UIlisNn2n4S6H/ZAz+CuzUZGQw6cOnRQLuKHE2IBNBohP
	riTHs6lSV402bd0E17NPEBdk8aBm7eatzxf8Dtkcing9IZiSOInHnlmZNdDnQbksPEQ1T9a/UvA
	==
X-Gm-Gg: AZFdTZfPxRqsxpv6rVWtCfMzQocPoHWrr4P/nrt/QmEq0Lbqq+L9pKkpZKLf0+2tRym
	cHDGHCdE3tDSILJ/bUSrMbUVuh8qL6WhX6YesBaMROqlZLKidjIrwjsvPeEI2d4xmCnXJK8gRZT
	SfErXq+XnadehlV3CXMBYm5V/vj5JOOSJXa9uGv8btb5JBdlRoiDZbFimWIvlrz/fClidgRP/Kh
	JUdHwGkgJvNFKXxMTnM++lvPB9+QTFoiIOLfOQXF5NfL0Baj2Tle8b9QJAwZByEL880rpOQ+4Om
	yY29/ct7adRROJbCgODqX81qF6mLGSsGIdIP9mhyDe8jhdEULLV/xn/Jflb8nerg3mjRFCraiwQ
	KskuaYSDD+c1YlMHU1poL29+lz53mNngtkPlEHjlLV1kW8YC3ilGmJV+MN9vM7LFLdDmxrea8mA
	iWdLTWkXTbVb6hONvkQBaWmVf1OdJ407BkqiocYT9yGjGSTrqdMMWFMZx4TtGRQxvzpkavzJq1
X-Received: by 2002:a05:620a:3b0d:b0:94d:ae2d:8a59 with SMTP id af79cd13be357-94f126c97f7mr433099685a.67.1797545978975;
        Thu, 17 Dec 2026 14:19:38 -0800 (PST)
X-Received: by 2002:a05:620a:3b0d:b0:94d:ae2d:8a59 with SMTP id af79cd13be357-94f126c97f7mr433096685a.67.1797545978511;
        Thu, 17 Dec 2026 14:19:38 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c540272371sm2076628e87.6.2026.12.17.14.19.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 14:19:37 -0800 (PST)
Date: Fri, 18 Dec 2026 00:19:35 +0200
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
To: Niranjan H Y <niranjan.hy@ti.com>
Cc: jwboyer@kernel.org, linux-firmware@kernel.org, 13916275206@139.com,
        linux-sound@vger.kernel.org, linux-kernel@vger.kernel.org,
        sandeepk@ti.com, niranjan.hy@ti.co
Subject: Re: [PATCH v1] ASoC: tac5572: Add Firmware files for tac5572
Message-ID: <srjk77ug6o55mxqdzn4tnzcct2c5ubs4ll3vkaxeil6b2todqa@jgtzwyfkq2kl>
References: <20261216105711.5618-1-niranjan.hy@ti.com>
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
In-Reply-To: <20261216105711.5618-1-niranjan.hy@ti.com>
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDA4OCBTYWx0ZWRfX1xRVohwgnTZG
 UMlVRiWsor6CTyd4LF/+Wu7BoKPiD68RClHl2wF2PVMzFpEWcozVQyDk8YNrceUZ3DbAP1dYrY6
 iIRsa1pskzBY4gDzUdm/hhlr8qhLimi9JeVyA4VYqJzV+4GLeEawx2cpmEhL5kQFZxfz2k09BDH
 RIWOUe/GLb1cYUbJJw7/fp6VlmUjjSs47kuP+pFmiW+wVfelolbXoa+nLpIIaQk/azKofh1iAaF
 jewJvoryMgjF/zkrA5TuhLLx/rmAqn9SVJLjCx6ZieXotHHVTt80sKa+5H2Yxdkcb+c0moCiaSF
 eB0CCAN/gh02KlUHQXYJ8k32HJFxyA5sPHYjBjc/oTKQbmilgCvR1SLTpYOh2Zv6oOTmEFVzsUq
 UPsI9p9v+MGrvVVADhFiTM1xQNdyfBZVxO+uTgnm7SpWBEoyngIU4r8cLfDdAO8gjC0YDuVQosq
 t1d7nTWdeJ0/Mpyrljg==
X-Authority-Analysis: v=2.4 cv=fK+sTpae c=1 sm=1 tr=0 ts=6b245ffb cx=c_pps
 a=hnmNkyzTK/kJ09Xio7VxxA==:117 a=xqWC_Br6kY4A:10 a=kj9zAlcOel0A:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22 a=p0WdMEafAAAA:8
 a=sozttTNsAAAA:8 a=avWo7iuHtYDrM-lHXgMA:9 a=CjuIK1q_8ugA:10
 a=PEH46H7Ffwr30OY-TuGO:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDA4OCBTYWx0ZWRfX7SQA6/Y4BJ43
 A/Qczb9UlqjzADBVmouiK/oqCXB+AgVfKqJBXotkWBSW2sdIN/pwcip5tl3i/bY1+Zh8NAd4JMg
 7WKImYa1LlY5JxBLFkQ5OwIgagFbwrk=
X-Proofpoint-ORIG-GUID: ESstcYNeTtcQPcMqPrJhSt2Rib1iZB3X
X-Proofpoint-GUID: ESstcYNeTtcQPcMqPrJhSt2Rib1iZB3X
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_06,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 impostorscore=0 suspectscore=0 phishscore=0 lowpriorityscore=0
 priorityscore=1501 spamscore=0 clxscore=1015 malwarescore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612170088

On Wed, Dec 16, 2026 at 04:27:10PM +0530, Niranjan H Y wrote:
> Add the firmware files for tac5572 device for Dell projects
> 
> Signed-off-by: Niranjan H Y <niranjan.hy@ti.com>
> ---

Thanks, merged and pushed out:

https://gitlab.com/kernel-firmware/linux-firmware/-/merge_requests/1463

-- 
With best wishes
Dmitry

Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798707936;
	b=fKHOyas1ixCZRI1bbRU5yFhjPBjAaM9ohfJ+T2JUNk8qcQYN1k5zOzWOVIU4BOJjE2oe
	 HHnHtnW/3AF98bTl3tfZ3wCzj6a0+dS0TRTE3BB4LCOavPwMB5CSG5BcJ8/i9VyC52SEA
	 tzuyaKDdSWRhHMp1iQXNgAtkWafCHW3vGLvndfPpJCAvXVu7Qhc/6tTiNtbeLQ6UVpLGP
	 3JnTUlLs8kwBjyCLk0NQdh4RF/lKUcUTobJHcUZjgS75br+068oHWXaMCx8l5+x4jrCit
	 RPa6zAEo4FC39yXoBq7FkWWTRFyh9DE4R6TGXXwuTVLfS+Bfb8uVfbQvVPCxhAVOPyw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798707936;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=k2A/M+4/ETWtLWjxBuevmxzH13jQ0v3Yv9an9TDCmQY=;
	b=d5sYq9AkPL0+7xTv4mW0nXqfoc6V9BQETbFovy214Hn6kQumt4TBC19+6k6ya32aR1Ih
	 kJDobq8212hC8xcptHFWZlVEdTU/ndo5z5DtSOmi+N8fU0eGpJRt3LbQjEw9wJ2fglU3v
	 zkq5X2Sea8cbQwsc1JsaEP57pROLZliFP4SpBHs+e3F0bUf1nUWlUQH5NJI9EX4pQ7Sep
	 pgZb8q1DlMjgyoPaoCYnAhVtprfC5Mzc+tek9qep/FSCjXQW5fXLhGeXqkdGJ+oQEJbBf
	 uv34c9KFXkdZBAR9wrJnayRGZk6sO78uE0RHq+dh3XbbO8vrMN9ikfvitMfz1W534pQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=cVLVmqYx;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=V2cEhMQ7;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 45D98606A31F
	for <linux-sound@vger.kernel.org>; Thu, 31 Dec 2026 09:05:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 45D98606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=cVLVmqYx;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=V2cEhMQ7
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BV5uK8W1366631
	for <linux-sound@vger.kernel.org>; Thu, 31 Dec 2026 09:05:34 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=k2A/M+4/ETWtLWjxBuevmxzH
	13jQ0v3Yv9an9TDCmQY=; b=cVLVmqYxdRHqgngiS8vquSy+eS7AC25CnaYW5R7B
	M3hcmLgBteJ3T/N5OJDzF5FD/9vlz6k/guLXa3Is/tnecQKjY3s5t3vHyB7oIWWY
	NuIKXj5NSDJA7s74ixI3+QIKnLApxAyzfahWbsMcPxkA0mYSDhYmR3CIclVE44RK
	k9U9EktY64wL5m00eja1L0qg6jRzKvzLdE78Y1GCGjCq8+3hua1WfJoN1vaHZHiP
	n6kHPAJHwM13bNufyHKJ3m9hk1DPtIYpIZVNQW/tlPXuL+7lzPRXArl914ozaXLJ
	PckiGWvzhQtjnJgOczwcU6PDxDBMPzrBGNpT4qQPRVZunQ==
Received: from mail-pg1-f198.google.com (mail-pg1-f198.google.com [209.85.215.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jw3m1te7f-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-sound@vger.kernel.org>; Thu, 31 Dec 2026 09:05:34 +0000 (GMT)
Received: by mail-pg1-f198.google.com with SMTP id 41be03b00d2f7-cdb45b4ed6bso8600008a12.3
        for <linux-sound@vger.kernel.org>; Thu, 31 Dec 2026 01:05:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798707933; x=1799312733; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=k2A/M+4/ETWtLWjxBuevmxzH13jQ0v3Yv9an9TDCmQY=;
        b=V2cEhMQ71WGsQulcE7PgeJI67Vh+GNQH5HD7/C+vg7dSDXscYarwbT1ELmaIJ9/Qf4
         NY66KLUzcDtPsRTJCvYq4aDVws89mix2BhZS0CEZWK0SOmTBZRs+XjgfhrNf0L0gnu0d
         EkhaUBsjbhmQ9MlUxOhdTyrN6oWnuLxpPFhLebRDk2Gf2C56EqiKWOkIqjHpqdznyfuJ
         IFOEHxeaxpnFe+43qH7RdY06ScwdpS654JDhDtr+O02kut+JCO3Yk3Zo5RB+Iui+sPpP
         ++X42Sirfa8sPb+Z5HcGNUrlnGqHyzxzAUauLJxSQ4nh/LlxHlNOS9cbrLjLJM0xCdCB
         I43A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798707933; x=1799312733;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=k2A/M+4/ETWtLWjxBuevmxzH13jQ0v3Yv9an9TDCmQY=;
        b=T4U1+oduZQYQa5UB444zZi/duH+sWG7qYRUjpw5dutP75R4OcwzU2ru7/2eK8nTPsA
         I7vIyYXz3S+ZEgmdz8/kBHC8JXQpCDFp6imQx0cIvla6gQuWKOAlAURWVt5VGg8y2xRn
         ltTWh0s10dFuu28sjQYr9dFQyRZ/NA9xK4Ic4CfD4+fZJrtA7OyLmrIfIQY+RALIbLTm
         xGHWtL0QsXKj0Pn0d3Uq3scCqRsLrvDopjIsBStqN3Ep5IIvju/yi1Y7E4F6LgbIC2RR
         3Ofdek3AC7cY0FmVoOGwsJv7MzZUFgIqG5L8cU/RPqjLmgenLweCjtWl7UDULhu1uNrl
         ZdWw==
X-Forwarded-Encrypted: i=1; AL+hErHpbmoWyw1V0iNKFoCNOqLu4chkWXbgF8f5uz70MH6UsKBXQRpKd+iRmmRfz62dQuZjEqSN6KlWmbeOjg==@vger.kernel.org
X-Gm-Message-State: AB4q+uGO+teBMQRO/2ylbvUwIhWWLWyGOJ7BiAR3SP3/SUJIbs/VkCDg
	Baf34ZYLrwdTuMmhc6Wt4stTIcKDqD/IbSrNSipqZKdgGP7lVhVDtw3IsGF2ftrHjyf5TSfvd85
	6BsYXY8W9aO2pKgHAvu2/MXXEvDI9pQonEwswH2mj2D+nh+oDKIkT5PUUnup8NTLA6A==
X-Gm-Gg: AZFdTZenAPiRTBtXwwkeALAadvdHT5dFTjvCFPENnkCW1l2i5FRZDeSzTp1hUhAeLQo
	Zm75UOmsy77u9B2wTIoghAhQ2U/1uG8+Atxfh5e6E/krPWP73Yxtc7VnwsnT1R1kqcWFwLWN3Vp
	mPj0CMkmfW7aWx5eFNe8sg5QMm+xFvLTeCJvtEGCmrCgnv5cUFUNj2zQ/bUZ7L0R3POVo/L51Hj
	dEmRSEW2o5C6Wfm+9Q/Fbke9CKpwvhE99zDsat+NmECYoNqqftGk7Hu7uCA3WZN+qQK3lvW49pl
	u7TKUk2CDYaeE5JxQrlTsLI+IoPo1dDj4JW8gpps8s51lIY7X5w78SfyAGxRowAo9EHTsnHp1x9
	pmsHMwcB+QxrPayrMvqTRuesbvMsUPSkYq91bmlGq6bJ2q2ArxDm8Q9xuF6TMlwvib7V8q5EesY
	Gd4NtOfrt5FKxKHWJuRS9XcJ8=
X-Received: by 2002:a05:6a20:3d19:b0:424:9fc7:c5cc with SMTP id adf61e73a8af0-430ddf0a3f1mr27109148637.57.1798707933186;
        Thu, 31 Dec 2026 01:05:33 -0800 (PST)
X-Received: by 2002:a05:6a20:3d19:b0:424:9fc7:c5cc with SMTP id adf61e73a8af0-430ddf0a3f1mr27109125637.57.1798707932759;
        Thu, 31 Dec 2026 01:05:32 -0800 (PST)
Received: from QCOM-aGQu4IUr3Y.na.qualcomm.com ([114.94.8.21])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce472a28a66sm9952867a12.13.2026.12.31.01.05.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 01:05:32 -0800 (PST)
Date: Thu, 31 Dec 2026 17:05:27 +0800
From: Shawn Guo <shengchao.guo@oss.qualcomm.com>
To: Vinod Koul <vkoul@kernel.org>
Cc: Srinivas Kandagatla <srini@kernel.org>,
        Bard Liao <yung-chuan.liao@linux.intel.com>,
        Pierre-Louis Bossart <pierre-louis.bossart@linux.dev>,
        linux-sound@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org
Subject: Re: [PATCH] soundwire: qcom: Don't program port parameters that were
 never set
Message-ID: <azYa17VJMVmUAhR5@QCOM-aGQu4IUr3Y.na.qualcomm.com>
References: <20261216133836.242910-1-shengchao.guo@oss.qualcomm.com>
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
In-Reply-To: <20261216133836.242910-1-shengchao.guo@oss.qualcomm.com>
X-Proofpoint-GUID: 8QJqghpQJMRxp1LbI7nvu0GhaK1aqM2p
X-Authority-Analysis: v=2.4 cv=X+/Hu2Te c=1 sm=1 tr=0 ts=6b361ade cx=c_pps
 a=Qgeoaf8Lrialg5Z894R3/Q==:117 a=Uz3yg00KUFJ2y2WijEJ4bw==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=EUspDBNiAAAA:8 a=1vXn9F-OUproeNspORAA:9 a=CjuIK1q_8ugA:10
 a=x9snwWr2DeNwDh03kgHS:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjMxMDAzNiBTYWx0ZWRfX+bOfb5KKd6Xh
 WZKLNgbsU0KpdyDgaQVkrPYN2y98tuHjB1lRlEA0NpinZaI936EFT+NjmYBvNyFO5cLNKQFshDO
 4LsmGfdGG/g3+CXf8WiH1dKMFSuj2tBEtk9bo2OdpGNfg5i9f4t+yiZSY1XtdGkUrPoZkT0NGkg
 R1YMDUmAzBnxFXcEJWAJSl1qtXYYYiAXLHUU/xAgdW7r1qNkNzrLwH8PPa7aGg+OJoyZGZb7DwG
 JsDwmo44/bv9JRuK04/lR+BKY7PZjs3CbjiJfQ0GtaRUGReDWwrrdQxU2/C7zz4K4sg7x7oqzSN
 ZR+s78Na8xoLYMb7BJajMp8+7eH+whxcwaDOuZFxtjw+T7uQdZX4JKJjhJ4YudzSZ1KMCLJcNf4
 qTs3/T5abvBL0xhif0rJP7wR/ViDFmCtU+JBRpIcqmMudQWalp/xv48pqh7MzmJBYZXxXvS27iF
 Shl4YewP52vl9I7+m3g==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjMxMDAzNiBTYWx0ZWRfXwqsdrlsnZHjE
 qQoLUfwnAR83ULUYJqnP4HKZn6DWUs0or3zntJXAXM5CuH65eRsueQEyQ/bSgZWQyVyH5SBO5V/
 5yGDsqNgU9iVCGma5GC31uh5dXTe7Tg=
X-Proofpoint-ORIG-GUID: 8QJqghpQJMRxp1LbI7nvu0GhaK1aqM2p
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-31_02,2026-12-30_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 clxscore=1015 malwarescore=0 phishscore=0 lowpriorityscore=0
 bulkscore=0 priorityscore=1501 adultscore=0 suspectscore=0 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612310036

On Wed, Dec 16, 2026 at 09:38:36PM +0800, Shawn Guo wrote:
> qcom_swrm_compute_params() only fills the port parameters of a master
> port whose word length is set in the device tree, but
> qcom_swrm_port_params() programs them for every port. For the other
> ports, it writes bps - 1, i.e. 0xffffffff, to SWRM_DPn_BLOCK_CTRL_1() of
> port 0, which is the register 0x100 below the block of port 1: 0x102c on
> v2.0 controllers.
> 
> On X1E80100, only 2 of the 13 ports of each WSA controller have a word
> length, so this write happens on every speaker stream. Since commit
> 55207a5b6959 ("soundwire: qcom: add multi-master support"), it also
> triggers:
> 
>   WARNING: qcom.c:1234 at qcom_swrm_port_target+0x70/0x88 [soundwire_qcom]
> 
> No other effect has been observed.
> 
> Skip the ports whose parameters were never filled, which have port
> number 0.
> 
> Fixes: 128eaf937adb ("soundwire: qcom: add support to missing transport params")
> Signed-off-by: Shawn Guo <shengchao.guo@oss.qualcomm.com>

Please disregard this patch, as Srini's commit c447280e4d58 ("soundwire:
qcom: always set master port_params.num") addressed the same problem.

Shawn

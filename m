Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796027604;
	b=mtT786hjjOpS7cKZkNCUEaLtGbgnBTe50sev6sBaMZJRBW3XQLd2AOccES06h6stHQwe
	 +CUR/yYDXuxgy+jyBSNvkhCqAOdZe1e7ItO48lgKSoXgoyNKM1iwgM9mUBOImLQnBK3+8
	 Bzb3tY8VhHQb3Lksg+YF5yTyljbO0ixguHdhgtf35tZfG6Z1RGHp1H+sds6GQmfGbJwJA
	 M2XmWquKenQ/v12Jle3mwkEV8Ec4QUMzbIaMFoCIndxuR/Ux8RMJpxaLh42wtFFmKBrwR
	 lBqFPSRh69Mb6yWvjkyXg6Kyy+eEJpy7zUJnr93nUPeVlEbQi3odWKhVPaMn/Px/hJg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796027604;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=UQRmY+bqHYx5k8wj/XJgE6PbRRor6UQT8vTzHmPNNTY=;
	b=LEf36PY0tGBaMllPb1sgbpvLdrokVsGgmGeMVa9BPzEslaGBTHwJGylslKIJrjwj8F1D
	 deiMw046BRt4B5LUVWaFdoeG51diqmDQyhlAkURqmEwR36viKGFvknOZWndbWdgWncgwP
	 IT71uij+SvZN0J+dICMvDEW84RD5FOqHcoPfJCWxf4l2G1zSA04d+FRunosu5Ma3Uhbo4
	 zQm0ML30Z9hs+wRWzILs2Ow1XlXR4gBzst4zec3sc8CErw75coLVJ3VbsFZj7pG8sGxuQ
	 jdR5lGcREzQRrMBOzZshjGHDUNAwQb9Jqieu5FxkzBMebcpqui/2cQvnErhqPzaFDTQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=FqLAgdbn;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="X/CNnpEg";
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 720E4606A68D
	for <linux-sound@vger.kernel.org>; Mon, 30 Nov 2026 08:33:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 720E4606A68D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=FqLAgdbn;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=X/CNnpEg
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AU5GhbW787200
	for <linux-sound@vger.kernel.org>; Mon, 30 Nov 2026 08:33:15 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	UQRmY+bqHYx5k8wj/XJgE6PbRRor6UQT8vTzHmPNNTY=; b=FqLAgdbna0QOnsbk
	ZJpw2L3K53AsMQCH9OttZvTF4kKL2fG+vKRQf6txqWbmfzdTnYaWlQYnpocdHj9L
	/b1TQAujwQcEkysBm8TrkMeBEz1/cKXDDKJJvlP6GfgnfpgtNrvMhrvjPfU6NCxt
	gDc9vwTKd5RArtM2RjsPHatfdmidMELVQ3gdC13A6I2HBTkok75obpNU5mxNkyzp
	bHJKVi1q/PGKiaVWzHO7SAw3G93NwGUv+C47CMAiKd6MttJEX4+xKrMPUYiY928t
	fQ29zzX78vR08zDpVia+KHo9tcUpo98IEpWHEIwEgC26od6RVaGpAySU3Uy0bNIM
	sZqvoQ==
Received: from mail-qv1-f71.google.com (mail-qv1-f71.google.com [209.85.219.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j7r89d8bk-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-sound@vger.kernel.org>; Mon, 30 Nov 2026 08:33:15 +0000 (GMT)
Received: by mail-qv1-f71.google.com with SMTP id 6a1803df08f44-92137a5944fso13231866d6.3
        for <linux-sound@vger.kernel.org>; Mon, 30 Nov 2026 00:33:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796027595; x=1796632395; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=UQRmY+bqHYx5k8wj/XJgE6PbRRor6UQT8vTzHmPNNTY=;
        b=X/CNnpEghhbEOziBRebSTnuzI70YBz1Pp2t8bVhvQdtyKs1SHOFL47MTaqLrXzyTeO
         Hkh1ogfeUiPI2JBKTrPLMW6TwLMeJk295n4BKekCqEaqrLckjMY1cSjeoAb0zxV4pylh
         HnZ4W0kzzKENG8E7bQ/uvnpG8sqXn+qUo1v5YL4vU9r4vzm2fSD0yf6dH61m95H5voil
         xmhoZQLuEfEAvxGr0Rah7EgBdwI5pGBfFqaGeh9FXWr3m+JG9ZLytIZS5zDotvP0qNZ4
         2YOTyVDSuL/IYEHVZi6LOAD3k40C/GpsB1xILe/uaidyzWfPh+WpKTTPZV6nW2/4orUT
         xOdg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796027595; x=1796632395;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=UQRmY+bqHYx5k8wj/XJgE6PbRRor6UQT8vTzHmPNNTY=;
        b=fC8NwDGa1z41IN8IchrMkdiV+ymJERkUYiwKI8l8saLXNCQQIN6q8Q7rxRiKvW+oSL
         IThDdzqXYhrm+7UP5b9nm4fp1ArkUM6xXINyHc6vuoc6IPm8o4Efcw4aVq9BH0JAVHyG
         Vc1yoI1/VgUK1Wv4fzXUjEAUYzT918LGw7kivAgHepadhwZvHrOxIlSrcwWOCyFu5eX/
         GfSvyDcURGA2AWY4MDbBZyoNyz9IXS/ENCmztsQRpX/euYfhQMYWLoE8XQQsPK2iayrg
         ofa/+/w/mI1k7vL8sbPx+1KwnpFtUQfdrW7NYDWucCeFHIkEaE1HGbEKHEMY/KOPxD4+
         X2jg==
X-Gm-Message-State: APuU4Z+edH/C0Bp8sN6fLQqwJ+4nJCR+l44ZJvX5N0puYSV29ah5EBDp
	ssMG0veJ5U0xuPjlHluKPCw/plgdea/KrJ5fVEptGILHtyqJnyxLJ3uo9WWMcgtrY1xXV4U7o3i
	nfzjECMkJaJlAl6mN0xZK1wt4wnrcFl3ZVpWjzQ0i9XZ+HBKo3/jBBSirei3MP+lP+Q==
X-Gm-Gg: AZFdTZeOzgXbQK7yyGjRcAtp7TwwBclsRd2y8nHBsQP2lAezv4HmaRZgrJizmHWH9c6
	VrhjNS4GD+haky9MUu/dyX/hbJG5OGi6AIw6dnYB9lvvuxdRxaz3LzRRgz0hf52PjsTwXGjmfPd
	QSQydUJUoJ8GaI/jRQzGXcnr9/Qp9h/FTnO1Z9ifFCM7sM6HgaQgOzHZD7Xqg3z84hU5ayqseOo
	xm2R/bfhPHBWpWx9hnCWo+V6+LGH5iqigLJcHA1dbZ5CLMAAoY7Dv5Dpvr7MtIyI2aR64aFIqPs
	ywDKj+tg1031dMpaS/b4wTCT6l8sWg86fvH0HYkVZrZdYejBKb4TptNkTKr9K3Px+rrppSc9IMw
	koEy1C4SeYGTFJS6SfCovtEgxozJWQVlzZuL1OvewUVc7sEe18LBJ9k3X+KuKzSfxZ+fDJOQ=
X-Received: by 2002:a05:6214:459d:b0:921:342f:a951 with SMTP id 6a1803df08f44-921347740d7mr716116116d6.0.1796027594722;
        Mon, 30 Nov 2026 00:33:14 -0800 (PST)
X-Received: by 2002:a05:6214:459d:b0:921:342f:a951 with SMTP id 6a1803df08f44-921347740d7mr716115596d6.0.1796027594258;
        Mon, 30 Nov 2026 00:33:14 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6ba854bed08sm12120015a12.30.2026.11.30.00.33.11
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 30 Nov 2026 00:33:12 -0800 (PST)
Message-ID: <d9f1e9e5-b486-4649-95ac-0da198668690@oss.qualcomm.com>
Date: Mon, 30 Nov 2026 09:33:10 +0100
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
Subject: Re: [PATCH v2 1/2] soundwire: qcom: use the current PM macros
To: Gopi Chandra Sekhar Reddy Kanala <gopi.kanala@oss.qualcomm.com>,
        Srinivas Kandagatla <srini@kernel.org>, Vinod Koul <vkoul@kernel.org>,
        Bard Liao <yung-chuan.liao@linux.intel.com>,
        Pierre-Louis Bossart <pierre-louis.bossart@linux.dev>
Cc: linux-sound@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org
References: <20261130-qcom-swr-system-sleep-v2-0-4f65a868813d@oss.qualcomm.com>
 <20261130-qcom-swr-system-sleep-v2-1-4f65a868813d@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261130-qcom-swr-system-sleep-v2-1-4f65a868813d@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-ORIG-GUID: nrJEf2u3MPJXKylDLH7WtH9YtoigTgzR
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDAzMyBTYWx0ZWRfX/JRff3vFE1o6
 0liJK1vw1gizbzXzZ+I2ury2VzQENKq+/18a0sADS5YQYV8D/1yhmlmo0TjYWIjB/j9E/OHGJOZ
 NE1jKW/TEV43Puyjz7TbrnaNE7NkNs0=
X-Authority-Analysis: v=2.4 cv=Eedd0/mC c=1 sm=1 tr=0 ts=6b0d34cb cx=c_pps
 a=UgVkIMxJMSkC9lv97toC5g==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=EUspDBNiAAAA:8 a=FggZkaV7ZeVa9cP3ey0A:9 a=QEXdDO2ut3YA:10
 a=1HOtulTD9v-eNWfpl4qZ:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDAzMyBTYWx0ZWRfX8/wBOeUf23YY
 4rGlvLv8YZx1DWkYxBs6+cKbNwXbYKqG4MEfqF9kMh4C+Fn1VUR2bu/UlLPsg01//93CBz1fM4Q
 ZczLkBIkJDndO/daS9r7iMSZ+Ib0xR4R21uOPAvjxbJRIboPxXy93mCJ8wlNKQNAezN9YSGSxtK
 dIE2/wn4K2maCmtnvIH/wTj6/R8NC2YBhE3NgcEW0quXlL6+d7T3G/HyLWckg3Rc8kj12El3Z4y
 WfpZXqp94t1d5ESFXtuSsN1Qwfytw3AB6hZVgjokveRN+WhUvhxhwmruHK9SuQZUHMjamJINDOh
 Ll75Djca0LYYYkquuEetnsnoMLSHSEm+bOutL6bAkChNnYUtZoDHuHyQOyUKm0Tc9vAQ4ojf2ut
 e1CJrhlBRz0J3OLXPPEcr8enxh0+RXqyV1dCMMApITcflNuPt4IFd7NovAn+FzrRlLo3wRMwsyp
 fOim84EkFV1xDLD9Qpg==
X-Proofpoint-GUID: nrJEf2u3MPJXKylDLH7WtH9YtoigTgzR
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_02,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 impostorscore=0 bulkscore=0 lowpriorityscore=0
 phishscore=0 clxscore=1015 spamscore=0 suspectscore=0 malwarescore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2611300033

On 11/30/26 8:10 AM, Gopi Chandra Sekhar Reddy Kanala wrote:
> Switch from SET_RUNTIME_PM_OPS() to RUNTIME_PM_OPS() and pm_ptr(). The
> runtime PM callbacks are then always referenced, so they no longer need
> __maybe_unused, and the compiler still drops them when CONFIG_PM is
> disabled.
> 
> No functional change.
> 
> Signed-off-by: Gopi Chandra Sekhar Reddy Kanala <gopi.kanala@oss.qualcomm.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad

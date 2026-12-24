Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798095751;
	b=esVsD8ScyTc4d6oVOhBu0WGnD/PslW/7ujDHgP1cKWx9ZbYrrTKyzJefagaasxZZ+2xv
	 5BOGFy6TBnUltikXYrVvcOFlJr0pkcn1IJ8VeGFvNBeTZ2cEuS5s0s3viINUsE9cFxx1p
	 pReApKjulxL3jQdgdoDSMoPvbRnrM0FZpjNRXTrm/oygp6Ef7BSPFq/JcngG/qQSpCnZJ
	 xzHOKk9UfPrNTQO7fBU1MK2g3b4lpCiFFMifJWbPoWP0W6KRr7pTLM9BRHNM6asEQZitj
	 96+GJ72sIkaqoKkdl6iHPYPzNJmTBRPxCi26x0H1rGQDWNdoiJ3OF1fTLLOyHioTTUg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798095751;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=coxxx7IzNArFP9inD5AtmVNqzl4K8ctllwhHMRorqFM=;
	b=bjMaPdxfUaFIPvEmgVu70Q721MxxqXUYsqJS0VR8ulgxLkFKB45Thd4KzmXFeWMiNJS7
	 PMJQnjCtlbYnGsdAEImVIV87VOuKX1MZsWLfI3MtdsA8NgreFrtMdzpicuDtxGaCvD1kZ
	 Y63768LdGii9jHDNChyU62ZLXx4t5lr9SEa/8aSN25XBxkOMEro/VuJ+nDSrcbrdKrxvH
	 0XsMhQrQz4pEtlwXFNzXy8+90tH5dK70jJOUdSwTAP7x9hpmbFmGLxSybDOXe+Z6MPCV4
	 IeHo7Wzn5pcNNQl7LIbEjAiBsgp2XjqEqZZRhA9l9q3VJcR7JNbfXJB9vTra9qN+VTQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=OPUznZnc;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Nyg4H9Aq;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C9C60606A31F
	for <linux-sound@vger.kernel.org>; Thu, 24 Dec 2026 07:02:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C9C60606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=OPUznZnc;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Nyg4H9Aq
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BO5SI5s2769480
	for <linux-sound@vger.kernel.org>; Thu, 24 Dec 2026 07:02:30 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	coxxx7IzNArFP9inD5AtmVNqzl4K8ctllwhHMRorqFM=; b=OPUznZncr/lMqUqY
	Ngj1P/13lEORh1i+xIU2qv0pq/HzTsiqW/Ome+4Zx00kfExiQeF3R9bpQ4V/UoEY
	P6L8oFUGaPXh1PsV6R0E3Sne60rFK0ae2gfWlQMxgf0Suvu6rcC08cK9VQ9IBA6U
	inIIhHVNcAVWdL8OwH3qDNbEK9DseKF1SIuTHLxcRC0+P7qdQcQPE6/0XVDnZ6sC
	FHIjhleT2phOX2+yuRsAQrm9nsaRcYF1kdoOapKgPtNNqtnSl4uRjC1kcJWU29s4
	bQls8wVHLo1x3ZEbkzxApEOz/JUDjKK8weRm1NahlyQs1gnZrKP3awHAw0EJaFJp
	L86TdA==
Received: from mail-pj1-f70.google.com (mail-pj1-f70.google.com [209.85.216.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jrd4bu85j-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-sound@vger.kernel.org>; Thu, 24 Dec 2026 07:02:30 +0000 (GMT)
Received: by mail-pj1-f70.google.com with SMTP id 98e67ed59e1d1-3bc0ef5835eso460563a91.1
        for <linux-sound@vger.kernel.org>; Wed, 23 Dec 2026 23:02:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798095749; x=1798700549; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=coxxx7IzNArFP9inD5AtmVNqzl4K8ctllwhHMRorqFM=;
        b=Nyg4H9AqvbTHrz1jGzBlbI0bKx2jpdBArb/q/ellLQagWpAEXYL1QSkn97bbCkyZY/
         YWQ3w+8Pw7cTlVwbfv92TsueMBg64Yi8zWmun77TIYef9fDbbWhKXCXisS+LRtSW0xsB
         enDhuZUg6TAXm/OHSQFX4HzU+N4tns1RyO9pUBen0+mhV7jNBip6MPAV0xR8iDDtnvmv
         g5i6OvefiBwhsJqyEQTlqzgYA8EYixqHMf2QeIkGtVU5wKA+xNqmkN8xwdjuwETPpyof
         BjPYlZTEUcBFZaENnd8V2MPPq/anr9BiztJ9+TE2oYDfp2f6sUwPj87LnaYiGDOOWkFt
         tTmw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798095749; x=1798700549;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=coxxx7IzNArFP9inD5AtmVNqzl4K8ctllwhHMRorqFM=;
        b=B4R3F1siwUeAd6FCL6K95bu824JBsedrxzBV1fxNL6Q15Xn+y8wUPsxWeX0Kq4CjVX
         26/QPYjatmmlYhSKGEgvcn6/vbdt5wspeBhQqbc4fMxpDjnOYxWfzfvRyuhK4sIU5oeV
         2Lp4XCVBVdAgPj0GdmmtT94/3QfL9SkMa4kKaSLlmE4lP17fNJ6kkgY44EIRGoFJOLXj
         MgOuce/AcLts7a29kxNu5abFGTDuXZxn9tG2G0LxvXJx2hJdTW7ZUXXdUxfuKYlyXCcb
         Bhe7XA/o7f/Ele24ZnGClXJBGMoiBcRIHMlYeII4x5+QGZcewYPchUS7HtiEEFBiEBbz
         HKxA==
X-Forwarded-Encrypted: i=1; AL+hErFxDpGkwFh7u5CoaVi6fxrBmo2Inq+XhHhJLHVCI0Nj6ufMWWHI6n6gzN04ddGxHfuroS70x9hFB1FkYQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uEBlE2xCamQoZ69ZPTWBfssyZpPN2P4aC4gHmnK8o3c4d9lPkPF
	+L9VaaW4dfIitXoduFIhxSMyHszBQZZ42qHejdpc1dtRCsXbStooN3KLbuI+IP+SwhKa1fUYylJ
	VAaUIK9NWW4qXI617CNkMrgisvHmYHWYBsarrjyXnH4kCsXk4UXDEpG/AdxidP9pqAw==
X-Gm-Gg: AZFdTZeulhE+B14PkfpwEPHOZCCJqMoUpS9iiANpdr2aUnAqazFuvdyRlV5lIKKFgao
	na1hLHcKJBkOVdUfJmq/DM4tcwy4l/7sDUaCOK6k9VgxL9033SkrAZolfeICHbDZZF0tv42J9Qp
	nAK6jKFNyk3+6viq3riFKrGHUBANiL+Xt++n/kQqaG8ukryGkvJz6f7BHehAl9iHy8nc2djZhh3
	g23Gbj0ztdYj/lmU6dpLg9xLNg0sG6HOB9Wzw7lxN7E4fmLzEMQPwqv+tZt1uZtYvlI08rjYdOB
	sJc2lFodVwiMiIbcScSu6As6DGzG/Jlh/1YXKJVBinOaH7AVGWaSNf/PMMl4zg5+LU+1bRD3O3E
	90yt+OFePH9pAMWX5fx6jFM+8jF9dr4Rd+p0ncGL7K1B26nUuQUOmuYik7SfDHKjuE67LEMP/Yc
	rxU96RYBL41t7joQ==
X-Received: by 2002:a17:90b:3846:b0:3b5:29e:11a8 with SMTP id 98e67ed59e1d1-3bbbaebb50amr6728656a91.8.1798095749347;
        Wed, 23 Dec 2026 23:02:29 -0800 (PST)
X-Received: by 2002:a17:90b:3846:b0:3b5:29e:11a8 with SMTP id 98e67ed59e1d1-3bbbaebb50amr6728634a91.8.1798095748859;
        Wed, 23 Dec 2026 23:02:28 -0800 (PST)
Received: from hu-raviravi-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce41d08f7c0sm13001120a12.1.2026.12.23.23.02.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 23:02:28 -0800 (PST)
From: Ravi Hothi <ravi.hothi@oss.qualcomm.com>
Date: Thu, 24 Dec 2026 12:32:05 +0530
Subject: [PATCH 1/2] ASoC: dt-bindings: qcom,sm8250: Add Seca sound card
X-Mailing-List: linux-sound@vger.kernel.org
List-Id: <linux-sound.vger.kernel.org>
List-Post: <mailto:linux-sound@vger.kernel.org>
List-Help: <mailto:linux-sound+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sound+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sound+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sound+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261224-seca-sndcard-v1-1-5591d3c2f757@oss.qualcomm.com>
References: <20261224-seca-sndcard-v1-0-5591d3c2f757@oss.qualcomm.com>
In-Reply-To: <20261224-seca-sndcard-v1-0-5591d3c2f757@oss.qualcomm.com>
To: Srinivas Kandagatla <srini@kernel.org>,
        Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Jaroslav Kysela <perex@perex.cz>,
        Takashi Iwai <tiwai@suse.com>
Cc: linux-arm-msm@vger.kernel.org, linux-sound@vger.kernel.org,
        devicetree@vger.kernel.org, Ravi Hothi <ravi.hothi@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Proofpoint-ORIG-GUID: dR_U3o-RyLc5o2bitCpT7E0LkSWV2y2o
X-Proofpoint-GUID: dR_U3o-RyLc5o2bitCpT7E0LkSWV2y2o
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI0MDAyNyBTYWx0ZWRfX0I1OFckQ+65E
 JUFWNC2rbBp6j54Z/xZeUMiv10Cv+t7kiTHWqiE3YK4jq3ooqNg0BnqpaKFb+ZbZff8oxqngovG
 lQOxmMGh6LWB8MMX5BiTxsVdwr/CAjs=
X-Authority-Analysis: v=2.4 cv=ANQlMPdo c=1 sm=1 tr=0 ts=6b2cc386 cx=c_pps
 a=0uOsjrqzRL749jD1oC5vDA==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=EUspDBNiAAAA:8 a=Uv2ifwpYl8kaIgbjf0cA:9 a=QEXdDO2ut3YA:10 a=zgiPjhLxNE0A:10
 a=mQ_c8vxmzFEMiUWkPHU9:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI0MDAyNyBTYWx0ZWRfXxO/VjAEhEyQU
 iIJ80Lew3iYlNB6yG7ZEpDUZ41hE3KVqZ6mllTQb8Wnb3HalbeDA9gdBDWgqLKQvDF7a8gxCfJF
 eLxcavIOp2qKcYQcs+IKsu9LmOltK5Rzyb56eq0qNGJD4xwKd8krQeehPXNCuzAzaGo4UGy3w/u
 vBv1x+XAuNdEQC65yMK1GXHHQDXViEXWq5mCjsiyf9UmPK8A3G0w9UfOtkbVk+S3vpCFGNXqU4Z
 nFz40g3nBHQv954bq6GnKjWpyAc1Xltas9RjvlxEZQthEV9q8R7MtKlwOK6nO8iQ9ox2ByTAKm+
 WZGJqL0wxt/SXmLwZqyySUXy9SrSr0Ktqjsz2kiuuI32evAzg3/tOK5vDEWucYSJqCXwb0I7UV+
 e8rVKEt80WZgBv0OK76cakvctcadK8DqycySjR4Wx9UdHQheigXbGMDYykr65p2Yfb46bxAE+L7
 UevLiGXfOulywlsg26w==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-24_02,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 bulkscore=0 adultscore=0 malwarescore=0 phishscore=0
 suspectscore=0 clxscore=1015 priorityscore=1501 spamscore=0
 lowpriorityscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612240027

Document the bindings for the Qualcomm Seca sound card.

Seca is a derivative of Nord and uses the same audio configuration, so
the bindings are the same as for other newer Qualcomm ADSP sound cards.
Keep them in the existing qcom,sm8250.yaml file.

Signed-off-by: Ravi Hothi <ravi.hothi@oss.qualcomm.com>
---
 Documentation/devicetree/bindings/sound/qcom,sm8250.yaml | 1 +
 1 file changed, 1 insertion(+)

diff --git a/Documentation/devicetree/bindings/sound/qcom,sm8250.yaml b/Documentation/devicetree/bindings/sound/qcom,sm8250.yaml
index 2b8ee6220d23..e7dee87daf5f 100644
--- a/Documentation/devicetree/bindings/sound/qcom,sm8250.yaml
+++ b/Documentation/devicetree/bindings/sound/qcom,sm8250.yaml
@@ -60,6 +60,7 @@ properties:
           - qcom,sc8280xp-sndcard
           - qcom,sdm660-sndcard
           - qcom,sdm845-sndcard
+          - qcom,seca-sndcard
           - qcom,shikra-cqm-sndcard
           - qcom,shikra-cqs-sndcard
           - qcom,shikra-iqs-sndcard

-- 
2.34.1


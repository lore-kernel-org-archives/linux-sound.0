Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797345361;
	b=d86jmDd550tfrwS3uTbyMUv1qvslTv2QZdmRizDgK8vylzFUTEYtXcsIHA6Vhi4J/JAx
	 2RFESMn5ZDonfmmZVsw5gZ5g5+290Szt5TSiRoz+cxnIFCllPpwS+q9HULdBgp4jWJIj1
	 gkoYVa1snPQKxhLJoDqyYGSLaTo7egDk5cvzGIO//uBpTc5lKx0BziIWc328G487bIVk3
	 0aX11OqhEqtoVi3e0UJAphIL1H7RxXirmECi4MbUPoju96BOSFhsfoMbgiPiEMPMakQoE
	 Tgr0m//cnabAYXPsaliZQWRVJdSiFiLpWXjuc0zQ6ZKTwj8xba6BtOxWraDd57fezdQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797345361;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=LOEV3yI+uCPJZ2EMdkHwvNOdRZ7fKKOyWTAIf9YJPsc=;
	b=pFwCzF5V8HnJQILdYhY53obCoQLizEdLYvIZQJlr/+tXFoXJLZ4YW6c2TNfMQkEcynKj
	 XAlW7wqa2mWEj1MQ7a6ZI+xqVHgDEcjE3DYN3teL6nD11K6C/bQtA5cE8P4g6BOZ/eHYB
	 1ZoeJ7iuAz4tNncNnEsGm6YvfCcgc3FHbvEcyCuwgrRDD78tpnUJRx28wJo9pzbQNh17s
	 2b+CoetLGOEFvlrj+CRQql9i7wRFKv1Uw9w04MM49lbSaxJrl1hAE5Xwx4AqoHlI5f/Po
	 vc2CW55qyHRmU4xODOjeyTRjrp3eK+4FzWskUbr4/lQWB3gqGQVJ4Tv56e6OavN83fg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=kVdCWPfZ;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=MBcrKePR;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C4CAE606A31D
	for <linux-sound@vger.kernel.org>; Tue, 15 Dec 2026 14:36:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C4CAE606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=kVdCWPfZ;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=MBcrKePR
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFD1VV7351413
	for <linux-sound@vger.kernel.org>; Tue, 15 Dec 2026 14:36:00 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=LOEV3yI+uCPJZ2EMdkHwvNOd
	RZ7fKKOyWTAIf9YJPsc=; b=kVdCWPfZts3Ei5eqW+1D1+bgEBEwx4lAbQ9+cqDL
	MdxlmmR2Cd6QZ6O8rOtuwIXpH70BxYOSC0jl1x7P0ico8i5XjKarBoix26G1VSml
	Aqep5Nr0pinkqMmAGIhuhUb2i5wsy8KdIvLUp/Tlu0lEWTAbe5H1tzKqxww7LMry
	jkcKeNnh6oAusi73M9W1oKU1Z3AzgJT2jpZvDwLAtLRminkWb0UOK49KfCnerRz6
	Wvsm/ek7tfoqIveYzeOOkbCB1crlH26vVdhfTRN4XpqLIUtR+NGCtsd2o//eoOyA
	vWygGdDD1zBK6siW2P/9HsvBLbEtJoKPGsP+k8lnB4zYqg==
Received: from mail-dy1-f198.google.com (mail-dy1-f198.google.com [74.125.82.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjr6guuqf-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-sound@vger.kernel.org>; Tue, 15 Dec 2026 14:35:59 +0000 (GMT)
Received: by mail-dy1-f198.google.com with SMTP id 5a478bee46e88-30bcb065bfdso982516eec.0
        for <linux-sound@vger.kernel.org>; Tue, 15 Dec 2026 06:35:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797345359; x=1797950159; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=LOEV3yI+uCPJZ2EMdkHwvNOdRZ7fKKOyWTAIf9YJPsc=;
        b=MBcrKePR/a+VHGE0T9SQnlAlnw8bVfvCf8dwX2/cMbQoihhv6NVWpskwfbGD6JZ4Sc
         pivIbvMXlQTyzuoXhlmO8MldomIkpcPigoaTM0br6fkahXPTw4FyMz0UY4diQXIww+cm
         9LJUruhq0JI4JFt4FsCQotilzY9po8q2ACz38P1g5+TxSG0fHaGDNtL3gfoMwY0nkHei
         uaho+mY/b/HEokDuYmCJxK3RZCBH5k+eoFo3STwxNUrgwQFZdntnTOMda99VBdKwP5Vu
         2U54H9ZIIUQM2JMGfQj3xt0cnXIA2JuENOD+4hs22dmC4NK3NQdVfx3Nffzf94wpAdmj
         rNxA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797345359; x=1797950159;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=LOEV3yI+uCPJZ2EMdkHwvNOdRZ7fKKOyWTAIf9YJPsc=;
        b=1XzBkKSyByTIBoT7CeHP0hF0S6jztINhblw3eFC26qdwIEFMGxkyVwGQdbP5m0uxXL
         FHc67EpKtpOlj7gvMg02ACAqKbacWAzmGksP/ks9rO8zTi0BB46voExp5y8jtud4fxCY
         2XAHnBdVu24/9j8Yaqp/wmJqvOIm51LGQak1EAhMMsQcv5UCKf/wocyONz3KxSgjcNSZ
         6I5f2VOGPhy9O7XoJmlpM39wqQzgTJ17lX7GCA7d2vn4X0BdAn+Z4e6vz4o8xEeAm9yt
         FVoUx9HzlKCwEMqsPZBgJmz92IU3V9Y2iExW5lglMcf+UoHYu0L+Gp6F6efLL33q4jsN
         dnUQ==
X-Forwarded-Encrypted: i=1; AL+hErExc2ffglRN1p+mBvZ0qhSnbhkpeQSPTapRTqxujva+tGpI6+/sTApKVNfRzoGHporuTOalsRnCzJg7+w==@vger.kernel.org
X-Gm-Message-State: AB4q+uH/AtSfxbnc7O4dp4N4aVHhiFQu+0NJu3vpQG5wVCNlur+kL3Tn
	ARI4pPwMV1wH9JvwfGSQODg3nlU7EodvQGLkOh2+KCT+yJR6WUhF3qOSTfDA67GcJLjxx8cXIm3
	6wPaAdVg8rylqeQPpWPhRU0YNfaGIb6T2C9jTdjMdwpHvTaOsF71u7GOlDWMefvvpuI2lq5ugrg
	==
X-Gm-Gg: AZFdTZeXZMmEs2PrBkrU8LjeBnyR3mAxbJrWCbJOUgLaQcBhrk4eHgcqkMLhgLtlwWi
	bcstP0Ru9CNTtaOzdBl242aCDBSNaiG1GpvMt3xwdznUtBl6rCUM9tbjKpFKoprtmYlpBdE4qAM
	ar3YNETfNlpGGNvwcGL/S0wrx8bPlZRA7CsxyA6VDM1CVHygpOy66xCzpe2n1cJkt6ndrwjJWl0
	RuCQ6IYNgd5CAWVuNg+vQYE5wA4vusKPOkwFKk7XelkSiuoYYkqB5JS+caf9KTEb9+YKsaMFUtt
	YVZ+4GTcqrJgbELokeOQJGvseMs3gTyjVWehDQwJuMZrCT/ytLX0z4cA2xd2ztB/9e4526w469V
	MAXMnRqHyM6g70gAwXSZ1NKK8LBQZOCR9aePfKJmGZPe766b8KXIR6QbkSN1G50EOogN3rua8D/
	Ed5l/FQoF5AmzegCJv6WPM4gf2vA==
X-Received: by 2002:a05:7300:a14c:b0:386:cef4:1ffc with SMTP id 5a478bee46e88-38a40adf81dmr3141142eec.12.1797345359221;
        Tue, 15 Dec 2026 06:35:59 -0800 (PST)
X-Received: by 2002:a05:7300:a14c:b0:386:cef4:1ffc with SMTP id 5a478bee46e88-38a40adf81dmr3141105eec.12.1797345358641;
        Tue, 15 Dec 2026 06:35:58 -0800 (PST)
Received: from QCOM-aGQu4IUr3Y (i-global052.qualcomm.com. [199.106.103.52])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a4d8e370csm1468809eec.24.2026.12.15.06.35.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 06:35:58 -0800 (PST)
Date: Tue, 15 Dec 2026 22:35:52 +0800
From: Shawn Guo <shengchao.guo@oss.qualcomm.com>
To: Ajay Kumar Nandam <ajay.nandam@oss.qualcomm.com>
Cc: Srinivas Kandagatla <srini@kernel.org>, Mark Brown <broonie@kernel.org>,
        Liam Girdwood <lgirdwood@gmail.com>, Jaroslav Kysela <perex@perex.cz>,
        Takashi Iwai <tiwai@suse.com>,
        Mohit Sharma <mohit.sharma@oss.qualcomm.com>,
        Prasad Kumpatla <prasad.kumpatla@oss.qualcomm.com>,
        linux-sound@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 0/3] ASoC: qcom: qdsp6: Fix audio after an ADSP restart
Message-ID: <ayFQSIv1pLs-vYTe@QCOM-aGQu4IUr3Y>
References: <20261130075333.43354-1-shengchao.guo@oss.qualcomm.com>
 <e6afc75e-c599-412f-890c-649049abcf32@oss.qualcomm.com>
 <ax-JWLN5Dc_jIU6l@QCOM-aGQu4IUr3Y>
 <72f07481-fa66-4404-bf8f-4b1d40e9315e@oss.qualcomm.com>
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
In-Reply-To: <72f07481-fa66-4404-bf8f-4b1d40e9315e@oss.qualcomm.com>
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA1OCBTYWx0ZWRfX1Ch7pkeeIYMz
 O5nKq1iMwz6dMcdJDrqb0XG8GzwJ3Fn6pak15XhBUCavU0pehiVoyYVgfzuPOus5mR91haR8IR1
 1hQtp/T99h6lnKugviKgVNmZ3X/lqM8=
X-Proofpoint-ORIG-GUID: bTQSHQDilinJvJKZ9hvSN5YLUongK1wB
X-Proofpoint-GUID: bTQSHQDilinJvJKZ9hvSN5YLUongK1wB
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA1OCBTYWx0ZWRfX5KVisKtxJT/O
 ETDItWq/k3NKACuUB45AjvGXRuO5cTNiSx1Fcm9Xv2EExIerS32nW6SwTDNFmQ7e0R9IKniPOU7
 tQY3FQ3NKIbQJaWj8tl/5P54X0lkBS4YXySLFMGEE53yErseoebOOT47XAn5sVvJUL5h3CyhikG
 MWrxs7Kg4qNc84K2wr/EedoJhHThFJpRqZpijFLAPio5KwF/o7qHtbON9SimeChskFWNjnh7BSb
 D0QHnlzAb51yHc2gXWPEYCQpWNmb6sYno2TRyMHKBb0p+QODgKMbPMDbRGoG4wSw/IOBw9bm1+P
 tOo2WUahW6aMv70bcKlrvG+xRCzjhVfgYT2EnUMtCJHBQSsaocFdH8QlRDGbArPJ8niq5AHLy5d
 4X6TMVP4xhmuzSLnbJVyc6yh4OV58ICRvx/Zod9mCcTEw38R7s363CjMdWmcHiY+MjoT/SuInO+
 UtnwqIKOllIWIgIsVVQ==
X-Authority-Analysis: v=2.4 cv=QsbLTlyd c=1 sm=1 tr=0 ts=6b21504f cx=c_pps
 a=wEP8DlPgTf/vqF+yE6f9lg==:117 a=b9+bayejhc3NMeqCNyeLQQ==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=F6Esq1VOtc7NinodXdAA:9 a=CjuIK1q_8ugA:10 a=bBxd6f-gb0O0v-kibOvt:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 clxscore=1015 malwarescore=0 phishscore=0 bulkscore=0
 priorityscore=1501 spamscore=0 adultscore=0 impostorscore=0
 lowpriorityscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612150058

On Mon, Dec 14, 2026 at 10:33:25PM +0530, Ajay Kumar Nandam wrote:

[...]

> With your three patches, Mohit's GPR callback-registration fix and the
> SoundWire recovery changes, I've validated four consecutive ADSP restarts on
> Glymur CRD using next-20261209. Playback passed 20/20 attempts and capture
> worked.

Thanks for the testing, Ajay! I appreciated it!

Would you leave a Test-by then?

Shawn

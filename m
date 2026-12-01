Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796126807;
	b=qASes1iucZ30u3fw/d2NarbPv/gePlT6S3mASy5ZtlbvHTV6t2Ra4aJPcZCDen47Qg+o
	 6Nz4FL/FUTApXiI8NsdaK+Zy7ZAcI3J28ErDnzkZie4pk8+Oe0QPxI0av++ecBZplNpf+
	 LF467FB/AWDJCaxAESPHax82IDD9fWmmxBRwU7hHKMYsrcenAtxwp7OwavvFQmdWeGIjJ
	 JwlHR9WYaWaFXz3NfGWvqpy0F7fxWH46KChvA4YBhVAGAeLzuXY6YPbO10aDX2M24T1K4
	 8l1zZJq9cWrbqF7Zh2Hofy6eokV8EyJ8EiZjB7Ascv5xi0GG0btLOBW2rjz3UIg6hQA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796126807;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=Me+o5eqemxO5yoLsNWAJQITZZmJQAinb/OR6g3UUuWA=;
	b=tHlN7h8jJcHr/XPydxWHYHvV8L5++OpH9nDjPbnUlluW0iFDKGtGZeYZA9ImF4ia5a3D
	 5015ivrODogapD+UH9yDZ2dEMkJ3joGGaq8hPWuwgejTW4ef/jEXrN9dorH7SzfHUoK1L
	 UeL+tsgQWg+tUaUGbucKVUBiWeqEgUyeks9HMtgSTAStaAW+5rjfLUWfToMZbHvdJ0qMf
	 CHzUN10xkMn/2vuonDHtmMMmEuNalwDXRuM0Y/r3r2zTtNgefU9z/g5SdcbM4yglqgXXx
	 KVgYSN9cqebRFlz7Zm+iIQ+JheJSMUjr19yxeJcDkYw/8tMyaIYTmN1e5VLivBVYoXg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=l4lWRbrh;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=kv9RLVNv;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2F75A606A690
	for <linux-sound@vger.kernel.org>; Tue,  1 Dec 2026 12:06:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2F75A606A690
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=l4lWRbrh;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=kv9RLVNv
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B1AsNnQ3716604
	for <linux-sound@vger.kernel.org>; Tue, 1 Dec 2026 12:06:46 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	Me+o5eqemxO5yoLsNWAJQITZZmJQAinb/OR6g3UUuWA=; b=l4lWRbrhRgqjazuM
	DdIsOQXKeZgoqMwOLUU3kk9IvVYLk1myM+FR+Jo8gf3cBqI+BQpaAeOlFQM1ShMw
	f+vL/xSac7RZwVlLEfsHG/yCLKJ0PEB7GvG9WnaNB5cnU2bTF2Ah7SdBThgUWwXa
	YWRyynx3MMkcvBuQlt9Zwx35O0DjAZlGACaJWrd9YQDS9TZ5FWV+Nb7zV+Od2myV
	SfHEjYdgyM2/Z8QGdHVxDA2y/1ugNpBvjFRI+0W4IQuqzvwFmv8093wRoFu+YKKa
	Er2NN9j5jzcKrDnHFKBQqHQFM/GxcnPjPm5+yBw37iAkhkm+DvORpAi4GV68dEJt
	7ZWEnA==
Received: from mail-yw1-f197.google.com (mail-yw1-f197.google.com [209.85.128.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9vw788x3-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-sound@vger.kernel.org>; Tue, 01 Dec 2026 12:06:46 +0000 (GMT)
Received: by mail-yw1-f197.google.com with SMTP id 00721157ae682-8b3030bd581so160811707b3.3
        for <linux-sound@vger.kernel.org>; Tue, 01 Dec 2026 04:06:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796126805; x=1796731605; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Me+o5eqemxO5yoLsNWAJQITZZmJQAinb/OR6g3UUuWA=;
        b=kv9RLVNvIFhzWrJV+QAMwHTnHPRaX0xpmm6xyEirCxxMF7eWa3MoVVa0iAcM7GsWhX
         U/8MDS7dcNPKZ7bcYLMP3Bux4VRovFv+QXc77dcfY8yLUCdMhbmXV9UZV61v4aV/H8aH
         ouWsx9//99/aCgLrcMGalnCKhyPfkZqM/LhcDk9wJ424L3OJX0R8D4TKmOsowL0e9mQX
         UqJDKbTQkcPJe5GwRpyrhPc5jtK3zHcNU7wAICTQkAQvXTq/kS+56hFeiEbgHh8uAULV
         nvziC2D/SAlvhV7T84cAq3weh/fBXOgapPSwXVjVvO6yXHXxy7FqRVXDRTr0X1Ud52Tk
         Cc4Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796126805; x=1796731605;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Me+o5eqemxO5yoLsNWAJQITZZmJQAinb/OR6g3UUuWA=;
        b=K4kjqJ2enNVJivtFLBCWrPfy35Ybw1jMfgFcdUOhYXE+ooN3qCrcedr88D77t0qQr4
         +vpVtL+6gcHymUiwPMyaapLs+/0JOMlEIOSLA1GQsH0NPtO0Aku1EkqsDxi7pLdqP5bj
         ANdLFgCcI4eELv7xxsRGTn4zJ/Ct45JmFbF0Ig4e+X823bGb1ibhCNDd2sFlsPnEKJRY
         PM/KeqjpFljHnEQG9hlWBuOeQg3b5urrWi1jxa6ImBO0tWrrjrJ3LCxXRJnCFbJlQBlg
         y4DRTdWojkY9ii/Rbaj27Y2MD5EwmPEv5x61vBhUUO0gclZ7Ih2C5jWetUiUc8vyvNJa
         HYNg==
X-Forwarded-Encrypted: i=1; AL+hErFeHsZiECJm3+PRmFV+uAVxowg5N1uzdD3qtq1RaWpc25TeRxTIJeaw14FODPJUEqHcuI0XAKjm70ZWIw==@vger.kernel.org
X-Gm-Message-State: APuU4Z/XrMqslQKrkLj8/AFmFzYez6fBAgRER17XrnANDgzROoU47cD5
	FIRn3IZpzf0rNCwx1By3vccWAP/vQRFkiaEU+Zkt/CY32UhACksRvaOZJNmCqXNXXMQjF5R9kOd
	LaiR56XPxKCk2Io7cNcbvTndufktLkEqjGFGqI33XBphtkU1g27X6Y3jYjUPHZEO7OA==
X-Gm-Gg: AZFdTZe3snBz8MJjL3Fza5YK3zba+VwCgBDfSTDKpQNH8zlNrKMPP/84aW0SWfpiXOX
	6DDX5VUki+vzjlediYIt4wxZGqixJBkQcfVAy9TuWl65dKFN1UJmXm3oFAlkP+eInVWZSutdjvH
	7cUSL06vW6S5NwN9CJPJ20zZ0zzwbc9pS85ri3vW0wMrTXYjdDpzc9buWcwPJC+uSpC5+mPHK49
	iQXIk1XUpfV/KQU1EBO4RgqR/vxjXnkYx9pjvzV3M1ZILiXAONsp7E4Nc2XJcaGduNHBMNT4OsT
	dgl0w01/9kbk775x0noWlzDnWDrwCsYujmE+d/n//fpcF2Sn7UOAWYIa2B69tDgZ+AosU7iNwdk
	z4tsb2SC8WW0Ehhytoy/MEoM0efrcAxKxpFVJjtGC7HKoYuu3YWIPmdbEuq0p27AWnda4bKurx/
	5E
X-Received: by 2002:a05:690c:dd2:b0:8b5:bc5c:4f8f with SMTP id 00721157ae682-8b5bc5c51efmr28620167b3.48.1796126805500;
        Tue, 01 Dec 2026 04:06:45 -0800 (PST)
X-Received: by 2002:a05:690c:dd2:b0:8b5:bc5c:4f8f with SMTP id 00721157ae682-8b5bc5c51efmr28620017b3.48.1796126805067;
        Tue, 01 Dec 2026 04:06:45 -0800 (PST)
Received: from [192.168.68.120] ([5.133.47.210])
        by smtp.googlemail.com with ESMTPSA id ffacd0b85a97d-4ab69bf61e8sm73187904f8f.11.2026.12.01.04.06.43
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 01 Dec 2026 04:06:44 -0800 (PST)
Message-ID: <e10d380d-8d05-41a7-a369-092cee4388ac@oss.qualcomm.com>
Date: Tue, 1 Dec 2026 12:06:43 +0000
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
Subject: Re: [PATCH v3 00/24] ASoC: qcom: AudioReach Active speaker protection
 for WSA88xx
To: Mark Brown <broonie@kernel.org>
Cc: Ravi Hothi <quic_rhothi@quicinc.com>, Jaroslav Kysela <perex@perex.cz>,
        Liam Girdwood <lgirdwood@gmail.com>, Takashi Iwai <tiwai@suse.com>,
        Pierre-Louis Bossart <pierre-louis.bossart@linux.dev>,
        Kuninori Morimoto <kuninori.morimoto.gx@renesas.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Abel Vesa <abel.vesa@linaro.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley
 <conor+dt@kernel.org>, linux-sound@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        alsa-devel@alsa-project.org, linux-kernel@vger.kernel.org
References: <20261130212258.7376-1-srinivas.kandagatla@oss.qualcomm.com>
 <7e0e812e-6e57-4fcd-afbf-a3938407a8f3@sirena.org.uk>
From: Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>
Content-Language: en-US
In-Reply-To: <7e0e812e-6e57-4fcd-afbf-a3938407a8f3@sirena.org.uk>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDA0OCBTYWx0ZWRfX2t4YagsQhqsO
 KN/LSmTpSIg+v0METibrjRpodoKggaRvqs7qutsYDjngRjLyIjdcIWqLIM/6Vk9o/zx+hIRU4N6
 9CF8pY49aNcpS25NyyMlPvtE59O4LKCJKui1A6IAVqVJ7azmqoI/vtIkFxcPC0aimT4mzTAXqip
 mZNxTL7b0LvUvbBQnT3XM0OVv4mPRaoourp2g/M9QHZJ7qDafeXZAViTSWr3WY4o7HSycZZKA5t
 n2xOTP8HIhl2Glc5qB6xac00/sItmULwPdMBcC1mc05VnGZMNltc2f0qjd0MQT1EOtuJeBwxfDB
 YVHMBIFiDlPHpKAfWRHgEoKKAOMFTYtGqLIpS9qR0XDOWMlK/MqvVawLtACHi+MlnGbFY36cuVs
 Ksj0hxisQjTocYXLr3Ck4tf/BXx/h2+LIRqkioxgiF++7W8EZiYx9CvY/EpmsEirewHudn+awxe
 pTj8uYM0outJKkT2PIQ==
X-Proofpoint-ORIG-GUID: -gP9ZT363y9VAdapzDS_lmZ_uBmwN44M
X-Proofpoint-GUID: -gP9ZT363y9VAdapzDS_lmZ_uBmwN44M
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDA0OCBTYWx0ZWRfX58WUIYxp5yXQ
 nCOTjPbhoelOAnwAjv5ivTqZltPtlnmSxnhWBSZGrO5eRybT1AjqOlpBwrxcUcwXFZKReqDWbA1
 ujLv2Sk3IFWAhFq+aym5CLjr+e3DFCM=
X-Authority-Analysis: v=2.4 cv=AItH9idw c=1 sm=1 tr=0 ts=6b0eb856 cx=c_pps
 a=0mLRTIufkjop4KoA/9S1MA==:117 a=ZsC4DHZuhs/kKio7QBcDoQ==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=tgImvmuW8_RmQlDDFqEA:9 a=QEXdDO2ut3YA:10 a=WgItmB6HBUc_1uVUp3mg:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_02,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 adultscore=0 lowpriorityscore=0 spamscore=0 suspectscore=0
 malwarescore=0 phishscore=0 priorityscore=1501 bulkscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612010048

On 12/1/26 12:04 PM, Mark Brown wrote:
> On Mon, Nov 30, 2026 at 09:22:34PM +0000, Srinivas Kandagatla wrote:
>> This series adds DSP Active speaker protection (SP) for WSA88xx speakers on
>> Qualcomm AudioReach platforms. It was tested on the Lenovo ThinkPad T14s
>> Gen 6 (2x WSA8845), T14s Gen 7 (2x WSA8845) and the Glymur CRD (4x WSA8845).
> 
> This doesn't apply against current code, please check and resend.
Will send now.
--srini


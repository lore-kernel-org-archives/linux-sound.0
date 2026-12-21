Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797848294;
	b=R6BLHhFTuYcxq28XlGVYQS4ngnhT9BDQs2JMBIK0MLTnJbH04L7/zB0Su35iWnvi62AW
	 seWuOxPDMLtTaGHCPlReWSQa2EZHOLwHy15xiK7bExCtftXvag4FpRYjACEL9+j2KdWGg
	 J+TkhPFnxfFdIfsIIjkkxNlqQRu7Vd4BuEiu4xVyaFDcsGCTGoJmELoOGHeklHjoAN1YC
	 L0WM4O0sYk4b8xa+mYINGYT7iX7J5+ienu8m5DDwRi2W+DGFbSWfQK9HaljqhbDmZzhXu
	 pnm1S5zaHEp5EOc3XD917PKmyQ/acyHdTxMLjWMXgMuiybkLMOXHXKXVF+QzIVQBPkw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797848294;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=tU+qpIEmdthNP4ExBVx/B6h0PJ0QkGCGVBCAQQRXLkw=;
	b=ueiF6gu8SsDmac5p/0/KM2Cy6xNXtYXfrnis2b6JBlV5y3USqx/133G0LDvE4A4L1O1b
	 s77WGVaqYTOlQw1Ks5BO0atgIk/rDHailccKY8zH9+VM6bf1i7B8vcWTdoGTuxOPMcNl0
	 Moa4Itp+T3jEmkuszZNiE26bHWbx0UJAY9xuNJYqy3t2oHNPZWmtQxSp2o/inrnrhr0A6
	 zqVVa65LJc5CSikRZqaL1qhdTGL6WZbdWDsHQpSDFZNhhT/BJ3B3EybxwGTsLFuoWFTZR
	 Eimyd5d/SwoPQyHKRq9WjZYWHFPw9d7dYXhf+kxA9iCsisfjDXud0L95rx9trzZZxUg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=kfVb43tW;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=a7nGVQkb;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 855EE606A332
	for <linux-sound@vger.kernel.org>; Mon, 21 Dec 2026 10:18:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 855EE606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=kfVb43tW;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=a7nGVQkb
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BL9nwus3837525
	for <linux-sound@vger.kernel.org>; Mon, 21 Dec 2026 10:18:12 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	tU+qpIEmdthNP4ExBVx/B6h0PJ0QkGCGVBCAQQRXLkw=; b=kfVb43tW6/41qmHU
	J73xYrlou8np01sAmG8/gpgBmwlopO+OPIe39VkBvA/xZbjDeJHj0OuDNocrRu1d
	9tDSKqI+wINOC/LrZy15qH3Z7ks50n6uMt3J9H/88aYACcG+7h5jG+r31fH0ViKL
	XgJw7d71J6zQcasIAspkBToZ6nN4Z7mrPbkFuqwvhs9yz9ZpK2qPxoMYN33ByrwW
	NXdyr1P/9ZcvOS91i8OX3W9dm68AGpIuL7iOMjCLtN7ZgboN9GTfHteMZgQ3qPv2
	T9muWSmgEmYxVQmPpsX5DQ3EndMSo+c8RLB4lqu3ljwPnp1HuAMtSCmUjOPxcL/k
	7dNneg==
Received: from mail-qv1-f72.google.com (mail-qv1-f72.google.com [209.85.219.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jpxg6rvsa-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-sound@vger.kernel.org>; Mon, 21 Dec 2026 10:18:12 +0000 (GMT)
Received: by mail-qv1-f72.google.com with SMTP id 6a1803df08f44-9241fd76469so2817636d6.0
        for <linux-sound@vger.kernel.org>; Mon, 21 Dec 2026 02:18:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797848292; x=1798453092; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=tU+qpIEmdthNP4ExBVx/B6h0PJ0QkGCGVBCAQQRXLkw=;
        b=a7nGVQkbN2c6Pi+C2G70wp6Op6RAj9QkUC+gV35OxA8MB3EW2SB0GLBIGSkH2YvZA/
         EnF1L6AWHldQkDwgReHUhXWeAl2b8awDo3ctrHV8NYTjNUpCQEhhOShvyN4quxHZDsra
         kSqQcLYgzmg034+0hs/5IyRi8KXiJFK55deQu1kKkmemriBT5e2L7u8L19zKwhzhGKN6
         LPPvMtO3AkYe+ZlpU2G751zvTtvd7dZwWoLAG3d5sFS+AOOZWtNyrX+JEegf2ZfXrWoX
         rf17Odiu8K+cTIeraUmXOd+IC8iqElGafyIk6fr8g7G9AkFxtwG4XrPI9gOyFiAbq2GX
         oAUA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797848292; x=1798453092;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=tU+qpIEmdthNP4ExBVx/B6h0PJ0QkGCGVBCAQQRXLkw=;
        b=NHK9lkf9ecG6TkG3Buo7Z4ZMf2/F790+lFv+hEOhCG7gFj4Kesm4VIq6sCq1U8fKV6
         ozEZBdLIEx9n8S/vIHV92KnChEr+I/5CavvJ/u0durscLV0/rxhwpviS2A9wZa5CR62f
         MnMwF7g65zQj4D7fY5M1SCwr7Tw82XC3KhlTK9CtqkGdJKdjPlIr0nu0YQWoJ25Y7n3f
         h7pGTgNYqpQIREnp1ZYqQRg3FkPvEvMzuazmHDxtEo+NA1yn0yN3m6cE2CwHPq5l1lYg
         y5t+ZiLDqxbxQIvFl3LdGXu9OoUq9MWOMf816nfFdqnaaBC1o+kKQ1DmNq7JraMCS1fr
         Z0Ug==
X-Forwarded-Encrypted: i=1; AL+hErHHOTiO8XKUaftxqJMGsexda+WaOUyDvk0aptA011CrfGQFmpq5mr3/gDoGR2D1njEmuxuHjMNkZ9bRdA==@vger.kernel.org
X-Gm-Message-State: AB4q+uHJI6fGi4x+zY7Z92yAL3r2ju5ofXFcaBkWtedfdUyn3r4BE2+J
	pHk9blliyMvnu3f1+uFcNfldlGjYnp6iLhxTOMMLSz46yJfDay6ncMmm6i9m0uvqIgbKA84TcFr
	7eygYbU948rhEhb8RXCBNwcXN/QTClpElwXmR3b3Irnw3Q8pCcf6UZ3pOpywo/Yt5/w==
X-Gm-Gg: AZFdTZfS2hIB1yxsPZirUXZVPv7+UjPiawjMaZcawne4lZf/HUBRWh4IE4e6cuj3ej0
	Iv7ssVlD38VdKel0oF2MvBCXczFocx0IKvv097CY3ZtH9vuVDSoYj6o9/BH4BAlpS9btkkjjEu9
	b2w8cQmAKhcdeFblWOnQmjkf7z/jeBN4q64lH8FG7ynDPFP8xp1RuQpR7HL6ViIYKG8WiPyYOSX
	sbZIvW2mW7SgYCuq22cOzexUfKhhjjUWwNQIwRrVWEPrW6T31MczMIzchqfLZT89iVtkXzbaOeQ
	AGKx/eY6F3NOOTqhF0DjNWy2Lq5VOyNBH8flEinrO0n3e1X22ihl1uxTNks4FuN441YZn6dZdZ2
	Jsep2MeM2OxFQQh5DRguo6z2V4CZS9fSgaGyK8r5PeWHWIGNGoNxbtbLCtVD9n1YmFfpwgbDcBu
	vxefVlog==
X-Received: by 2002:a05:6214:8782:10b0:924:8583:b4c2 with SMTP id 6a1803df08f44-9248583b5d1mr63546936d6.5.1797848291803;
        Mon, 21 Dec 2026 02:18:11 -0800 (PST)
X-Received: by 2002:a05:6214:8782:10b0:924:8583:b4c2 with SMTP id 6a1803df08f44-9248583b5d1mr63546786d6.5.1797848291453;
        Mon, 21 Dec 2026 02:18:11 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a5cb48fsm160179766b.16.2026.12.21.02.18.08
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 21 Dec 2026 02:18:10 -0800 (PST)
Message-ID: <2dda39b4-5484-4208-a72c-c25059193b80@oss.qualcomm.com>
Date: Mon, 21 Dec 2026 11:18:07 +0100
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
Subject: Re: [PATCH v2 2/2] arm64: dts: qcom: sdm630: Add the SLIMbus
 controller
To: Fabricio Akio <fabricioakio@gmail.com>,
        Srinivas Kandagatla <srini@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley
 <conor+dt@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>
Cc: Dmitry Baryshkov <lumag@kernel.org>,
        Martin Botka <martin.botka@somainline.org>,
        Alexey Minnekhanov <alexeymin@minlexx.ru>,
        Krzysztof Kozlowski <krzk@kernel.org>, linux-arm-msm@vger.kernel.org,
        linux-sound@vger.kernel.org, devicetree@vger.kernel.org
References: <20261220-sdm630-slimbus-v2-0-66f04d7a98c5@gmail.com>
 <20261220-sdm630-slimbus-v2-2-66f04d7a98c5@gmail.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261220-sdm630-slimbus-v2-2-66f04d7a98c5@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDAyNiBTYWx0ZWRfX3VxNrwlzVqw2
 I3pwj33sZnW7yJnUKThdskQU8fv+3545ImTrXntIKq2TiA96nFyzZHL0nJO9mQ6E9cp8VW/Tv4I
 DnE5kXfkJcZKuMa0G5A6DnIjgXE6sLs=
X-Authority-Analysis: v=2.4 cv=Ev5HPicA c=1 sm=1 tr=0 ts=6b28fce4 cx=c_pps
 a=7E5Bxpl4vBhpaufnMqZlrw==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=pGLkceISAAAA:8 a=EUspDBNiAAAA:8 a=2ULS8RthMweg63cI0nQA:9 a=QEXdDO2ut3YA:10
 a=pJ04lnu7RYOZP9TFuWaZ:22
X-Proofpoint-ORIG-GUID: thOiwVqaLHh_zTeghIDznseidKtmMBkd
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDAyNiBTYWx0ZWRfX3n0HHrN2BjCC
 zCzF66KUTQ4XVE/44oDAbkclPYuFfzgbuWhDWG2IbqMBJoYdGnZgoDyRAFRb9EtGcOxLp50BRCp
 eeyhF6MdoqGEx+vhZwC/Sk6OHz7MvGAUMRXa1LtuvMl86cRuaa6UxY3SYaZPTe0d5+e25xKWzEM
 jLB0l6t+nrvRyaYAKoSKp/BezrXAxVV50Oa5PK+vW+HGKx1lV/mq8Pz2+eh6iDmnLWph6qXDY7+
 GfjasGKu94z/w0CayblyxZCmSZRpwIJ7JqQ4I5FKQYVQx8heCSDieLrRiZwkalhohR6e72zHVMu
 XB/xoATOLFU1/C4dh8zD/y8GQJvCraI9Y2AZn2jxQCiylmD4BHHGnpjKnHoPMFZ6Wn/kjEPIaDl
 M1rrbeK1GcTkzUy+7kUdaoig+hxrVLW9lsCoqFtq/R673de3WE4rJr3PGHxQTLZAVGI5vlB4EMy
 4XI0IuGQ4iYBdItjaAA==
X-Proofpoint-GUID: thOiwVqaLHh_zTeghIDznseidKtmMBkd
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_03,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 suspectscore=0 priorityscore=1501 malwarescore=0 clxscore=1015
 adultscore=0 lowpriorityscore=0 impostorscore=0 phishscore=0 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612210026

On 12/20/26 7:08 PM, Fabricio Akio wrote:
> Describe the SLIMbus controller of the audio subsystem, managed by the
> ADSP, and the BAM that carries its messages, both disabled.
> 
> Signed-off-by: Fabricio Akio <fabricioakio@gmail.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
